From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] linphonePackages.bctoolbox: build against `openssl`
Date: Thu, 12 Nov 2026 16:19:51 +0000
Message-ID: <587260.patch.a3772aa0a627@nixpkgs.nixlore.dev>
In-Reply-To: <587260@nixpkgs.nixlore.dev>
References: <587260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587260/commits/a3772aa0a6271812b03b726d07ceeced27861f1f
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linphone/bctoolbox/default.nix            | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/linphone/bctoolbox/default.nix b/pkgs/applications/networking/instant-messengers/linphone/bctoolbox/default.nix
index c9e47a388d10..a770b51269ae 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/bctoolbox/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/bctoolbox/default.nix
@@ -2,7 +2,8 @@
   bcunit,
   bc-decaf,
   mkLinphoneDerivation,
-  bc-mbedtls,
+  openssl,
+  stdenv,
   lib,
 
   # tests
@@ -14,14 +15,14 @@ mkLinphoneDerivation (finalAttrs: {
   propagatedBuildInputs = [
     bcunit
     bc-decaf
-    bc-mbedtls
+    openssl
   ];
 
   cmakeFlags = [
     "-DENABLE_STRICT=NO"
 
-    "-DENABLE_MBEDTLS=YES"
-    "-DENABLE_OPENSSL=NO"
+    "-DENABLE_MBEDTLS=NO"
+    "-DENABLE_OPENSSL=YES"
   ];
 
   strictDeps = true;
@@ -33,11 +34,20 @@ mkLinphoneDerivation (finalAttrs: {
         "BCToolbox"
       ];
     };
+
+    crypto = testers.runCommand {
+      name = "${finalAttrs.pname}-crypto-test";
+      nativeBuildInputs = [ finalAttrs.finalPackage ];
+      script = ''
+        bctoolbox-tester --suite Crypto --suite 'Encrypted vfs'
+        touch $out
+      '';
+    };
   };
 
   meta = {
     description = "Utilities library for Linphone";
-    mainProgram = "bctoolbox_tester";
+    mainProgram = "bctoolbox-tester";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
