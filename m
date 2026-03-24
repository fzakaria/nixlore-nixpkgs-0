From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] minimal-bootstrap: glibc 2.42 -> 2.43, fix GCC build
Date: Tue, 24 Mar 2026 03:54:05 +0000
Message-ID: <502924.patch.4e27595b51e3@nixpkgs.nixlore.dev>
In-Reply-To: <502924@nixpkgs.nixlore.dev>
References: <502924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502924/commits/4e27595b51e3baa330e78ab0e8fc13902efb07a7
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the minimal-bootstrap glibc from 2.42 to 2.43.

glibc 2.43 introduces C23 const-preserving macros for strchr and
similar functions, which causes a -Werror=discarded-qualifiers failure
in libgomp when building GCC 15.2.0. Apply the upstream fix from
gcc commit 9c9d3aef2f66 via sed.
---
 pkgs/os-specific/linux/minimal-bootstrap/gcc/glibc.nix     | 6 ++++++
 pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix | 4 ++--
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/glibc.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/glibc.nix
index b91f1af133d5..39a24b64bad1 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/glibc.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/glibc.nix
@@ -123,6 +123,12 @@ bash.runCommand "${pname}-${version}"
     ln -s ../mpc-${mpcVersion} mpc
     ln -s ../isl-${islVersion} isl
 
+    # Fix libgomp build with glibc 2.43 C23 const-preserving strchr
+    # https://gcc.gnu.org/git/?p=gcc.git;a=commit;h=9c9d3aef2f66625d9cb03ef4baee10ed6648e681
+    # Remove when GCC >= 15.3 or >= 16.1
+    grep -q 'char \*q = strchr' libgomp/affinity-fmt.c || { echo "libgomp strchr fix no longer needed"; exit 1; }
+    sed -i 's/char \*q = strchr/const char *q = strchr/' libgomp/affinity-fmt.c
+
     # Configure
     export CC="gcc -Wl,-dynamic-linker -Wl,${musl}/lib/libc.so"
     export CXX="g++ -Wl,-dynamic-linker -Wl,${musl}/lib/libc.so"
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix
index 15680da46757..e6a2ce29c19e 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix
@@ -20,11 +20,11 @@
 }:
 let
   pname = "glibc";
-  version = "2.42";
+  version = "2.43";
 
   src = fetchurl {
     url = "mirror://gnu/libc/glibc-${version}.tar.xz";
-    hash = "sha256-0XdeMuRijmTvkw9DW2e7Y691may2viszW58Z8WUJ8X8=";
+    hash = "sha256-2chsa12920Oj4IJwxYRPxRd9GUQs9bjfS+fAfNX6ODE=";
   };
 
   linkerFile =
