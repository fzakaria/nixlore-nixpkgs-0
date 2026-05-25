From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.google-auth-oauthlib: restore missing update script
Date: Mon, 25 May 2026 20:25:35 +0000
Message-ID: <524177.patch.a457c1743d85@nixpkgs.nixlore.dev>
In-Reply-To: <524177@nixpkgs.nixlore.dev>
References: <524177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524177/commits/a457c1743d857f3e52ce95c643c3eaf049d88b15
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-auth-oauthlib/default.nix  | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/google-auth-oauthlib/default.nix b/pkgs/development/python-modules/google-auth-oauthlib/default.nix
index 387595c64b57..1127d2fb3fbb 100644
--- a/pkgs/development/python-modules/google-auth-oauthlib/default.nix
+++ b/pkgs/development/python-modules/google-auth-oauthlib/default.nix
@@ -8,7 +8,7 @@
   requests-oauthlib,
   click,
   pytestCheckHook,
-  gitUpdater,
+  nix-update-script,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -54,8 +54,14 @@ buildPythonPackage (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
-  passthru.updateScript = {
-    rev-prefix = "google-auth-oauthlib-v";
+  # The ATOM feed loses this update most of the time due to a high update volume,
+  # so query github directly.
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "google-auth-oauthlib-v([0-9.]+)"
+      "--use-github-releases"
+    ];
   };
 
   meta = {
