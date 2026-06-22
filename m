From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] source-highlight: cleanup
Date: Mon, 22 Jun 2026 21:09:41 +0000
Message-ID: <534382.patch.e7dedf82c459@nixpkgs.nixlore.dev>
In-Reply-To: <534382@nixpkgs.nixlore.dev>
References: <534382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534382/commits/e7dedf82c4598c6557a7220e0e0b7c4aac9b5a47
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/source-highlight/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/so/source-highlight/package.nix b/pkgs/by-name/so/source-highlight/package.nix
index 1aefe6c81d21..f04a9a63f5f3 100644
--- a/pkgs/by-name/so/source-highlight/package.nix
+++ b/pkgs/by-name/so/source-highlight/package.nix
@@ -5,6 +5,7 @@
   fetchurl,
   boost,
   updateAutotoolsGnuConfigScriptsHook,
+  versionCheckHook,
   llvmPackages,
 }:
 
@@ -20,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnu/src-highlite/source-highlight-${finalAttrs.version}.tar.gz";
-    sha256 = "148w47k3zswbxvhg83z38ifi85f9dqcpg7icvvw1cm6bg21x4zrs";
+    hash = "sha256-On/Sg3jLVBb43iyedxluyRUUXUTjD/Tg7ovrP+YhHJE=";
   };
 
   patches = [
@@ -68,9 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     boost
   ]
   ++ lib.optional (stdenv.targetPlatform.useLLVM or false) (
-    llvmPackages.compiler-rt.override {
-      doFakeLibgcc = true;
-    }
+    llvmPackages.compiler-rt.override { doFakeLibgcc = true; }
   );
 
   configureFlags = [
@@ -90,6 +89,9 @@ stdenv.mkDerivation (finalAttrs: {
   # them in parallel by make will eventually break one or more tests.
   enableParallelChecking = false;
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   __structuredAttrs = true;
 
   meta = {
@@ -100,7 +102,8 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://www.gnu.org/software/src-highlite/";
     license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.unix;
+    mainProgram = "source-highlight";
     maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    platforms = lib.platforms.all;
   };
 })
