From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smlnj: 2026.2 -> 2026.3
Date: Tue, 20 Oct 2026 03:32:39 +0000
Message-ID: <576215.patch.d0ed1de5d959@nixpkgs.nixlore.dev>
In-Reply-To: <576215@nixpkgs.nixlore.dev>
References: <576215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576215/commits/d0ed1de5d95913093e6d2e1e0112bb63f666d864
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/smlnj/default.nix | 34 +++++++++++++++++---
 1 file changed, 29 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/smlnj/default.nix b/pkgs/development/compilers/smlnj/default.nix
index 34f5c93f613d..a481c668c459 100644
--- a/pkgs/development/compilers/smlnj/default.nix
+++ b/pkgs/development/compilers/smlnj/default.nix
@@ -7,16 +7,21 @@
   automake,
   autoconf,
   cmake,
+  coreutils,
+  gnugrep,
+  gnused,
+  gawk,
   versionCheckHook,
+  bashInteractive,
 }:
 let
-  version = "2026.2";
+  version = "2026.3";
   src = fetchFromGitHub {
     owner = "smlnj";
     repo = "smlnj";
     tag = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-1oiDdiGZvg8Dlz3InFLjOilvBTShuTFHz91Xmc1onMA=";
+    hash = "sha256-DnKvuo+35P8npuc9hwN+eBWsOBVfTxL4mk4mzcYwBtk=";
   };
 
   llvm = callPackage ./llvm.nix { inherit src version; };
@@ -25,12 +30,12 @@ let
     if stdenv.hostPlatform.isUnix && stdenv.hostPlatform.isx86_64 then
       fetchurl {
         url = "https://smlnj.cs.uchicago.edu/dist/working/${version}/boot.amd64-unix.tgz";
-        hash = "sha256-ug2Busk6aYeqEGh923ZG8c3xw1Cjmct2Fxv7K44cjOs=";
+        hash = "sha256-TaW+EBUPZJx5fI/rZD/RD251bS2mWd++r24SwAARopQ=";
       }
     else if stdenv.hostPlatform.isUnix && stdenv.hostPlatform.isAarch64 then
       fetchurl {
         url = "https://smlnj.cs.uchicago.edu/dist/working/${version}/boot.arm64-unix.tgz";
-        hash = "sha256-UQ8GxaabgJ3QoH6hlnWCNSsxyR73H2VdKsbsgt376k0=";
+        hash = "sha256-54JTOkRyD3qojwH5L1hxiC/ECmzVA9OHAvb6ABZjW7o=";
       }
     else
       throw "Unsupported host platform: ${stdenv.hostPlatform.config}";
@@ -51,6 +56,11 @@ stdenv.mkDerivation {
 
   dontUseCmakeConfigure = true;
 
+  postPatch = ''
+    substituteInPlace config/_ml-build \
+      --replace-fail '#!@SHELL@' '#!${lib.getExe bashInteractive}'
+  '';
+
   buildPhase = ''
     runHook preBuild
 
@@ -63,11 +73,25 @@ stdenv.mkDerivation {
 
     ./build.sh -install $out
 
-    rm $out/bin/llvm-config $out/lib/libCFGCodeGen.a
+    rm $out/bin/llvm-config $out/lib/libCFGCodeGen.a $out/bin/heap2exec
 
     runHook postBuild
   '';
 
+  postInstall = ''
+    substituteInPlace $out/bin/.run-sml \
+      --replace-fail basename ${lib.getExe' coreutils "basename"} \
+      --replace-fail grep ${lib.getExe gnugrep} \
+      --replace-fail sed ${lib.getExe gnused}
+    substituteInPlace $out/bin/ml-build \
+      --replace-fail basename ${lib.getExe' coreutils "basename"} \
+      --replace-fail cat ${lib.getExe' coreutils "cat"}
+    substituteInPlace $out/bin/ml-makedepend \
+      --replace-fail rm ${lib.getExe' coreutils "rm"} \
+      --replace-fail cat ${lib.getExe' coreutils "cat"} \
+      --replace-fail awk ${lib.getExe gawk}
+  '';
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "@SMLversion";
   doInstallCheck = true;
