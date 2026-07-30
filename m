From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grip: drop
Date: Thu, 30 Jul 2026 02:42:07 +0000
Message-ID: <547284.patch.cbc7cf53f282@nixpkgs.nixlore.dev>
In-Reply-To: <547284@nixpkgs.nixlore.dev>
References: <547284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547284/commits/cbc7cf53f282e5413538e190baeb9ae8f5f3f81d
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as per https://sourceforge.net/p/grip/code/ci/master/tree/configure.ac,
grip has a hard dependency on GTK2, which is being removed from Nixpkgs.
it is also unmaintained in Nixpkgs.
---
 pkgs/by-name/gr/grip/package.nix | 43 --------------------------------
 pkgs/top-level/aliases.nix       |  1 +
 2 files changed, 1 insertion(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/gr/grip/package.nix

diff --git a/pkgs/by-name/gr/grip/package.nix b/pkgs/by-name/gr/grip/package.nix
deleted file mode 100644
index cf6e475ab7f6..000000000000
--- a/pkgs/by-name/gr/grip/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  gtk2,
-  pkg-config,
-  curl,
-  cdparanoia,
-  libid3tag,
-  libtool,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "grip";
-  version = "4.2.4";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/grip/grip-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-lXu0mLLfcX8K1EmoFH0vp2cHluyRwhTL0/bW5Ax36mI=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    libtool
-  ];
-  buildInputs = [
-    gtk2
-    curl
-    cdparanoia
-    libid3tag
-  ];
-  enableParallelBuilding = true;
-
-  meta = {
-    description = "GTK-based audio CD player/ripper";
-    homepage = "https://sourceforge.net/projects/grip/";
-    license = lib.licenses.gpl2Plus;
-
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-    mainProgram = "grip";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index fdf28bca49b5..0c8b42ab3702 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1035,6 +1035,7 @@ mapAliases {
   graphite-kde-theme = throw "'graphite-kde-theme' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   greybird = throw "'greybird' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   gringo = throw "'gringo' has been renamed to/replaced by 'clingo'"; # Converted to throw 2025-10-27
+  grip = throw "'grip' has been removed because it depended on the deprecated GTK2 engine."; # Added 2026-07-30
   grub2_full = throw "'grub2_full' has been renamed to/replaced by 'grub2'"; # Converted to throw 2025-10-27
   grub4dos = throw "'grub4dos' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
   gruvbox-gtk-theme = throw "'gruvbox-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
