From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] minimal-bootstrap.coreutils{,-static}: 9.4 -> 9.9
Date: Mon, 12 Jan 2026 14:27:49 +0000
Message-ID: <479367.patch.9e5ef6fccb9f@nixpkgs.nixlore.dev>
In-Reply-To: <479367@nixpkgs.nixlore.dev>
References: <479367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479367/commits/9e5ef6fccb9f56ce4f24c79ae39778e74b96d4e6
X-GitHub-Login: pblgomez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/coreutils/musl.nix | 18 ++++++++++++++----
 .../minimal-bootstrap/coreutils/static.nix     |  7 ++++---
 2 files changed, 18 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/coreutils/musl.nix b/pkgs/os-specific/linux/minimal-bootstrap/coreutils/musl.nix
index bf6506d422ba..d48c843cfef7 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/coreutils/musl.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/coreutils/musl.nix
@@ -15,11 +15,11 @@
 let
   inherit (import ./common.nix { inherit lib; }) meta;
   pname = "bootstrap-coreutils-musl";
-  version = "9.4";
+  version = "9.9";
 
   src = fetchurl {
     url = "mirror://gnu/coreutils/coreutils-${version}.tar.gz";
-    hash = "sha256-X2ANkJOXOwr+JTk9m8GMRPIjJlf0yg2V6jHHAutmtzk=";
+    hash = "sha256-kacZ/Pkj3mhgFvLI0ISovh95PzQXOGEnPEZo98Za+Uo=";
   };
 
   configureFlags = [
@@ -33,6 +33,12 @@ let
     # Disable PATH_MAX for better reproducibility
     "gl_cv_func_getcwd_path_max=\"no, but it is partly working\""
     "gl_cv_have_unlimited_file_name_length=no"
+
+    # test crashes bash-2.05b?
+    "gl_cv_func_pthread_rwlock_good_waitqueue=no"
+
+    # depends on linux/version.h, which is not present at this stage
+    "gl_cv_func_copy_file_range=no"
   ];
 in
 bash.runCommand "${pname}-${version}"
@@ -68,8 +74,12 @@ bash.runCommand "${pname}-${version}"
     bash ./configure ${lib.concatStringsSep " " configureFlags}
 
     # Build
-    make -j $NIX_BUILD_CORES AR="tcc -ar" MAKEINFO="true"
+    #
+    # Set SUBDIRS=. to avoid cd'ing to gnulib-tests. Those have
+    # compilation issues related to pthread and linux/*.h not
+    # being available.
+    make -j $NIX_BUILD_CORES AR="tcc -ar" MAKEINFO="true" SUBDIRS=.
 
     # Install
-    make -j $NIX_BUILD_CORES install MAKEINFO="true"
+    make -j $NIX_BUILD_CORES install MAKEINFO="true" SUBDIRS=.
   ''
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/coreutils/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/coreutils/static.nix
index 97dfa7642ce1..304199e283c4 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/coreutils/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/coreutils/static.nix
@@ -15,15 +15,16 @@
   findutils,
   gnutar,
   gzip,
+  linux-headers,
 }:
 let
   inherit (import ./common.nix { inherit lib; }) meta;
   pname = "coreutils-static";
-  version = "9.4";
+  version = "9.9";
 
   src = fetchurl {
     url = "mirror://gnu/coreutils/coreutils-${version}.tar.gz";
-    hash = "sha256-X2ANkJOXOwr+JTk9m8GMRPIjJlf0yg2V6jHHAutmtzk=";
+    hash = "sha256-kacZ/Pkj3mhgFvLI0ISovh95PzQXOGEnPEZo98Za+Uo=";
   };
 
   configureFlags = [
@@ -34,7 +35,7 @@ let
     "--enable-no-install-program=stdbuf"
     "--enable-single-binary=symlinks"
     "CC=musl-gcc"
-    "CFLAGS=-static"
+    "CFLAGS=\"-static -I${linux-headers}/include\""
   ];
 in
 bash.runCommand "${pname}-${version}"
