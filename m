From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] auth0-cli: 1.32.0 -> 1.33.0
Date: Sat, 02 May 2026 12:15:27 +0000
Message-ID: <515858.patch.44a90cd1ca0d@nixpkgs.nixlore.dev>
In-Reply-To: <515858@nixpkgs.nixlore.dev>
References: <515858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515858/commits/44a90cd1ca0d55cb2ddc149bd54f704cdd2506ac
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/auth0-cli/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/au/auth0-cli/package.nix b/pkgs/by-name/au/auth0-cli/package.nix
index b38c11bd34ee..7c31af6d08d8 100644
--- a/pkgs/by-name/au/auth0-cli/package.nix
+++ b/pkgs/by-name/au/auth0-cli/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "auth0-cli";
-  version = "1.32.0";
+  version = "1.33.0";
 
   src = fetchFromGitHub {
     owner = "auth0";
     repo = "auth0-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tRr0bCzijVG3+2n67jo7SNe4Oxxci0sRXhQct2645cI=";
+    hash = "sha256-XDNZW0yIu7KtvR/SYMbS9wlcsOW5dIXP2/247zJz5NA=";
   };
 
-  vendorHash = "sha256-ZwGIYjaCQikHMoy3bSnvNEk+REnKO6JdCiiSh8L0SDg=";
+  vendorHash = "sha256-LOMjKGIEGZugc5d+kt4+t+/hwXRGo2XXWDWM+rP9nfA=";
 
   ldflags = [
     "-s"
@@ -31,11 +31,13 @@ buildGoModule (finalAttrs: {
     # This is because subPackages above limits what is built to just what we
     # want but also limits the tests
     unset subPackages
-    # Test requires network access
-    substituteInPlace internal/cli/universal_login_customize_test.go \
-      --replace-fail "TestFetchUniversalLoginBrandingData" "SkipFetchUniversalLoginBrandingData"
   '';
 
+  checkFlags = [
+    # requires network access
+    "-skip=^TestFetchUniversalLoginBrandingData$"
+  ];
+
   nativeBuildInputs = [ installShellFiles ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
