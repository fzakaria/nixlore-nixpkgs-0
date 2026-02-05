From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] minimal-bootstrap.glibc: fix build on aarch64-linux
Date: Thu, 05 Feb 2026 19:40:02 +0000
Message-ID: <487398.patch.658c36dcd687@nixpkgs.nixlore.dev>
In-Reply-To: <487398@nixpkgs.nixlore.dev>
References: <487398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487398/commits/658c36dcd687395da0e7e442ca4a7db385bedaf2
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/glibc/default.nix      | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix
index 15680da46757..fe3b331a959c 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix
@@ -5,6 +5,7 @@
   fetchurl,
   bash,
   gcc,
+  gcc-glibc, # for hello-world test
   binutils,
   linux-headers,
   gnumake,
@@ -29,8 +30,9 @@ let
 
   linkerFile =
     {
-      x86_64-linux = "ld-linux-x86-64";
-      i686-linux = "ld-linux";
+      x86_64-linux = "ld-linux-x86-64.so.2";
+      i686-linux = "ld-linux.so.2";
+      aarch64-linux = "ld-linux-aarch64.so.1";
     }
     .${buildPlatform.system};
 
@@ -59,7 +61,7 @@ bash.runCommand "${pname}-${version}"
       bash.runCommand "${pname}-simple-program-${version}"
         {
           nativeBuildInputs = [
-            gcc
+            gcc-glibc # can't use musl-specialized gcc to test glibc
             binutils
           ];
         }
@@ -72,7 +74,7 @@ bash.runCommand "${pname}-${version}"
           }
           EOF
           gcc \
-            -Wl,--dynamic-linker=${result}/lib/${linkerFile}.so.2 \
+            -Wl,--dynamic-linker=${result}/lib/${linkerFile} \
             -B${result}/lib \
             -I${result}/include \
             -o test test.c
@@ -98,12 +100,14 @@ bash.runCommand "${pname}-${version}"
     cd build
     # libstdc++.so is built against musl and fails to link
     export CXX=false
+    # Work around issue relating to gettimeofday() in glibc 2.31
     bash ../configure \
       --prefix=$out \
       --build=${buildPlatform.config} \
       --host=${hostPlatform.config} \
       --with-headers=${linux-headers}/include \
-      --disable-dependency-tracking
+      --disable-dependency-tracking \
+      CFLAGS="-Wno-error=attribute-alias -O2"
 
     # Build
     make -j $NIX_BUILD_CORES
