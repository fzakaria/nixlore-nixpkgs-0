From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] iverilog: modernize
Date: Wed, 24 Dec 2025 10:19:42 +0000
Message-ID: <473823.patch.b04d8019566c@nixpkgs.nixlore.dev>
In-Reply-To: <473823@nixpkgs.nixlore.dev>
References: <473823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473823/commits/b04d8019566c548cd120c2355573c94546858ee8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iv/iverilog/package.nix | 41 ++++++++++++++++------------
 1 file changed, 23 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/iv/iverilog/package.nix b/pkgs/by-name/iv/iverilog/package.nix
index fcec6938b08e..fd72343d9157 100644
--- a/pkgs/by-name/iv/iverilog/package.nix
+++ b/pkgs/by-name/iv/iverilog/package.nix
@@ -14,29 +14,20 @@
   readline,
   zlib,
   buildPackages,
+  addBinToPathHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "iverilog";
   version = "12.0";
 
   src = fetchFromGitHub {
     owner = "steveicarus";
     repo = "iverilog";
-    rev = "v${lib.replaceStrings [ "." ] [ "_" ] version}";
+    tag = "v${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
     hash = "sha256-J9hedSmC6mFVcoDnXBtaTXigxrSCFa2AhhFd77ueo7I=";
   };
 
-  nativeBuildInputs = [
-    autoconf
-    bison
-    flex
-    gperf
-  ];
-
-  CC_FOR_BUILD = "${buildPackages.stdenv.cc}/bin/cc";
-  CXX_FOR_BUILD = "${buildPackages.stdenv.cc}/bin/c++";
-
   patches = [
     # NOTE(jleightcap): `-Werror=format-security` warning patched shortly after release, backport the upstream fix
     (fetchpatch {
@@ -46,6 +37,21 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  nativeBuildInputs = [
+    autoconf
+    bison
+    flex
+    gperf
+  ];
+
+  env = {
+    CC_FOR_BUILD = "${lib.getExe' buildPackages.stdenv.cc "cc"}";
+    CXX_FOR_BUILD = "${lib.getExe' buildPackages.stdenv.cc "cc++"}";
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+  };
+
   buildInputs = [
     bzip2
     ncurses
@@ -57,10 +63,6 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
-    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
-  };
-
   # NOTE(jleightcap): the `make check` target only runs a "Hello, World"-esque sanity check.
   # the tests in the doInstallCheck phase run a full regression test suite.
   # however, these tests currently fail upstream on aarch64
@@ -76,18 +78,21 @@ stdenv.mkDerivation rec {
         docopt
       ]
     ))
+    addBinToPathHook
   ];
 
   installCheckPhase = ''
     runHook preInstallCheck
-    export PATH="$PATH:$out/bin"
+
     sh .github/test.sh
+
     runHook postInstallCheck
   '';
 
   meta = {
     description = "Icarus Verilog compiler";
     homepage = "https://steveicarus.github.io/iverilog";
+    downloadPage = "https://github.com/steveicarus/iverilog";
     license = with lib.licenses; [
       gpl2Plus
       lgpl21Plus
@@ -100,4 +105,4 @@ stdenv.mkDerivation rec {
       "x86_64-darwin"
     ];
   };
-}
+})
