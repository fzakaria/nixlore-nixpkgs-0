From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] flac: add pkgConfigModules/cmakeConfigModules, propagate libogg
Date: Thu, 26 Nov 2026 17:52:21 +0000
Message-ID: <593740.patch.c307fc22887b@nixpkgs.nixlore.dev>
In-Reply-To: <593740@nixpkgs.nixlore.dev>
References: <593740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593740/commits/c307fc22887bccb7ee6253db8f5bec606f133dd0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CMake module expects libogg's CMake module to be available.
---
 pkgs/by-name/fl/flac/package.nix | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flac/package.nix b/pkgs/by-name/fl/flac/package.nix
index 48d1cb4d1bcf..acd45afb1537 100644
--- a/pkgs/by-name/fl/flac/package.nix
+++ b/pkgs/by-name/fl/flac/package.nix
@@ -10,6 +10,7 @@
   pkg-config,
   stdenv,
   versionCheckHook,
+  testers,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "flac";
@@ -32,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
-  buildInputs = [ libogg ];
+  propagatedBuildInputs = [ libogg ];
 
   strictDeps = true;
 
@@ -62,7 +63,15 @@ stdenv.mkDerivation (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
-  passthru.updateScript = nix-update-script { extraArgs = [ "--url=https://github.com/xiph/flac" ]; };
+  passthru = {
+    updateScript = nix-update-script { extraArgs = [ "--url=https://github.com/xiph/flac" ]; };
+    tests.pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+    tests.cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+  };
 
   __structuredAttrs = true;
 
@@ -79,5 +88,12 @@ stdenv.mkDerivation (finalAttrs: {
       lgpl21Plus
     ];
     maintainers = with lib.maintainers; [ ruuda ];
+    pkgConfigModules = [
+      "flac"
+      "flac++"
+    ];
+    cmakeConfigModules = [
+      "flac"
+    ];
   };
 })
