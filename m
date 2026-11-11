From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zfp: expose bitStreamWordSize in passthru
Date: Wed, 11 Nov 2026 11:49:58 +0000
Message-ID: <586685.patch.3205bc1f6624@nixpkgs.nixlore.dev>
In-Reply-To: <586685@nixpkgs.nixlore.dev>
References: <586685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586685/commits/3205bc1f6624304386270b218962a9a74d546eb5
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/zf/zfp/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/zf/zfp/package.nix b/pkgs/by-name/zf/zfp/package.nix
index 29d220cee8d2..b4c8279f2c7e 100644
--- a/pkgs/by-name/zf/zfp/package.nix
+++ b/pkgs/by-name/zf/zfp/package.nix
@@ -89,10 +89,13 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
-  passthru.tests = {
-    cmake-config = testers.hasCmakeConfigModules {
-      moduleNames = [ "zfp" ];
-      package = finalAttrs.finalPackage;
+  passthru = {
+    inherit bitStreamWordSize;
+    tests = {
+      cmake-config = testers.hasCmakeConfigModules {
+        moduleNames = [ "zfp" ];
+        package = finalAttrs.finalPackage;
+      };
     };
   };
 
