From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gccNGPackages: install static archives of the runtime libraries
Date: Wed, 14 Oct 2026 12:22:34 +0000
Message-ID: <573992.patch.16f8aff37e3c@nixpkgs.nixlore.dev>
In-Reply-To: <573992@nixpkgs.nixlore.dev>
References: <573992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573992/commits/16f8aff37e3c415d9978257121a1c8fa8624bd5d
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stdenv passes `--disable-static` unless told otherwise, so libstdc++,
libatomic, libssp, libquadmath, libgfortran, libgomp and libsanitizer
were shipped without their `.a` files. The monolithic `gcc` sets
`dontDisableStatic` and installs both; do the same.

Without them `-static-libstdc++` quietly links the shared library
instead. On MinGW that leaves DLLs such as dxvk's depending on
`libstdc++-6.dll`.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../development/compilers/gcc/ng/common/libatomic/default.nix | 4 ++++
 .../compilers/gcc/ng/common/libgfortran/default.nix           | 4 ++++
 pkgs/development/compilers/gcc/ng/common/libgomp/default.nix  | 4 ++++
 .../compilers/gcc/ng/common/libquadmath/default.nix           | 4 ++++
 .../compilers/gcc/ng/common/libsanitizer/default.nix          | 4 ++++
 pkgs/development/compilers/gcc/ng/common/libssp/default.nix   | 4 ++++
 .../development/compilers/gcc/ng/common/libstdcxx/default.nix | 4 ++++
 7 files changed, 28 insertions(+)

diff --git a/pkgs/development/compilers/gcc/ng/common/libatomic/default.nix b/pkgs/development/compilers/gcc/ng/common/libatomic/default.nix
index 1bfcd1b18fc7..810d2155bd3c 100644
--- a/pkgs/development/compilers/gcc/ng/common/libatomic/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/libatomic/default.nix
@@ -85,6 +85,10 @@ stdenv.mkDerivation (finalAttrs: {
     "host"
   ];
 
+  # Install the static archives as well: `-static-libstdc++`, `-static` and
+  # friends need them, and quietly link the shared libraries without them.
+  dontDisableStatic = true;
+
   configureFlags = [
     "--disable-dependency-tracking"
     "cross_compiling=true"
diff --git a/pkgs/development/compilers/gcc/ng/common/libgfortran/default.nix b/pkgs/development/compilers/gcc/ng/common/libgfortran/default.nix
index 7d78cf2eb1a1..62846e00fc03 100644
--- a/pkgs/development/compilers/gcc/ng/common/libgfortran/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/libgfortran/default.nix
@@ -175,6 +175,10 @@ stdenv.mkDerivation (finalAttrs: {
     "host"
   ];
 
+  # Install the static archives as well: `-static-libstdc++`, `-static` and
+  # friends need them, and quietly link the shared libraries without them.
+  dontDisableStatic = true;
+
   configureFlags = [
     "--disable-dependency-tracking"
     "gcc_cv_target_thread_file=single"
diff --git a/pkgs/development/compilers/gcc/ng/common/libgomp/default.nix b/pkgs/development/compilers/gcc/ng/common/libgomp/default.nix
index c87ec8b3eff4..70f9a4932687 100644
--- a/pkgs/development/compilers/gcc/ng/common/libgomp/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/libgomp/default.nix
@@ -73,6 +73,10 @@ stdenv.mkDerivation (finalAttrs: {
     "host"
   ];
 
+  # Install the static archives as well: `-static-libstdc++`, `-static` and
+  # friends need them, and quietly link the shared libraries without them.
+  dontDisableStatic = true;
+
   configureFlags = [
     "--disable-dependency-tracking"
     "cross_compiling=true"
diff --git a/pkgs/development/compilers/gcc/ng/common/libquadmath/default.nix b/pkgs/development/compilers/gcc/ng/common/libquadmath/default.nix
index 21255892d2a0..82abfb7351f9 100644
--- a/pkgs/development/compilers/gcc/ng/common/libquadmath/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/libquadmath/default.nix
@@ -54,6 +54,10 @@ stdenv.mkDerivation (finalAttrs: {
     isGNU = true;
   };
 
+  # Install the static archives as well: `-static-libstdc++`, `-static` and
+  # friends need them, and quietly link the shared libraries without them.
+  dontDisableStatic = true;
+
   meta = gcc_meta // {
     homepage = "https://gcc.gnu.org/";
   };
diff --git a/pkgs/development/compilers/gcc/ng/common/libsanitizer/default.nix b/pkgs/development/compilers/gcc/ng/common/libsanitizer/default.nix
index c0a3a238e020..4b5b6c9d9d72 100644
--- a/pkgs/development/compilers/gcc/ng/common/libsanitizer/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/libsanitizer/default.nix
@@ -81,6 +81,10 @@ stdenv.mkDerivation (finalAttrs: {
     isGNU = true;
   };
 
+  # Install the static archives as well: `-static-libstdc++`, `-static` and
+  # friends need them, and quietly link the shared libraries without them.
+  dontDisableStatic = true;
+
   meta = gcc_meta // {
     homepage = "https://gcc.gnu.org/";
   };
diff --git a/pkgs/development/compilers/gcc/ng/common/libssp/default.nix b/pkgs/development/compilers/gcc/ng/common/libssp/default.nix
index 45840d75f3bb..df575f375b6c 100644
--- a/pkgs/development/compilers/gcc/ng/common/libssp/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/libssp/default.nix
@@ -77,6 +77,10 @@ stdenv.mkDerivation (finalAttrs: {
     "host"
   ];
 
+  # Install the static archives as well: `-static-libstdc++`, `-static` and
+  # friends need them, and quietly link the shared libraries without them.
+  dontDisableStatic = true;
+
   configureFlags = [
     "--disable-dependency-tracking"
     "cross_compiling=true"
diff --git a/pkgs/development/compilers/gcc/ng/common/libstdcxx/default.nix b/pkgs/development/compilers/gcc/ng/common/libstdcxx/default.nix
index 8147d3c44aa2..091863d938ea 100644
--- a/pkgs/development/compilers/gcc/ng/common/libstdcxx/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/libstdcxx/default.nix
@@ -232,6 +232,10 @@ stdenv.mkDerivation (finalAttrs: {
     postConfigureHooks+=(enableStaticInLibtool)
   '';
 
+  # Install the static archives as well: `-static-libstdc++`, `-static` and
+  # friends need them, and quietly link the shared libraries without them.
+  dontDisableStatic = true;
+
   configurePlatforms = [
     "build"
     "host"
