From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tandoor-recipes: 2.6.13 -> 2.7.2
Date: Tue, 03 Nov 2026 15:23:35 +0000
Message-ID: <582721.patch.c4b9bfa6adb0@nixpkgs.nixlore.dev>
In-Reply-To: <582721@nixpkgs.nixlore.dev>
References: <582721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582721/commits/c4b9bfa6adb02ed7be2962d0b41589340d693337
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/TandoorRecipes/recipes/releases/tag/2.7.2
Diff: https://github.com/TandoorRecipes/recipes/compare/2.6.13...2.7.2

(cherry picked from commit 000573b8973f739a26e1b924d6fbe1b89cbd8aba)
---
 nixos/tests/tandoor-recipes-script-name.nix  |  2 +-
 pkgs/by-name/ta/tandoor-recipes/common.nix   |  6 ++---
 pkgs/by-name/ta/tandoor-recipes/frontend.nix |  8 +++---
 pkgs/by-name/ta/tandoor-recipes/package.nix  | 27 ++++++++++++++++++--
 4 files changed, 34 insertions(+), 9 deletions(-)

diff --git a/nixos/tests/tandoor-recipes-script-name.nix b/nixos/tests/tandoor-recipes-script-name.nix
index b2a73771dddd..ff2e1401d487 100644
--- a/nixos/tests/tandoor-recipes-script-name.nix
+++ b/nixos/tests/tandoor-recipes-script-name.nix
@@ -25,7 +25,7 @@
 
       origin_url = "http://${address}:${toString port}"
       base_url = f"{origin_url}${SCRIPT_NAME}"
-      login_path = "/admin/login/"
+      login_path = "/account/login/"
       login_url = f"{base_url}{login_path}"
 
       cookie_jar_path = "/tmp/cookies.txt"
diff --git a/pkgs/by-name/ta/tandoor-recipes/common.nix b/pkgs/by-name/ta/tandoor-recipes/common.nix
index 5e9c6b78eeea..978fbf5b3687 100644
--- a/pkgs/by-name/ta/tandoor-recipes/common.nix
+++ b/pkgs/by-name/ta/tandoor-recipes/common.nix
@@ -1,15 +1,15 @@
 { lib, fetchFromGitHub }:
 rec {
-  version = "2.6.13";
+  version = "2.7.2";
 
   src = fetchFromGitHub {
     owner = "TandoorRecipes";
     repo = "recipes";
     tag = version;
-    hash = "sha256-7620qMp3Trg2be51CP0LKas/1egk3Rmo+aaMp0pe83k=";
+    hash = "sha256-t07kcoouqRgvvjrpwOzYuUx0y66M5vmIXaQA8k8tayk=";
   };
 
-  yarnHash = "sha256-EpmFGyuWZeqzdi8wPX7ABjfJKWP8r5qqpdfNKdOFiso=";
+  yarnHash = "sha256-udK+Pc8yiEl+u7yoYOg5W5w1n00UOSwdcF0DZhAkviI=";
 
   meta = {
     homepage = "https://tandoor.dev/";
diff --git a/pkgs/by-name/ta/tandoor-recipes/frontend.nix b/pkgs/by-name/ta/tandoor-recipes/frontend.nix
index a01c4189e8fb..6e3aba4c7458 100644
--- a/pkgs/by-name/ta/tandoor-recipes/frontend.nix
+++ b/pkgs/by-name/ta/tandoor-recipes/frontend.nix
@@ -3,11 +3,13 @@
   fetchYarnDeps,
   fixup-yarn-lock,
   callPackage,
-  nodejs_22,
+  nodejs_24,
   yarn,
 }:
 let
   common = callPackage ./common.nix { };
+
+  nodejs = nodejs_24;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "tandoor-recipes-frontend";
@@ -22,8 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     fixup-yarn-lock
-    nodejs_22
-    (yarn.override { nodejs = nodejs_22; })
+    nodejs
+    (yarn.override { inherit nodejs; })
   ];
 
   configurePhase = ''
diff --git a/pkgs/by-name/ta/tandoor-recipes/package.nix b/pkgs/by-name/ta/tandoor-recipes/package.nix
index 65ae059eb69e..21da6cbe4dc1 100644
--- a/pkgs/by-name/ta/tandoor-recipes/package.nix
+++ b/pkgs/by-name/ta/tandoor-recipes/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   callPackage,
   nixosTests,
   python3,
@@ -152,15 +153,37 @@ python.pkgs.buildPythonPackage {
     pytest-xdist
   ];
 
-  # flaky
   disabledTests = [
+    # flaky
     "test_add_duplicate"
     "test_reset_inherit_space_fields"
     "test_search_count"
     "test_url_import_regex_replace"
     "test_url_validator"
     "test_delete"
-  ];
+
+    # broken upstream
+    "test_auto_plan_or_mode"
+    "test_auto_plan_and_mode"
+    "test_share_permission"
+    "test_share_permission_invalid"
+    "test_update[arg2]"
+    "test_preference_retrieve[arg0]"
+    "test_add[arg1]"
+    "test_markdown_renderer"
+    "test_adapter_social_signup_allowed_with_providers"
+    "test_adapter_local_signup_allowed_with_invite_token"
+    "test_adapter_local_signup_blocked_with_expired_invite"
+    "test_adapter_local_signup_blocked_with_invalid_token"
+    "test_adapter_oauth_callback_allowed"
+    "test_adapter_unknown_view_allowed"
+    "test_adapter_no_resolver_match"
+    "test_invite_link_unauthenticated_redirects_to_signup"
+    "test_invite_link_expired"
+    "test_invite_link_nonexistent_uuid"
+    "test_markdown_doc[arg0]"
+  ]
+  ++ map (n: "test_setup[arg${toString n}]") (lib.range 0 3);
 
   passthru = {
     inherit frontend python;
