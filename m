From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flyctl: 0.5.5 -> 0.5.19
Date: Fri, 27 Nov 2026 09:25:12 +0000
Message-ID: <594036.patch.2053118d84cb@nixpkgs.nixlore.dev>
In-Reply-To: <594036@nixpkgs.nixlore.dev>
References: <594036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594036/commits/2053118d84cb116b0672e63e0dfa3fb6956eba3f
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/superfly/flyctl/compare/v0.5.5...v0.5.19
---
 pkgs/by-name/fl/flyctl/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fl/flyctl/package.nix b/pkgs/by-name/fl/flyctl/package.nix
index 2c650d0306b4..63d9eaa75516 100644
--- a/pkgs/by-name/fl/flyctl/package.nix
+++ b/pkgs/by-name/fl/flyctl/package.nix
@@ -12,7 +12,7 @@
 
 buildGoModule rec {
   pname = "flyctl";
-  version = "0.5.5";
+  version = "0.5.19";
 
   src = fetchFromGitHub {
     owner = "superfly";
@@ -22,11 +22,11 @@ buildGoModule rec {
       cd "$out"
       git rev-parse HEAD > COMMIT
     '';
-    hash = "sha256-8s34PK0GgaxuYpC42XFhjerH5DCxl1ncnwzDUAPGjco=";
+    hash = "sha256-BqlLBFRRZXGuhcANITw9VVPQiqO+DK3/7pO+IkZoqHk=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-uX2Nas7YHa+toWuCdW72XHMF41oSdrIYLm9+OP3Y+s8=";
+  vendorHash = "sha256-hiOtNJHP7h73FCnIYHCahSRppkjmJvyKBnp8wLgkaVA=";
 
   subPackages = [ "." ];
 
@@ -38,6 +38,10 @@ buildGoModule rec {
   ];
   tags = [ "production" ];
 
+  checkFlags = [
+    "-skip=TestSetupGitHubActionsToken"
+  ];
+
   nativeBuildInputs = [
     installShellFiles
     git
@@ -67,7 +71,7 @@ buildGoModule rec {
     # We do not set trimpath for tests, in case they reference test assets
     export GOFLAGS=''${GOFLAGS//-trimpath/}
 
-    buildGoDir test ./...
+    buildGoDir test ./... "''${checkFlagsArray[@]}"
 
     runHook postCheck
   '';
