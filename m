From: "Mauricio Scheffer" <mauricioscheffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] micromamba: simplify as a wrapper over mamba-cpp
Date: Wed, 10 Dec 2025 11:25:43 +0000
Message-ID: <469562.patch.cf3c4995b202@nixpkgs.nixlore.dev>
In-Reply-To: <469562@nixpkgs.nixlore.dev>
References: <469562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469562/commits/cf3c4995b2025a57007abd335693933f6a6cb742
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2bb2a45ff1f7872c62b161dac9ef4271d2a937c5)
---
 pkgs/by-name/mi/micromamba/package.nix | 81 +++++---------------------
 1 file changed, 13 insertions(+), 68 deletions(-)

diff --git a/pkgs/by-name/mi/micromamba/package.nix b/pkgs/by-name/mi/micromamba/package.nix
index fa003a439763..792aabefc629 100644
--- a/pkgs/by-name/mi/micromamba/package.nix
+++ b/pkgs/by-name/mi/micromamba/package.nix
@@ -1,80 +1,25 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  bzip2,
-  cli11,
-  cmake,
-  curl,
-  ghc_filesystem,
-  libarchive,
-  libsolv,
-  yaml-cpp,
-  nlohmann_json,
-  python3,
-  reproc,
-  spdlog,
-  tl-expected,
+  mamba-cpp,
 }:
 
-let
-  libsolv' = libsolv.overrideAttrs (oldAttrs: {
-    cmakeFlags = oldAttrs.cmakeFlags ++ [
-      "-DENABLE_CONDA=true"
-    ];
-
-    patches = [
-      # Apply the same patch as in the "official" boa-forge build:
-      # https://github.com/mamba-org/boa-forge/tree/master/libsolv
-      (fetchpatch {
-        url = "https://raw.githubusercontent.com/mamba-org/boa-forge/20530f80e2e15012078d058803b6e2c75ed54224/libsolv/conda_variant_priorization.patch";
-        sha256 = "1iic0yx7h8s662hi2jqx68w5kpyrab4fr017vxd4wyxb6wyk35dd";
-      })
-    ];
-  });
-in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "micromamba";
-  version = "1.5.8";
-
-  src = fetchFromGitHub {
-    owner = "mamba-org";
-    repo = "mamba";
-    rev = "micromamba-" + version;
-    hash = "sha256-sxZDlMFoMLq2EAzwBVO++xvU1C30JoIoZXEX/sqkXS0=";
-  };
+  version = mamba-cpp.version;
 
-  nativeBuildInputs = [ cmake ];
+  dontUnpack = true;
+  dontBuild = true;
+  dontConfigure = true;
 
-  buildInputs = [
-    bzip2
-    cli11
-    nlohmann_json
-    curl
-    libarchive
-    yaml-cpp
-    libsolv'
-    reproc
-    spdlog
-    ghc_filesystem
-    python3
-    tl-expected
-  ];
+  installPhase = ''
+    mkdir -p $out/bin
+    ln -s ${mamba-cpp}/bin/mamba $out/bin/micromamba
+  '';
 
-  cmakeFlags = [
-    "-DBUILD_LIBMAMBA=ON"
-    "-DBUILD_SHARED=ON"
-    "-DBUILD_MICROMAMBA=ON"
-    # "-DCMAKE_VERBOSE_MAKEFILE:BOOL=ON"
-  ];
-
-  meta = with lib; {
-    description = "Reimplementation of the conda package manager";
-    homepage = "https://github.com/mamba-org/mamba";
-    license = licenses.bsd3;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ mausch ];
+  meta = mamba-cpp.meta // {
+    maintainers = with lib.maintainers; [ mausch ];
     mainProgram = "micromamba";
   };
+
 }
