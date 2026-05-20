From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fwts: link against zlib
Date: Wed, 20 May 2026 15:14:37 +0000
Message-ID: <522269.patch.e78b4e7f91ae@nixpkgs.nixlore.dev>
In-Reply-To: <522269@nixpkgs.nixlore.dev>
References: <522269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522269/commits/e78b4e7f91aef76f92f9d431a1af770523983e3f
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
