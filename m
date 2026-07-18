From: "Arik" <40479733+ArikRahman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] jank: fix extraneous comments
Date: Sat, 18 Jul 2026 04:18:15 +0000
Message-ID: <543118.patch.2e5858b28437@nixpkgs.nixlore.dev>
In-Reply-To: <543118@nixpkgs.nixlore.dev>
References: <543118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543118/commits/2e5858b2843706388e1d192cb0b0b9673935b66e
X-GitHub-Login: ArikRahman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jank/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/ja/jank/package.nix b/pkgs/by-name/ja/jank/package.nix
index 6b62dde385a2..e9c84dd3a631 100644
--- a/pkgs/by-name/ja/jank/package.nix
+++ b/pkgs/by-name/ja/jank/package.nix
@@ -37,16 +37,13 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   pname = "jank";
   version = "0.1.0";
 
-  # add these two lines to satisfy nix tests, and remember to nix fmt before commit
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "jank-lang";
     repo = "jank";
-    # rev = "86cd33b8edb7504209719f43391a185b84211a0c";
     rev = "7d185b25dacce7950bf7194830aad90c5b1bb6aa";
-    # hash = lib.fakeHash;
     hash = "sha256-og8BVjFAQwlS2M9js6+5lk6VMZXLuySH+eC5pLvmA8I=";
     fetchSubmodules = true;
 
@@ -74,7 +71,6 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     patchShebangs ./compiler+runtime/bin/ar-merge
   '';
-  # new pkgs must fortify to satisfy nixpkgs tests
   hardeningDisable = [ "fortify" ];
 
   cmakeBuildDir = "compiler+runtime/build";
@@ -88,13 +84,11 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "jank_test" finalAttrs.doCheck)
   ];
 
-  # This runs as a bash script just before CMake configures the project
   preConfigure = ''
     local cxxFlags="$(cat ${llvmPackages.clang}/nix-support/cc-cflags) $(cat ${llvmPackages.clang}/nix-support/libc-crt1-cflags)"
 
     local linkerFlags="$(cat ${llvmPackages.clang}/nix-support/cc-ldflags) -Wl,-rpath,${llvmPackages.stdenv.cc.libc}/lib -L${lib.getLib llvmPackages.libllvm}/lib -L${lib.getLib bzip2}/lib -L${lib.getLib openssl}/lib -L${lib.getLib zlib}/lib -L${lib.getLib zstd}/lib -L${lib.getLib libedit}/lib -L${lib.getLib libxml2}/lib"
 
-    # Append to the array created by structuredAttrs
     cmakeFlags+=(
       "-DCMAKE_CXX_FLAGS=$cxxFlags"
       "-DCMAKE_EXE_LINKER_FLAGS=$linkerFlags"
