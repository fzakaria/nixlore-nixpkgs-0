From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] minimal-bootstrap.gcc-{latest,glibc}: 13.2.0 -> 15.2.0
Date: Mon, 12 Jan 2026 14:27:58 +0000
Message-ID: <479367.patch.34483c1bb66f@nixpkgs.nixlore.dev>
In-Reply-To: <479367@nixpkgs.nixlore.dev>
References: <479367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479367/commits/34483c1bb66f99bd26279856c37011cfcf047eec
X-GitHub-Login: pblgomez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/minimal-bootstrap/gcc/glibc.nix    | 8 ++++----
 pkgs/os-specific/linux/minimal-bootstrap/gcc/latest.nix   | 8 ++++----
 .../linux/minimal-bootstrap/gnumake/static.nix            | 5 ++++-
 3 files changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/glibc.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/glibc.nix
index e701b4c9e710..b91f1af133d5 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/glibc.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/glibc.nix
@@ -22,7 +22,7 @@
 }:
 let
   pname = "gcc";
-  version = "13.2.0";
+  version = "15.2.0";
   linkerName =
     {
       i686-linux = "ld-linux.so.2";
@@ -32,7 +32,7 @@ let
 
   src = fetchurl {
     url = "mirror://gnu/gcc/gcc-${version}/gcc-${version}.tar.xz";
-    hash = "sha256-4nXnZEKmBnNBon8Exca4PYYTFEAEwEE1KIY9xrXHQ9o=";
+    hash = "sha256-Q4/ZloJrDIJIWinaA6ctcdbjVBqD7HAt9Ccfb+Al0k4=";
   };
 
   gmpVersion = "6.3.0";
@@ -41,10 +41,10 @@ let
     hash = "sha256-o8K4AgG4nmhhb0rTC8Zq7kknw85Q4zkpyoGdXENTiJg=";
   };
 
-  mpfrVersion = "4.2.1";
+  mpfrVersion = "4.2.2";
   mpfr = fetchurl {
     url = "mirror://gnu/mpfr/mpfr-${mpfrVersion}.tar.xz";
-    hash = "sha256-J3gHNTpnJpeJlpRa8T5Sgp46vXqaW3+yeTiU4Y8fy7I=";
+    hash = "sha256-tnugOD736KhWNzTi6InvXsPDuJigHQD6CmhprYHGzgE=";
   };
 
   mpcVersion = "1.3.1";
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/latest.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/latest.nix
index f028819e8190..d217354f44be 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/latest.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/latest.nix
@@ -21,11 +21,11 @@
 }:
 let
   pname = "gcc";
-  version = "13.2.0";
+  version = "15.2.0";
 
   src = fetchurl {
     url = "mirror://gnu/gcc/gcc-${version}/gcc-${version}.tar.xz";
-    hash = "sha256-4nXnZEKmBnNBon8Exca4PYYTFEAEwEE1KIY9xrXHQ9o=";
+    hash = "sha256-Q4/ZloJrDIJIWinaA6ctcdbjVBqD7HAt9Ccfb+Al0k4=";
   };
 
   gmpVersion = "6.3.0";
@@ -34,10 +34,10 @@ let
     hash = "sha256-o8K4AgG4nmhhb0rTC8Zq7kknw85Q4zkpyoGdXENTiJg=";
   };
 
-  mpfrVersion = "4.2.1";
+  mpfrVersion = "4.2.2";
   mpfr = fetchurl {
     url = "mirror://gnu/mpfr/mpfr-${mpfrVersion}.tar.xz";
-    hash = "sha256-J3gHNTpnJpeJlpRa8T5Sgp46vXqaW3+yeTiU4Y8fy7I=";
+    hash = "sha256-tnugOD736KhWNzTi6InvXsPDuJigHQD6CmhprYHGzgE=";
   };
 
   mpcVersion = "1.3.1";
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnumake/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnumake/static.nix
index 1a641352f2e0..71ba606e2b45 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gnumake/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnumake/static.nix
@@ -71,12 +71,15 @@ bash.runCommand "${pname}-${version}"
     ${lib.concatMapStringsSep "\n" (f: "patch -Np1 -i ${f}") patches}
 
     # Configure
+    #
+    # Use std=gnu17 to avoid issue GCC 15.2.0 incompatibility.
+    # There is no newer release of gnumake available right now.
     bash ./configure \
       --prefix=$out \
       --build=${buildPlatform.config} \
       --host=${hostPlatform.config} \
       CC=musl-gcc \
-      CFLAGS=-static
+      CFLAGS="-static -std=gnu17"
 
     # Build
     make -j $NIX_BUILD_CORES
