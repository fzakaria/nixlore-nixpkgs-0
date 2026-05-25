From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fwts: link against zlib
Date: Mon, 25 May 2026 18:39:59 +0000
Message-ID: <524135.patch.50e9abd4d5ed@nixpkgs.nixlore.dev>
In-Reply-To: <524135@nixpkgs.nixlore.dev>
References: <524135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524135/commits/50e9abd4d5edb178ad89cac1936a488a8301d16e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e78b4e7f91aef76f92f9d431a1af770523983e3f)
---
 pkgs/os-specific/linux/fwts/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/os-specific/linux/fwts/default.nix b/pkgs/os-specific/linux/fwts/default.nix
index 13560cd6a965..413833c51755 100644
--- a/pkgs/os-specific/linux/fwts/default.nix
+++ b/pkgs/os-specific/linux/fwts/default.nix
@@ -14,6 +14,7 @@
   dmidecode,
   acpica-tools,
   libbsd,
+  zlib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -44,6 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     dmidecode
     acpica-tools
     libbsd
+    zlib
   ];
 
   postPatch = ''
@@ -55,6 +57,10 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace src/lib/src/fwts_devicetree.c \
                       src/devicetree/dt_base/dt_base.c \
       --replace-fail "dtc -I" "${dtc}/bin/dtc -I"
+
+    # libfwts uses gzopen/gzclose/gzgets but does not link zlib.
+    substituteInPlace src/lib/src/Makefile.am \
+      --replace-fail "-lm -lpthread -lbsd" "-lm -lpthread -lbsd -lz"
   '';
 
   enableParallelBuilding = true;
