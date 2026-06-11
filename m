From: "Ford Smith" <ford@errodevs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stripe-cli: 1.37.2 -> 1.41.2
Date: Thu, 11 Jun 2026 06:12:52 +0000
Message-ID: <530608.patch.c3a6b97a8964@nixpkgs.nixlore.dev>
In-Reply-To: <530608@nixpkgs.nixlore.dev>
References: <530608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530608/commits/c3a6b97a8964201cddac2e84f282bad55b9dfeb0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 05ea064dd78edc78f5921a98c5c7a1b6abd4251a)
---
 pkgs/by-name/st/stripe-cli/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stripe-cli/package.nix b/pkgs/by-name/st/stripe-cli/package.nix
index 511b79a82398..61ad7784ab52 100644
--- a/pkgs/by-name/st/stripe-cli/package.nix
+++ b/pkgs/by-name/st/stripe-cli/package.nix
@@ -12,7 +12,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "stripe-cli";
-  version = "1.37.2";
+  version = "1.41.2";
 
   # required for tests
   __darwinAllowLocalNetworking = true;
@@ -21,9 +21,9 @@ buildGoModule (finalAttrs: {
     owner = "stripe";
     repo = "stripe-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Hsp90qmwy8D6SpDrgElB0Om6lumtkFjp2e///GEwkuE=";
+    hash = "sha256-2SjfaJTHj++o1hTs1UdzlPHrOq51HQmPLbQQ6yvl9ik=";
   };
-  vendorHash = "sha256-EDdRgApJ7gv/4ma/IfaHi+jjpTPegsUfqHbvoFMn048=";
+  vendorHash = "sha256-nyzBNR4D50vNbyzVwoRsiGqsu7ehv20PKTvMG/QM6f4=";
 
   nativeBuildInputs = [ installShellFiles ];
 
@@ -64,10 +64,14 @@ buildGoModule (finalAttrs: {
         # network access
         "TestConflictWithPluginCommand"
         "TestLogin"
+        "TestRefreshPluginManifestSucceedsIfNoAPIKey"
 
         # not providing git or the various editors it wants to call
         "TestGetOpenEditorCommand"
         "TestGetDefaultGitEditor"
+
+        # broken for aarch64
+        "TestGetReleaseForVersion"
       ];
     in
     [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}$" ];
