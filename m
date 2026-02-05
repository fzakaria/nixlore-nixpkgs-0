From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] minimal-bootstrap.tinycc-musl: update to unstable-2026-02-04
Date: Thu, 05 Feb 2026 19:39:54 +0000
Message-ID: <487398.patch.d639e84b0968@nixpkgs.nixlore.dev>
In-Reply-To: <487398@nixpkgs.nixlore.dev>
References: <487398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487398/commits/d639e84b09686a0916f3d1f13dacebe86d2b956d
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/musl/tcc.nix      |  7 ++++++
 .../linux/minimal-bootstrap/tinycc/common.nix |  4 ++--
 .../linux/minimal-bootstrap/tinycc/musl.nix   | 23 +++++++++++--------
 3 files changed, 22 insertions(+), 12 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/musl/tcc.nix b/pkgs/os-specific/linux/minimal-bootstrap/musl/tcc.nix
index 942399975fe8..aefccdb95918 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/musl/tcc.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/musl/tcc.nix
@@ -79,6 +79,13 @@ bash.runCommand "${pname}-${version}"
     rm src/math/i386/*.c
     rm src/math/x86_64/*.c
 
+    # TODO: Implement p2align in tcc to fill with nops.
+    # Right now it just fills with undefined instructions,
+    # which is a big no-no.
+    sed -i 's|.p2align 4||' src/string/aarch64/memset.S
+    sed -i 's|.p2align 3||' src/string/aarch64/memcpy.S
+    sed -i 's|.p2align 4||' src/string/aarch64/memcpy.S
+
     # Configure
     bash ./configure \
       --prefix=$out \
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/tinycc/common.nix b/pkgs/os-specific/linux/minimal-bootstrap/tinycc/common.nix
index 3233e09451f2..754dc42cb6e2 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/tinycc/common.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/tinycc/common.nix
@@ -70,12 +70,12 @@ rec {
         "${src}/lib/libtcc1.c"
         "${src}/lib/va_list.c"
       ]
-      ++ buildPlatform.isAarch64 "${src}/lib/lib-arm64.c"),
+      ++ (lib.optional buildPlatform.isAarch64 "${src}/lib/lib-arm64.c"),
       libtccObjects ? [
         "libtcc1.o"
         "va_list.o"
       ]
-      ++ buildPlatform.isAarch64 "lib-arm64.o"),
+      ++ (lib.optional buildPlatform.isAarch64 "lib-arm64.o"),
       libtccBuildOptions,
       meta,
     }:
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/tinycc/musl.nix b/pkgs/os-specific/linux/minimal-bootstrap/tinycc/musl.nix
index 4fceaf33471d..4538f80e142e 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/tinycc/musl.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/tinycc/musl.nix
@@ -11,18 +11,19 @@
 }:
 let
   pname = "tinycc-musl";
-  version = "unstable-2025-12-03";
-  rev = "cb41cbfe717e4c00d7bb70035cda5ee5f0ff9341";
+  version = "unstable-2026-02-04";
+  rev = "2125026688ba461af889ae20ff59f74abaaa767c";
 
   src = fetchurl {
-    url = "https://repo.or.cz/tinycc.git/snapshot/${rev}.tar.gz";
-    hash = "sha256-MRuqq3TKcfIahtUWdhAcYhqDiGPkAjS8UTMsDE+/jGU=";
+    url = "https://codeberg.org/aleksi/tinycc/archive/${rev}.tar.gz";
+    hash = "sha256-XcF0Bct24gj4kQuxjKDivvTel3m89YclO+q6Bg4o7uc=";
   };
 
   tccTarget =
     {
       i686-linux = "I386";
       x86_64-linux = "X86_64";
+      aarch64-linux = "ARM64";
     }
     .${buildPlatform.system};
 
@@ -38,6 +39,7 @@ let
     platforms = [
       "i686-linux"
       "x86_64-linux"
+      "aarch64-linux"
     ];
   };
 
@@ -56,14 +58,10 @@ let
       ''
         # Unpack
         tar xzf ${src}
-        cd tinycc-${builtins.substring 0 7 rev}
+        cd tinycc
 
         # Patch
         ${lib.concatMapStringsSep "\n" (f: "patch -Np0 -i ${f}") patches}
-        replace --file i386-asm.c --output i386-asm.c --match-on "switch(size)" --replace-with "if (reg >= 8) { cstr_printf(add_str, \"%%r%d%c\", reg, (size == 1) ? 'b' : ((size == 2) ? 'w' : ((size == 4) ? 'd' : ' '))); return; } switch(size)"
-
-        # If performing ptr + (-1) for example, the offset should be ptrdiff_t and not size_t
-        replace --file tccgen.c --output tccgen.c --match-on "vpush_type_size(pointed_type(&vtop[-1].type), &align);" --replace-with "vpush_type_size(pointed_type(&vtop[-1].type), &align); if (!(vtop[-1].type.t & VT_UNSIGNED)) gen_cast_s(VT_PTRDIFF_T);"
 
         # Configure
         touch config.h
@@ -135,7 +133,12 @@ let
         rm -f libtcc1.a
         ./tcc-musl -c -D HAVE_CONFIG_H=1 lib/libtcc1.c
         ./tcc-musl -c -D HAVE_CONFIG_H=1 lib/alloca.S
-        ./tcc-musl -ar cr libtcc1.a libtcc1.o alloca.o
+        if [ aarch64-linux = "${buildPlatform.system}" ]; then
+          ./tcc-musl -g -c -D HAVE_CONFIG_H=1 lib/lib-arm64.c
+          ./tcc-musl -ar cr libtcc1.a libtcc1.o alloca.o lib-arm64.o
+        else
+          ./tcc-musl -ar cr libtcc1.a libtcc1.o alloca.o
+        fi
 
         # Install
         install -D tcc-musl $out/bin/tcc
