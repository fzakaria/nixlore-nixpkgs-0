From: "n0099" <git@n0099.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libffi{,Real,_3_3}, darwin.libffi: using `nixpkgs.hostPlatform.gcc.arch` as the value of config `--with-gcc-arch` from https://www.gnu.org/software/autoconf-archive/ax_gcc_archflag.html and defaults this config to `unknown` instead of `generic` as it's not an valid value of `-march` but `-mtune`: https://gcc.gnu.org/onlinedocs/gcc/x86-Options.html#index-mtune-16
Date: Sat, 06 Jun 2026 02:11:39 +0000
Message-ID: <528642.patch.3168b1d724e3@nixpkgs.nixlore.dev>
In-Reply-To: <528642@nixpkgs.nixlore.dev>
References: <528642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528642/commits/3168b1d724e3dbb4d30cf4a45dec1cff558bc866
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libffiReal/package.nix                | 2 +-
 pkgs/by-name/li/libffi_3_3/package.nix                | 2 +-
 pkgs/os-specific/darwin/by-name/li/libffi/package.nix | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libffiReal/package.nix b/pkgs/by-name/li/libffiReal/package.nix
index 0869a82c1d16..c7cb4b25ee79 100644
--- a/pkgs/by-name/li/libffiReal/package.nix
+++ b/pkgs/by-name/li/libffiReal/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   configureFlags = [
-    "--with-gcc-arch=generic" # no detection of -march= or -mtune=
+    "--with-gcc-arch=${stdenv.hostPlatform.gcc.arch or "unknown"}" # https://github.com/libffi/libffi/blob/30c03c63aca3d1f5d7e9ce43de5b2edce930b0e5/m4/ax_gcc_archflag.m4
     "--enable-pax_emutramp"
   ];
 
diff --git a/pkgs/by-name/li/libffi_3_3/package.nix b/pkgs/by-name/li/libffi_3_3/package.nix
index 791799bc3337..9bb92506ca30 100644
--- a/pkgs/by-name/li/libffi_3_3/package.nix
+++ b/pkgs/by-name/li/libffi_3_3/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   configureFlags = [
-    "--with-gcc-arch=generic" # no detection of -march= or -mtune=
+    "--with-gcc-arch=${stdenv.hostPlatform.gcc.arch or "unknown"}" # https://github.com/libffi/libffi/blob/30c03c63aca3d1f5d7e9ce43de5b2edce930b0e5/m4/ax_gcc_archflag.m4
     "--enable-pax_emutramp"
 
     # Causes issues in downstream packages which misuse ffi_closure_alloc
diff --git a/pkgs/os-specific/darwin/by-name/li/libffi/package.nix b/pkgs/os-specific/darwin/by-name/li/libffi/package.nix
index 7aefb636900e..b0f977f40b0e 100644
--- a/pkgs/os-specific/darwin/by-name/li/libffi/package.nix
+++ b/pkgs/os-specific/darwin/by-name/li/libffi/package.nix
@@ -47,7 +47,7 @@ mkAppleDerivation (finalAttrs: {
   ];
 
   configureFlags = [
-    "--with-gcc-arch=generic" # no detection of -march= or -mtune=
+    "--with-gcc-arch=${stdenv.hostPlatform.gcc.arch or "unknown"}" # https://github.com/libffi/libffi/blob/30c03c63aca3d1f5d7e9ce43de5b2edce930b0e5/m4/ax_gcc_archflag.m4
     "--enable-builddir=build"
   ];
 
