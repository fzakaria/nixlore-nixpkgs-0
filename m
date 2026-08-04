From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vpcs: 0.8.4 -> 0.8.5
Date: Tue, 04 Aug 2026 10:59:01 +0000
Message-ID: <549101.patch.965861a08d26@nixpkgs.nixlore.dev>
In-Reply-To: <549101@nixpkgs.nixlore.dev>
References: <549101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549101/commits/965861a08d26013479629fcd7fcb7e298e9e41c7
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/GNS3/vpcs/compare/v0.8.4...v0.8.5

Changelog: https://github.com/GNS3/vpcs/releases/tag/v0.8.5
---
 pkgs/by-name/vp/vpcs/package.nix | 22 +++++++++-------------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/vp/vpcs/package.nix b/pkgs/by-name/vp/vpcs/package.nix
index 7e2943a8a9ba..0ac95f329d07 100644
--- a/pkgs/by-name/vp/vpcs/package.nix
+++ b/pkgs/by-name/vp/vpcs/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vpcs";
-  version = "0.8.4";
+  version = "0.8.5";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -16,26 +16,22 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "GNS3";
     repo = "vpcs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sWqQDf3xqrr6k7MFXV/9K9KdsEAvftsDkGlSUhA5CmY=";
+    hash = "sha256-8urJy4eKHF3CSQtZ4bksNHnRx9KNVb1OYYjDNMTf0ZI=";
   };
 
-  sourceRoot = "${finalAttrs.src.name}/src";
+  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc $(CCOPT)" ];
 
-  buildPhase = ''
-    runHook preBuild
+  enableParallelBuilding = true;
 
-    MKOPT="CC=${stdenv.cc.targetPrefix}cc" ./mk.sh ${stdenv.buildPlatform.linuxArch}
+  installPhase = ''
+    runHook preInstall
 
-    runHook postBuild
-  '';
+    install -Dm755 src/vpcs -t $out/bin
+    install -Dm644 man/vpcs.1 -t $out/share/man/man1
 
-  postInstall = ''
-    install -D -m555 vpcs $out/bin/vpcs
-    install -D -m444 ../man/vpcs.1 $out/share/man/man1/vpcs.1
+    runHook postInstall
   '';
 
-  enableParallelBuilding = true;
-
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "-v";
   doInstallCheck = true;
