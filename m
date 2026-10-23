From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] exrtools: drop
Date: Fri, 23 Oct 2026 15:32:35 +0000
Message-ID: <577920.patch.38e9dcc7069f@nixpkgs.nixlore.dev>
In-Reply-To: <577920@nixpkgs.nixlore.dev>
References: <577920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577920/commits/38e9dcc7069f0d98a332da32922118ed0d9d3660
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Unmaintained upstream sinde 2004
- doesn't work with `libpng` 1.6
---
 pkgs/by-name/ex/exrtools/package.nix | 34 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 34 deletions(-)
 delete mode 100644 pkgs/by-name/ex/exrtools/package.nix

diff --git a/pkgs/by-name/ex/exrtools/package.nix b/pkgs/by-name/ex/exrtools/package.nix
deleted file mode 100644
index cce44692269a..000000000000
--- a/pkgs/by-name/ex/exrtools/package.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  openexr,
-  libpng12,
-  libjpeg,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "exrtools";
-  version = "0.4";
-
-  src = fetchurl {
-    url = "http://scanline.ca/exrtools/exrtools-${finalAttrs.version}.tar.gz";
-    sha256 = "0jpkskqs1yjiighab4s91jy0c0qxcscwadfn94xy2mm2bx2qwp4z";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    openexr
-    libpng12
-    libjpeg
-  ];
-
-  meta = {
-    description = "Collection of utilities for manipulating OpenEXR images";
-    homepage = "http://scanline.ca/exrtools";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.juliendehos ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 80f895506970..314853c9a6a8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -852,6 +852,7 @@ mapAliases {
   eww-wayland = throw "'eww-wayland' has been renamed to/replaced by 'eww'"; # Converted to throw 2025-10-27
   ex_doc = warnAlias "'ex_doc' is deprecated in favor of using the beamPackages sets. Use 'beamPackages.ex_doc' instead." beamPackages.ex_doc; # added 2026-06-15
   expidus = throw "'expidus' has been removed from nixpkgs due to it not being maintained"; # Added 2026-07-28
+  exrtools = throw "'exrtools' has been removed as it was unmaintained upstream since 2004 and depended on the removed libpng12 package"; # Added 2026-10-23
   ext4fuse = throw "'ext4fuse' has been removed as it is unmaintained, and depends on the unmaintained fuse2 library"; # added 2026-08-12
   f3d_egl = warnAlias "'f3d' now build with egl support by default, so `f3d_egl` is deprecated, consider using 'f3d' instead." f3d; # Added 2025-07-18
   Fabric = fabric; # Added 2026-06-29
