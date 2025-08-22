From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.verilogae: switch to maintained fork
Date: Fri, 22 Aug 2025 17:17:17 +0000
Message-ID: <435932.patch.a8301aee64a5@nixpkgs.nixlore.dev>
In-Reply-To: <435932@nixpkgs.nixlore.dev>
References: <435932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435932/commits/a8301aee64a5210415252fb0352b05a144994e8f
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This brings support for newer versions of LLVM.
---
 .../python-modules/verilogae/default.nix      | 27 +++++++++----------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/verilogae/default.nix b/pkgs/development/python-modules/verilogae/default.nix
index b5d96cb29fab..b56db61dc137 100644
--- a/pkgs/development/python-modules/verilogae/default.nix
+++ b/pkgs/development/python-modules/verilogae/default.nix
@@ -6,9 +6,8 @@
   rustPlatform,
   cargo,
   rustc,
-  autoPatchelfHook,
   pkg-config,
-  llvmPackages_15,
+  llvmPackages,
   libxml2,
   ncurses,
   zlib,
@@ -16,26 +15,26 @@
 
 buildPythonPackage rec {
   pname = "verilogae";
-  version = "1.0.0";
+  version = "24.0.0mob-unstable-2025-07-21";
   pyproject = true;
 
+  stdenv = llvmPackages.stdenv;
+
   src = fetchFromGitHub {
-    owner = "pascalkuthe";
-    repo = "OpenVAF";
-    rev = "VerilogAE-v${version}";
-    hash = "sha256-TILKKmgSyhyxp88sdflDXAoH++iP6CMpdoXN1/1fsjU=";
+    owner = "OpenVAF";
+    repo = "OpenVAF-Reloaded";
+    rev = "d878f5519b1767b64c6ebeb4d67e29e7cd46e60b";
+    hash = "sha256-TDE2Ewokhm2KSKe+sunUbV8KD3kaTSd5dB3CLCWGJ9U=";
   };
 
   postPatch = ''
-    substituteInPlace openvaf/llvm/src/initialization.rs \
-      --replace-fail "i8" "libc::c_char"
     substituteInPlace openvaf/osdi/build.rs \
       --replace-fail "-fPIC" ""
   '';
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-/gSqaxqOZUkUmJJ5PGMkAG/5PSeAjwDjT2ce+tL7xmY";
+    hash = "sha256-5SLrVL3h6+tptHv3GV7r8HUTrYQC9VdF68O2/Uct3xA=";
   };
 
   nativeBuildInputs = [
@@ -44,15 +43,13 @@ buildPythonPackage rec {
     rustPlatform.bindgenHook
     cargo
     rustc
-    autoPatchelfHook
     pkg-config
-    llvmPackages_15.clang
-    llvmPackages_15.llvm
+    llvmPackages.llvm
   ];
 
   buildInputs = [
     libxml2.dev
-    llvmPackages_15.libclang
+    llvmPackages.libclang
     ncurses
     zlib
   ];
@@ -71,7 +68,7 @@ buildPythonPackage rec {
       jasonodoom
       jleightcap
     ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
   };
 }
