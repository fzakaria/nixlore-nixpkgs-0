From: "Arik" <40479733+ArikRahman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Fix: IFD Issue
Date: Sun, 24 May 2026 19:55:32 +0000
Message-ID: <523741.patch.034cef2c7efa@nixpkgs.nixlore.dev>
In-Reply-To: <523741@nixpkgs.nixlore.dev>
References: <523741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523741/commits/034cef2c7efa71382f13270b7fdacfcb617bc49e
X-GitHub-Login: ArikRahman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The actual issue is a Nixpkgs anti-pattern called Import From Derivation (IFD)
---
 pkgs/by-name/ja/jank/package.nix | 47 +++++++++++++-------------------
 1 file changed, 19 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/ja/jank/package.nix b/pkgs/by-name/ja/jank/package.nix
index 8db876f7e7ac..74eab647e6b3 100644
--- a/pkgs/by-name/ja/jank/package.nix
+++ b/pkgs/by-name/ja/jank/package.nix
@@ -31,30 +31,14 @@ let
     rev = "v1.5.7";
     hash = "sha256-tNFWIT9ydfozB8dWcmTMuZLCQmQudTFJIkSr0aG7S44=";
   };
-
-  cmakeCxxFlags = lib.concatStringsSep " " [
-    (lib.trim (lib.readFile "${llvmPackages.clang}/nix-support/cc-cflags"))
-    (lib.trim (lib.readFile "${llvmPackages.clang}/nix-support/libc-crt1-cflags"))
-  ];
-
-  cmakeLinkerFlags = lib.concatStringsSep " " [
-    (lib.trim (lib.readFile "${llvmPackages.clang}/nix-support/cc-ldflags"))
-    "-Wl,-rpath,${llvmPackages.stdenv.cc.libc}/lib"
-    "-L${lib.getLib llvmPackages.libllvm}/lib"
-    "-L${lib.getLib bzip2}/lib"
-    "-L${lib.getLib openssl}/lib"
-    "-L${lib.getLib zlib}/lib"
-    "-L${lib.getLib zstd}/lib"
-    "-L${lib.getLib libedit}/lib"
-    "-L${lib.getLib libxml2}/lib"
-  ];
 in
 llvmPackages.stdenv.mkDerivation (finalAttrs: {
-  __structuredAttrs = true;
-  strictDeps = true;
   pname = "jank";
   version = "unstable-0.1-alpha-2026-05-22";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "jank-lang";
     repo = "jank";
@@ -82,10 +66,6 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     boost
   ];
 
-  # checkInputs = [
-  #   glibcLocales
-  # ];
-
   postPatch = ''
     patchShebangs ./compiler+runtime/bin/ar-merge
   '';
@@ -102,12 +82,23 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "jank_unity_build" true)
     (lib.cmakeBool "jank_test" finalAttrs.doCheck)
     (lib.cmakeBool "jank_force_phase_2" true)
-    "-DCMAKE_CXX_FLAGS=${cmakeCxxFlags}"
-    "-DCMAKE_EXE_LINKER_FLAGS=${cmakeLinkerFlags}"
-    "-DCMAKE_SHARED_LINKER_FLAGS=${cmakeLinkerFlags}"
-    "-DCMAKE_MODULE_LINKER_FLAGS=${cmakeLinkerFlags}"
   ];
 
+  # This runs as a bash script just before CMake configures the project
+  preConfigure = ''
+    local cxxFlags="$(cat ${llvmPackages.clang}/nix-support/cc-cflags) $(cat ${llvmPackages.clang}/nix-support/libc-crt1-cflags)"
+
+    local linkerFlags="$(cat ${llvmPackages.clang}/nix-support/cc-ldflags) -Wl,-rpath,${llvmPackages.stdenv.cc.libc}/lib -L${lib.getLib llvmPackages.libllvm}/lib -L${lib.getLib bzip2}/lib -L${lib.getLib openssl}/lib -L${lib.getLib zlib}/lib -L${lib.getLib zstd}/lib -L${lib.getLib libedit}/lib -L${lib.getLib libxml2}/lib"
+
+    # Append to the array created by structuredAttrs
+    cmakeFlags+=(
+      "-DCMAKE_CXX_FLAGS=$cxxFlags"
+      "-DCMAKE_EXE_LINKER_FLAGS=$linkerFlags"
+      "-DCMAKE_SHARED_LINKER_FLAGS=$linkerFlags"
+      "-DCMAKE_MODULE_LINKER_FLAGS=$linkerFlags"
+    )
+  '';
+
   env = {
     LC_ALL = "C.UTF-8";
   };
@@ -123,7 +114,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     description = "The native Clojure dialect hosted on LLVM with seamless C++ interop";
     homepage = "https://jank-lang.org";
     license = licenses.mpl20;
-    maintainers = [ ];
+    maintainers = with maintainers; [ arik ];
     platforms = platforms.linux ++ platforms.darwin;
     mainProgram = "jank";
   };
