class RestaurantPolicy < ApplicationPolicy
  # NOTE: Up to Pundit v2.3.1, the inheritance was declared as
  # `Scope < Scope` rather than `Scope < ApplicationPolicy::Scope`.
  # In most cases the behavior will be identical, but if updating existing
  # code, beware of possible changes to the ancestors:
  # https://gist.github.com/Burgestrand/4b4bc22f31c8a95c425fc0e30d7ef1f5

  class Scope < ApplicationPolicy::Scope
    # NOTE: Be explicit about which records you allow access to!
    # def resolve
    #   scope.all
    # end

    def resolve
      # scope means `Restaurant`
      # scope.all
      # user means current_user in policies
      #
      # if the current user in an admin, all the restaurants are shown
      # otherwise, if not an admin, only the current user's restaurants are shown
      user.admin? ? scope.all : scope.where(user: user)
    end
  end

  def show?
    true
  end

  # def new?
  #   true
  # end

  def create?
    true
  end

  def edit?
    # true if current_user == @restaurant.user
    # in policies, we have access to current_user through `user`
    # in policies, we have access to the restaurant we edit through `record`
    user == record.user
  end

  def update?
    user == record.user
  end

  def destroy?
    user == record.user
  end
end
