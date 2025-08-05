From: "lukts30" <llukas21307@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] virt-v2v: 2.6.0 -> 2.8.1
Date: Tue, 05 Aug 2025 17:26:51 +0000
Message-ID: <431230.patch.07c35dccded5@nixpkgs.nixlore.dev>
In-Reply-To: <431230@nixpkgs.nixlore.dev>
References: <431230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431230/commits/07c35dccded5c896c20107d18c9822f9d1df0db6
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/virt-v2v/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/vi/virt-v2v/package.nix b/pkgs/by-name/vi/virt-v2v/package.nix
index d32f1f818e70..e482a250897f 100644
--- a/pkgs/by-name/vi/virt-v2v/package.nix
+++ b/pkgs/by-name/vi/virt-v2v/package.nix
@@ -16,7 +16,7 @@
   libosinfo,
   pcre2,
   libxml2,
-  jansson,
+  json_c,
   glib,
   libguestfs-with-appliance,
   cdrkit,
@@ -28,17 +28,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "virt-v2v";
-  version = "2.6.0";
+  version = "2.8.1";
 
   src = fetchurl {
     url = "https://download.libguestfs.org/virt-v2v/${lib.versions.majorMinor finalAttrs.version}-stable/virt-v2v-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-W7t/n1QO9UebyH85abtnSY5i7kH/6h8JIAlFQoD1vkU=";
+    sha256 = "sha256-RJPwtI6GHN+W+Pw8jdEAgQMbR42aGqTYW2rPtAYBPYM=";
   };
 
   postPatch = ''
-    substituteInPlace common/mlv2v/uefi.ml \
-        --replace-fail '/usr/share/OVMF/OVMF_CODE.fd' "${OVMF.firmware}" \
-        --replace-fail '/usr/share/OVMF/OVMF_VARS.fd' "${OVMF.variables}"
+    # TODO: allow guest != host CPU ISA
+    substituteInPlace output/output_qemu.ml \
+        --replace-fail '/usr/share/OVMF' ""${OVMF.fd}/FV/" \
+        --replace-fail '/usr/share/AAVMF' ""${OVMF.fd}/FV/"
 
     patchShebangs .
   '';
@@ -61,10 +62,10 @@ stdenv.mkDerivation (finalAttrs: {
   ]);
 
   buildInputs = [
+    json_c
     libosinfo
     pcre2
     libxml2
-    jansson
     glib
   ]
   ++ (with ocamlPackages; [
