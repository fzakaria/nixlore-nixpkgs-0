From: "n0099" <git@n0099.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] isl{,_0_2{0,3,7}}: using `nixpkgs.hostPlatform.gcc.arch` as the value of config `--with-gcc-arch` from https://www.gnu.org/software/autoconf-archive/ax_gcc_archflag.html and defaults this config to `unknown` instead of `generic` as it's not an valid value of `-march` but `-mtune`: https://gcc.gnu.org/onlinedocs/gcc/x86-Options.html#index-mtune-16
Date: Sat, 06 Jun 2026 02:11:38 +0000
Message-ID: <528642.patch.34632aeed7c3@nixpkgs.nixlore.dev>
In-Reply-To: <528642@nixpkgs.nixlore.dev>
References: <528642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528642/commits/34632aeed7c3fc51c5c6b111b6695272092eef5c
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/isl/0.20.0.nix  | 3 ---
 pkgs/development/libraries/isl/0.23.0.nix  | 3 ---
 pkgs/development/libraries/isl/0.27.0.nix  | 3 ---
 pkgs/development/libraries/isl/generic.nix | 5 +++--
 4 files changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/isl/0.20.0.nix b/pkgs/development/libraries/isl/0.20.0.nix
index d7567bebf298..0d245a29c802 100644
--- a/pkgs/development/libraries/isl/0.20.0.nix
+++ b/pkgs/development/libraries/isl/0.20.0.nix
@@ -5,7 +5,4 @@ import ./generic.nix rec {
     "https://libisl.sourceforge.io/isl-${version}.tar.xz"
   ];
   sha256 = "1akpgq0rbqbah5517blg2zlnfvjxfcl9cjrfc75nbcx5p2gnlnd5";
-  configureFlags = [
-    "--with-gcc-arch=generic" # don't guess -march=/mtune=
-  ];
 }
diff --git a/pkgs/development/libraries/isl/0.23.0.nix b/pkgs/development/libraries/isl/0.23.0.nix
index f7b2ecdb0aa4..95eb63ec2886 100644
--- a/pkgs/development/libraries/isl/0.23.0.nix
+++ b/pkgs/development/libraries/isl/0.23.0.nix
@@ -5,7 +5,4 @@ import ./generic.nix rec {
     "https://libisl.sourceforge.io/isl-${version}.tar.xz"
   ];
   sha256 = "sha256-XvxT767xUTAfTn3eOFa2aBLYFT3t4k+rF2c/gByGmPI=";
-  configureFlags = [
-    "--with-gcc-arch=generic" # don't guess -march=/mtune=
-  ];
 }
diff --git a/pkgs/development/libraries/isl/0.27.0.nix b/pkgs/development/libraries/isl/0.27.0.nix
index 8b798c05cdd7..18fef63e3408 100644
--- a/pkgs/development/libraries/isl/0.27.0.nix
+++ b/pkgs/development/libraries/isl/0.27.0.nix
@@ -5,7 +5,4 @@ import ./generic.nix rec {
     "https://libisl.sourceforge.io/isl-${version}.tar.xz"
   ];
   sha256 = "sha256-bYurtZ57Zy6Mt4cOh08/e4E7bgDmrz+LBPdXmWVkPVw=";
-  configureFlags = [
-    "--with-gcc-arch=generic" # don't guess -march=/mtune=
-  ];
 }
diff --git a/pkgs/development/libraries/isl/generic.nix b/pkgs/development/libraries/isl/generic.nix
index 8988e8faf982..3227db489c5a 100644
--- a/pkgs/development/libraries/isl/generic.nix
+++ b/pkgs/development/libraries/isl/generic.nix
@@ -2,7 +2,6 @@
   version,
   urls,
   sha256,
-  configureFlags ? [ ],
   patches ? [ ],
 }:
 
@@ -38,7 +37,9 @@ stdenv.mkDerivation {
     ];
   buildInputs = [ gmp ];
 
-  inherit configureFlags;
+  configureFlags = [
+    "--with-gcc-arch=${stdenv.hostPlatform.gcc.arch or "unknown"}" # https://repo.or.cz/isl.git/blob/24244001b17ffaebf3df5a668e8f6ca8697e99da:/m4/ax_gcc_archflag.m4
+  ];
 
   enableParallelBuilding = true;
 
