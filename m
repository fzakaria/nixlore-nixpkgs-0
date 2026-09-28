From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [26.05] dawarich: fix for GHSA-x483-3xv3-vp52
Date: Mon, 28 Sep 2026 13:52:14 +0000
Message-ID: <567878.patch.f2f23df20fb7@nixpkgs.nixlore.dev>
In-Reply-To: <567878@nixpkgs.nixlore.dev>
References: <567878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567878/commits/f2f23df20fb7097346d47093bbdc33fedec579c4
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes unauthenticated registration bypass when registration is disabled.
https://github.com/Freika/dawarich/security/advisories/GHSA-x483-3xv3-vp52

Not-cherry-picked-because: master has version bump to 1.14.5 instead
---
 .../da/dawarich/0003-GHSA-x483-3xv3-vp52.diff | 79 +++++++++++++++++++
 pkgs/by-name/da/dawarich/package.nix          |  7 ++
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/da/dawarich/0003-GHSA-x483-3xv3-vp52.diff

diff --git a/pkgs/by-name/da/dawarich/0003-GHSA-x483-3xv3-vp52.diff b/pkgs/by-name/da/dawarich/0003-GHSA-x483-3xv3-vp52.diff
new file mode 100644
index 000000000000..c5ddbd9f69d0
--- /dev/null
+++ b/pkgs/by-name/da/dawarich/0003-GHSA-x483-3xv3-vp52.diff
@@ -0,0 +1,79 @@
+diff --git a/app/controllers/api/v1/auth/registrations_controller.rb b/app/controllers/api/v1/auth/registrations_controller.rb
+index 5e08be92f..377c23ada 100644
+--- a/app/controllers/api/v1/auth/registrations_controller.rb
++++ b/app/controllers/api/v1/auth/registrations_controller.rb
+@@ -1,6 +1,8 @@
+ # frozen_string_literal: true
+ 
+ class Api::V1::Auth::RegistrationsController < Api::V1::Auth::BaseController
++  before_action :check_registration_allowed, only: :create
++
+   def create
+     user = User.new(new_user_attrs)
+ 
+@@ -16,6 +18,39 @@ class Api::V1::Auth::RegistrationsController < Api::V1::Auth::BaseController
+ 
+   private
+ 
++  def check_registration_allowed
++    return unless self_hosted_mode?
++
++    # When OIDC is enabled and email/password registration is disabled,
++    # block all email/password registration including family invitations
++    if oidc_only_mode?
++      render json: {
++        error: 'registration_disabled',
++        message: 'Email/password registration is disabled. Please use OIDC to sign in.'
++      }, status: :forbidden
++      return
++    end
++
++    return if email_password_registration_allowed?
++
++    render json: {
++      error: 'registration_disabled',
++      message: 'Registration is not available. Please contact your administrator for access.'
++    }, status: :forbidden
++  end
++
++  def self_hosted_mode?
++    DawarichSettings.self_hosted?
++  end
++
++  def email_password_registration_allowed?
++    DawarichSettings.registration_enabled?
++  end
++
++  def oidc_only_mode?
++    DawarichSettings.oidc_enabled? && !email_password_registration_allowed?
++  end
++
+   def new_user_attrs
+     base = {
+       email: params[:email]&.to_s&.downcase&.strip,
+diff --git a/swagger/v1/swagger.yaml b/swagger/v1/swagger.yaml
+index 5ef17e6d8..f97a0edd3 100644
+--- a/swagger/v1/swagger.yaml
++++ b/swagger/v1/swagger.yaml
+@@ -523,6 +523,21 @@ paths:
+                   details:
+                     type: object
+                     additionalProperties: true
++        '403':
++          description: registration disabled on this instance
++          content:
++            application/json:
++              schema:
++                type: object
++                properties:
++                  error:
++                    type: string
++                    example: registration_disabled
++                  message:
++                    type: string
++                required:
++                - error
++                - message
+       requestBody:
+         content:
+           application/json:
diff --git a/pkgs/by-name/da/dawarich/package.nix b/pkgs/by-name/da/dawarich/package.nix
index 4ffe44db3c60..80a3b64ea110 100644
--- a/pkgs/by-name/da/dawarich/package.nix
+++ b/pkgs/by-name/da/dawarich/package.nix
@@ -46,6 +46,13 @@ stdenv.mkDerivation (finalAttrs: {
     '';
   };
 
+  patches = [
+    # Fix for GHSA-x483-3xv3-vp52
+    # https://github.com/Freika/dawarich/security/advisories/GHSA-x483-3xv3-vp52
+    # Original diff: https://github.com/Freika/dawarich/commit/46be6bab0393522183f9f18b48d9639ebc2820f4
+    ./0003-GHSA-x483-3xv3-vp52.diff
+  ];
+
   postPatch = ''
     # move import directory to a more convenient place, otherwise its behind systemd private tmp
     substituteInPlace ./app/services/imports/watcher.rb \
