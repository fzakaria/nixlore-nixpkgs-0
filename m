From: "ArikRahman" <arik@tamu.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] Update default.nix
Date: Sun, 24 May 2026 04:19:38 +0000
Message-ID: <523533.patch.1fa6bd2b5b78@nixpkgs.nixlore.dev>
In-Reply-To: <523533@nixpkgs.nixlore.dev>
References: <523533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523533/commits/1fa6bd2b5b78b52760cd98817d5259d5e7d0046e
X-GitHub-Login: ArikRahman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/jank/default.nix | 116 +++++++++++++++++++-
 1 file changed, 111 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/jank/default.nix b/pkgs/development/compilers/jank/default.nix
index f4ce3d8946ed..6e8bdb0eed53 100644
--- a/pkgs/development/compilers/jank/default.nix
+++ b/pkgs/development/compilers/jank/default.nix
@@ -1,6 +1,54 @@
-{ lib, stdenv, fetchFromGitHub, llvmPackages, ... }:
+{ lib
+, fetchFromGitHub
+, llvmPackages_22
+, cmake
+, ninja
+, git
+, bzip2
+, openssl
+, zstd
+, zlib
+, libedit
+, libxml2
+, boost
+, glibcLocales
+}:
 
-stdenv.mkDerivation rec {
+let
+  llvmPackages = llvmPackages_22;
+
+  libdwarf-lite-src = fetchFromGitHub {
+    owner = "jeremy-rifkin";
+    repo = "libdwarf-lite";
+    rev = "5e71a74491dddc231664bbcd6a8cf8a8643918e9";
+    hash = "sha256-qHikjAG5xuuHquqqKGuiDHXVZSlg/MbNp9JNSAKM/Hs=";
+  };
+
+  zstd-src = fetchFromGitHub {
+    owner = "facebook";
+    repo = "zstd";
+    rev = "v1.5.7";
+    hash = "sha256-tNFWIT9ydfozB8dWcmTMuZLCQmQudTFJIkSr0aG7S44=";
+  };
+
+  cmakeCxxFlags = lib.concatStringsSep " " [
+    (lib.trim (lib.readFile "${llvmPackages.clang}/nix-support/cc-cflags"))
+    (lib.trim (lib.readFile "${llvmPackages.clang}/nix-support/libc-crt1-cflags"))
+  ];
+
+  cmakeLinkerFlags = lib.concatStringsSep " " [
+    (lib.trim (lib.readFile "${llvmPackages.clang}/nix-support/cc-ldflags"))
+    "-Wl,-rpath,${llvmPackages.stdenv.cc.libc}/lib"
+    "-L${lib.getLib llvmPackages.libllvm}/lib"
+    "-L${lib.getLib bzip2}/lib"
+    "-L${lib.getLib openssl}/lib"
+    "-L${lib.getLib zlib}/lib"
+    "-L${lib.getLib zstd}/lib"
+    "-L${lib.getLib libedit}/lib"
+    "-L${lib.getLib libxml2}/lib"
+  ];
+in
+llvmPackages.stdenv.mkDerivation (finalAttrs: {
   pname = "jank";
   version = "unstable-2026-05-22";
 
@@ -9,14 +57,72 @@ stdenv.mkDerivation rec {
     repo = "jank";
     rev = "86cd33b8edb7504209719f43391a185b84211a0c";
     hash = "sha256-bvm9jI6D6m0hQ+plQuEVwv25sw+KlKFVvPtsmAc31KE=";
+    fetchSubmodules = true;
   };
 
-  buildInputs = [ llvmPackages.llvm ];
+  nativeBuildInputs = [
+    llvmPackages.clang
+    llvmPackages.libclang.dev
+    cmake
+    git
+    ninja
+  ];
+
+  buildInputs = [
+    llvmPackages.libllvm.dev
+    bzip2
+    openssl
+    zstd
+    libedit
+    libxml2
+    boost
+  ];
+
+  checkInputs = [
+    glibcLocales
+  ];
+
+  postPatch = ''
+    patchShebangs ./compiler+runtime/bin/ar-merge
+  '';
+
+  preConfigure = ''
+    cmakeFlagsArray+=(
+      "-DCMAKE_CXX_FLAGS=${lib.escapeShellArg cmakeCxxFlags}"
+      "-DCMAKE_EXE_LINKER_FLAGS=${lib.escapeShellArg cmakeLinkerFlags}"
+      "-DCMAKE_SHARED_LINKER_FLAGS=${lib.escapeShellArg cmakeLinkerFlags}"
+      "-DCMAKE_MODULE_LINKER_FLAGS=${lib.escapeShellArg cmakeLinkerFlags}"
+    )
+  '';
+
+  hardeningDisable = [ "fortify" ];
+
+  cmakeBuildDir = "./compiler+runtime/build";
+  cmakeDir = "../compiler+runtime";
+  cmakeFlags = [
+    "-DCMAKE_SKIP_RPATH=ON"
+    "-DFETCHCONTENT_SOURCE_DIR_LIBDWARF=${libdwarf-lite-src}"
+    "-DFETCHCONTENT_SOURCE_DIR_ZSTD=${zstd-src}"
+    (lib.cmakeBool "jank_unity_build" true)
+    (lib.cmakeBool "jank_test" finalAttrs.doCheck)
+    (lib.cmakeBool "jank_force_phase_2" true)
+  ];
+
+  LC_ALL = "C.UTF-8";
+
+  doCheck = true;
+  checkPhase = ''
+    pushd compiler+runtime
+    ./build/jank-test
+    popd
+  '';
 
   meta = with lib; {
-    description = "The native Clojure dialect hosted on LLVM";
+    description = "The native Clojure dialect hosted on LLVM with seamless C++ interop";
     homepage = "https://jank-lang.org";
     license = licenses.mpl20;
     maintainers = with maintainers; [ arik ];
+    platforms = platforms.linux ++ platforms.darwin;
+    mainProgram = "jank";
   };
-}
+})
