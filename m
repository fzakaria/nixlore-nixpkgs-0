From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcb: drop
Date: Sun, 26 Jul 2026 11:35:42 +0000
Message-ID: <545922.patch.3ecec6dac71c@nixpkgs.nixlore.dev>
In-Reply-To: <545922@nixpkgs.nixlore.dev>
References: <545922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545922/commits/3ecec6dac71c07f29d137e307f8881080cb53250
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcb/package.nix | 71 ---------------------------------
 pkgs/top-level/aliases.nix      |  1 +
 2 files changed, 1 insertion(+), 71 deletions(-)
 delete mode 100644 pkgs/by-name/pc/pcb/package.nix

diff --git a/pkgs/by-name/pc/pcb/package.nix b/pkgs/by-name/pc/pcb/package.nix
deleted file mode 100644
index 40079b8c7ba6..000000000000
--- a/pkgs/by-name/pc/pcb/package.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  gtk2,
-  bison,
-  intltool,
-  flex,
-  netpbm,
-  imagemagick,
-  dbus,
-  freetype,
-  fontconfig,
-  libGLU,
-  libGL,
-  shared-mime-info,
-  tcl,
-  tk,
-  gnome2,
-  gd,
-  libxrender,
-  libxmu,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "pcb";
-  version = "4.3.0";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/pcb/pcb-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-roUvRq+Eq6f1HYE/uRb8f82+6kP3E08VBQcCThdD+14=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    bison
-    intltool
-    flex
-    netpbm
-    imagemagick
-  ];
-
-  buildInputs = [
-    gtk2
-    dbus
-    libxrender
-    freetype
-    fontconfig
-    libGLU
-    libGL
-    tcl
-    shared-mime-info
-    tk
-    gnome2.gtkglext
-    gd
-    libxmu
-  ];
-
-  configureFlags = [
-    "--disable-update-desktop-database"
-  ];
-
-  meta = {
-    description = "Printed Circuit Board editor";
-    homepage = "https://sourceforge.net/projects/pcb/";
-    maintainers = with lib.maintainers; [ mog ];
-    platforms = lib.platforms.linux;
-    license = lib.licenses.gpl2;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 97f23ba8426a..0902c571098e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1801,6 +1801,7 @@ mapAliases {
   patchelfStable = throw "'patchelfStable' has been renamed to/replaced by 'patchelf'"; # Converted to throw 2025-10-27
   path-of-building = lib.warnOnInstantiate "'path-of-building' has been replaced by 'rusty-path-of-building'" rusty-path-of-building; # Added 2025-10-30
   paup = throw "'paup' has been renamed to/replaced by 'paup-cli'"; # Converted to throw 2025-10-27
+  pcb = throw "'pcb' has been removed as it is unmaintained upstream."; # Added 2026-07-26
   pcmanx-gtk2 = throw "'pcmanx-gtk2' has been removed has gtk2 has reach end of life"; # Added 2026-03-19
   pcmciaUtils = warnAlias "'pcmciaUtils' has been renamed to 'pcmciautils'" pcmciautils; # Added 2026-02-12
   pcp = throw "'pcp' has been removed because the upstream repo was archived and it hasn't been updated since 2021"; # Added 2025-09-23
