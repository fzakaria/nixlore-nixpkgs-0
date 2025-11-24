From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] libpng: patch CVE-2025-65018
Date: Mon, 24 Nov 2025 09:45:43 +0000
Message-ID: <464512.patch.95c6d0162b91@nixpkgs.nixlore.dev>
In-Reply-To: <464512@nixpkgs.nixlore.dev>
References: <464512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464512/commits/95c6d0162b914869daeac508565ae7c4cfde4416
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one looks like the most severe from the bunch:
https://www.openwall.com/lists/oss-security/2025/11/22/1

I didn't feel like pulling several full libpng updates
into the almost-dying NixOS 25.05, so picking this as a compromise,
at least for now.  Certainly feel free to pick more.
---
 pkgs/development/libraries/libpng/default.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/libraries/libpng/default.nix b/pkgs/development/libraries/libpng/default.nix
index 42846a114cb5..2c73986661a8 100644
--- a/pkgs/development/libraries/libpng/default.nix
+++ b/pkgs/development/libraries/libpng/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   zlib,
   apngSupport ? true,
   testers,
@@ -26,6 +27,21 @@ stdenv.mkDerivation (finalAttrs: {
     url = "mirror://sourceforge/libpng/libpng-${finalAttrs.version}.tar.xz";
     hash = "sha256-86qLcAOZirkqTpkGwY0ZhT6Zn507ypvRZo9U+oFwfLE=";
   };
+
+  patches = [
+    # see https://github.com/pnggroup/libpng/security/advisories/GHSA-7wv6-48j4-hj3g
+    (fetchpatch {
+      name = "CVE-2025-65018.1.patch";
+      url = "https://github.com/pnggroup/libpng/commit/16b5e3823918840aae65c0a6da57c78a5a496a4d.diff";
+      hash = "sha256-pC7G/6IUCWkt9nE5RHnn8jT24KAo91y3f3+d2Us/gB0=";
+    })
+    (fetchpatch {
+      name = "CVE-2025-65018.2.patch";
+      url = "https://github.com/pnggroup/libpng/commit/218612ddd6b17944e21eda56caf8b4bf7779d1ea.diff";
+      hash = "sha256-jleVnBrsrTmRJqDo87slb7f8yETh3HN9geEwNBRZaGY=";
+    })
+  ];
+
   postPatch =
     whenPatched "gunzip < ${patch_src} | patch -Np1"
     + lib.optionalString stdenv.hostPlatform.isFreeBSD ''
