From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/25] tailscale: enable TestLicenseHeaders and TestPackageDocs
Date: Wed, 28 Oct 2026 12:56:25 +0000
Message-ID: <580040.patch.9f83a9889b99@nixpkgs.nixlore.dev>
In-Reply-To: <580040@nixpkgs.nixlore.dev>
References: <580040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580040/commits/9f83a9889b99efc753a8dfae09f11092567aeb79
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both walk the source tree and failed on the vendored dependencies. Link
the vendor directory into the go-other test derivation instead of copying
it; filepath.Walk does not follow symlinks, so the tests only see
tailscale's own sources.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 4965929f88bb6d3e85f0487bee28fa48e13b0463)
---
 pkgs/by-name/ta/tailscale/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 471a7d4ea03c..d11d4de86260 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -97,8 +97,6 @@ buildGo127Module (finalAttrs: {
   checkFlags =
     let
       skippedTests = [
-        # dislikes vendoring
-        "TestPackageDocs" # .
         # tries to start tailscaled
         "TestContainerBoot" # cmd/containerboot
 
@@ -133,9 +131,6 @@ buildGo127Module (finalAttrs: {
 
         # Requires `go` to be installed with the `go tool` system which we don't use
         "TestGoVersion"
-
-        # Fails because we vendor dependencies
-        "TestLicenseHeaders"
       ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
         # syscall default route interface en0 differs from netstat
@@ -279,7 +274,16 @@ buildGo127Module (finalAttrs: {
     {
       inherit (nixosTests) headscale;
       inherit tailscale-nginx-auth;
-      go-other = mkGoTests "other" "./..." goTestDirs { };
+      go-other = mkGoTests "other" "./..." goTestDirs {
+        # TestLicenseHeaders and TestPackageDocs walk the source tree and
+        # would check the vendored dependencies too. `filepath.Walk` does not
+        # follow symlinks, so link the vendor directory instead of copying it.
+        preCheck = ''
+          chmod -R u+w vendor
+          rm -rf vendor
+          ln -s "$goModules" vendor
+        '';
+      };
     }
     // lib.mapAttrs' (
       dir: overrides:
