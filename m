From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdxgen: enable strictDeps, __structuredAttrs, modernize
Date: Sat, 05 Dec 2026 00:59:07 +0000
Message-ID: <597742.patch.d52aaefac4b9@nixpkgs.nixlore.dev>
In-Reply-To: <597742@nixpkgs.nixlore.dev>
References: <597742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597742/commits/d52aaefac4b9b3e9905901fe4623247aab87be54
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/cd/cdxgen/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/cd/cdxgen/package.nix b/pkgs/by-name/cd/cdxgen/package.nix
index 58dc65c85e56..8603f061a58d 100644
--- a/pkgs/by-name/cd/cdxgen/package.nix
+++ b/pkgs/by-name/cd/cdxgen/package.nix
@@ -1,4 +1,5 @@
 {
+  bashNonInteractive,
   cctools,
   fetchFromGitHub,
   lib,
@@ -11,12 +12,15 @@
 
   # tests
   runCommand,
-  testers,
+  versionCheckHook,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "cdxgen";
   version = "13.7.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "cdxgen";
     repo = "cdxgen";
@@ -24,6 +28,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Eb16kAfv0V3qK53DzTZywhIsGm0WaaZq55Xbr0UnZ08=";
   };
 
+  buildInputs = [ bashNonInteractive ];
+
   nativeBuildInputs = [
     makeWrapper
     nodejs
@@ -77,11 +83,10 @@ stdenv.mkDerivation (finalAttrs: {
     find $out -xtype l -print -delete
   '';
 
-  passthru.tests = {
-    version = testers.testVersion {
-      package = finalAttrs.finalPackage;
-    };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
 
+  passthru.tests = {
     sbom =
       runCommand "${finalAttrs.pname}-${finalAttrs.version}-test-sbom"
         {
