From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gtkimageview: drop
Date: Mon, 10 Aug 2026 19:17:16 +0000
Message-ID: <551235.patch.6b1712d2b02c@nixpkgs.nixlore.dev>
In-Reply-To: <551235@nixpkgs.nixlore.dev>
References: <551235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551235/commits/6b1712d2b02ce6df2558115c722140d9703dcdc1
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of https://github.com/NixOS/nixpkgs/issues/410814
---
 pkgs/by-name/gt/gtkimageview/package.nix | 46 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 2 files changed, 1 insertion(+), 46 deletions(-)
 delete mode 100644 pkgs/by-name/gt/gtkimageview/package.nix

diff --git a/pkgs/by-name/gt/gtkimageview/package.nix b/pkgs/by-name/gt/gtkimageview/package.nix
deleted file mode 100644
index 192f4422ab84..000000000000
--- a/pkgs/by-name/gt/gtkimageview/package.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  fetchurl,
-  lib,
-  stdenv,
-  pkg-config,
-  gtk2,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gtkimageview";
-  version = "1.6.4";
-
-  src = fetchurl {
-    url = "https://sources.archlinux.org/other/packages/gtkimageview/gtkimageview-${finalAttrs.version}.tar.gz";
-    sha256 = "1wj63af9j9p5i067lpwi9lxvwalamakrmklvl983kvi7s4w1ss2c";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ gtk2 ];
-
-  preConfigure = ''
-    sed '/DEPRECATED_FLAGS/d' -i configure
-    sed 's/-Wall -Werror//' -i configure
-  '';
-
-  doCheck = true;
-
-  meta = {
-    homepage = "https://gitlab.gnome.org/Archive/gtkimageview";
-
-    description = "Image viewer widget for GTK";
-
-    longDescription = ''
-      GtkImageView is a simple image viewer widget for GTK.  Similar to
-      the image viewer panes in gThumb or Eye of Gnome.  It makes writing
-      image viewing and editing applications easy.  Among its features
-      are: mouse and keyboard zooming; scrolling and dragging; adjustable
-      interpolation; GIF animation support.
-    '';
-
-    license = lib.licenses.lgpl2Plus;
-
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 491d407c1245..a07da82ef7f2 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1062,6 +1062,7 @@ mapAliases {
   gtkcord4 = throw "'gtkcord4' has been renamed to/replaced by 'dissent'"; # Converted to throw 2025-10-27
   gtkextra = throw "'gtkextra' has been removed due to lack of maintenance upstream."; # Added 2025-06-10
   gtkgnutella = gtk-gnutella; # Added 2026-05-21
+  gtkimageview = throw "'gtkimageview' has been removed, as it depended on GTK 2."; # Added 2026-08-10
   gtklp = throw "'gtklp' has been removed, as it depended on GTK 2. Consider using 'system-config-printer' instead."; # Added 2026-05-22
   gtkradiant = throw "'gtkradiant' has been removed, as it relies on gtk2"; # Added 2026-06-18
   gtkspell2 = throw "'gtkspell2' has been removed as it depended on the deprecated GTK2 engine. Consider using 'gtkspell3' instead"; # Added 2026-07-23
