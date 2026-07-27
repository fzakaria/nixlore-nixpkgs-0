From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] coreboot-toolchain: add clang (WIP DONOTMERGE)
Date: Mon, 27 Jul 2026 04:29:49 +0000
Message-ID: <546168.patch.606eb3062d6a@nixpkgs.nixlore.dev>
In-Reply-To: <546168@nixpkgs.nixlore.dev>
References: <546168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546168/commits/606eb3062d6a43958332ed8f6b30140df5facd8a
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/coreboot-toolchain/default.nix | 30 +++++++++++++++++--
 1 file changed, 27 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
index 45b24459ce44..88eb1ba95c39 100644
--- a/pkgs/development/tools/misc/coreboot-toolchain/default.nix
+++ b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
@@ -4,7 +4,7 @@
   callPackage,
 }:
 let
-  common =
+  crosgcc =
     arch:
     callPackage (
       {
@@ -19,11 +19,19 @@ let
         gnat14,
         gcc14,
         lib,
+        libllvm,
+        libxml2,
+        openssl,
         perl,
+        pkg-config,
+        python3,
         stdenvNoCC,
         zlib,
         withAda ? true,
       }:
+      let
+        buildcmd = if arch == "clang" then "clang" else "crossgcc-${arch}";
+      in
 
       stdenvNoCC.mkDerivation (finalAttrs: {
         pname = "coreboot-toolchain-${arch}";
@@ -57,11 +65,21 @@ let
           curl
           git
           perl
+        ]
+        ++ lib.optionals (arch ++ "clang") [
+          pkg-config
+          python3
         ];
         buildInputs = [
           flex
           zlib
           (if withAda then gnat14 else gcc14)
+        ]
+        ++ lib.optionals (arch ++ "clang") [
+          openssl
+          libllvm
+          libxml2
+
         ];
 
         enableParallelBuilding = true;
@@ -82,7 +100,12 @@ let
 
         buildPhase = ''
           export CROSSGCC_VERSION=$(cat .crossgcc_version)
-          make crossgcc-${arch} CPUS=$NIX_BUILD_CORES DEST=$out
+          if ! make ${buildcmd} CPUS=$NIX_BUILD_CORES DEST=$out; then
+            # If the build goes sideways we wont know why without reading these
+            echo "Build failed, dumping logs to stdout"
+            cat util/crossgcc/build-*/build.log
+            exit 1
+          fi
         '';
 
         meta = {
@@ -106,12 +129,13 @@ let
 in
 
 lib.listToAttrs (
-  map (arch: lib.nameValuePair arch (common arch { })) [
+  map (arch: lib.nameValuePair arch (crosgcc arch { })) [
     "i386"
     "x64"
     "arm"
     "aarch64"
     "riscv"
     "ppc64"
+    "clang"
   ]
 )
