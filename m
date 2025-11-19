From: "bpavuk" <boulderobscura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rizin: add `binutils` dependency
Date: Wed, 19 Nov 2025 15:56:00 +0000
Message-ID: <463219.patch.0fd203ae378a@nixpkgs.nixlore.dev>
In-Reply-To: <463219@nixpkgs.nixlore.dev>
References: <463219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463219/commits/0fd203ae378af285d89ebc9344299598a26bea4a
X-GitHub-Login: bpavuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/rizin/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/tools/analysis/rizin/default.nix b/pkgs/development/tools/analysis/rizin/default.nix
index 35e6374b623d..2d6eeb289d6f 100644
--- a/pkgs/development/tools/analysis/rizin/default.nix
+++ b/pkgs/development/tools/analysis/rizin/default.nix
@@ -24,6 +24,7 @@
   capstone,
   tree-sitter,
   zstd,
+  binutils,
 }:
 
 let
@@ -107,6 +108,7 @@ let
       xxHash
       xz
       zstd
+      binutils
     ];
 
     postPatch = ''
@@ -115,6 +117,11 @@ let
       # https://github.com/mesonbuild/meson/pull/9904
       substituteInPlace meson.build \
         --replace "import('python').find_installation()" "find_program('python3')"
+
+      substituteInPlace \
+        librz/arch/p/asm/asm_x86_as.c \
+        librz/arch/p/asm/asm_ppc_as.c \
+        --replace '"as"' '"${binutils}/bin/as"'
     '';
 
     passthru = rec {
