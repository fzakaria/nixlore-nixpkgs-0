From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] nautilus: fix CVE-2026-111802
Date: Sat, 14 Nov 2026 01:43:21 +0000
Message-ID: <587931.patch.a640c216bcdf@nixpkgs.nixlore.dev>
In-Reply-To: <587931@nixpkgs.nixlore.dev>
References: <587931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587931/commits/a640c216bcdf21ecd23327856b517ff42e5e808f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE-2026-111802
https://github.com/NixOS/nixpkgs/issues/575925
https://gitlab.gnome.org/GNOME/nautilus/-/merge_requests/2179
---
 pkgs/by-name/na/nautilus/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/na/nautilus/package.nix b/pkgs/by-name/na/nautilus/package.nix
index 2198d6da4f53..820b8510fed7 100644
--- a/pkgs/by-name/na/nautilus/package.nix
+++ b/pkgs/by-name/na/nautilus/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   meson,
   ninja,
   pkg-config,
@@ -61,6 +62,20 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # Allow changing extension directory using environment variable.
     ./extension_dir.patch
+
+    # Required for the next patch to apply
+    (fetchpatch {
+      name = "remove-unused-headers-in-nautilus-file-operations.patch";
+      url = "https://gitlab.gnome.org/GNOME/nautilus/-/commit/d50d83122c512a5b2bbe31f1ca23e1ef2d777182.patch";
+      includes = [ "src/nautilus-file-operations.c" ];
+      hash = "sha256-JFBAg3TQlt048GxatCYJGtd/AXKQBSOBswFW0aPZm+I=";
+    })
+    # https://gitlab.gnome.org/GNOME/nautilus/-/merge_requests/2179
+    (fetchpatch {
+      name = "CVE-2026-111802.patch";
+      url = "https://gitlab.gnome.org/GNOME/nautilus/-/commit/0aa4ddabb73287612c3effa3b84955e0afca2e14.patch";
+      hash = "sha256-mWRAtldofAzIm/OVocFUC2VnlO3k19xhZeHKN/1pEZ4=";
+    })
   ];
 
   nativeBuildInputs = [
