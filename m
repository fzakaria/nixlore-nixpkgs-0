From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xloadimage: drop
Date: Tue, 05 May 2026 19:42:53 +0000
Message-ID: <517001.patch.0e9c2b477fd6@nixpkgs.nixlore.dev>
In-Reply-To: <517001@nixpkgs.nixlore.dev>
References: <517001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517001/commits/0e9c2b477fd6e3ebe359444c79503ece6e982773
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xloadimage is broken [1], upstream doesn't exist anymore, and the
current packaging is based on more than 30 patches.

[1] https://hydra.nixos.org/build/326930917
---
 pkgs/by-name/xl/xloadimage/package.nix | 109 -------------------------
 pkgs/top-level/aliases.nix             |   1 +
 2 files changed, 1 insertion(+), 109 deletions(-)
 delete mode 100644 pkgs/by-name/xl/xloadimage/package.nix

diff --git a/pkgs/by-name/xl/xloadimage/package.nix b/pkgs/by-name/xl/xloadimage/package.nix
deleted file mode 100644
index 945275de5126..000000000000
--- a/pkgs/by-name/xl/xloadimage/package.nix
+++ /dev/null
@@ -1,109 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchzip,
-  libx11,
-  libxt,
-  autoreconfHook,
-  quilt,
-
-  libjpeg ? null,
-  libpng ? null,
-  libtiff ? null,
-
-  withJpegSupport ? true,
-  withPngSupport ? true,
-  withTiffSupport ? true,
-}:
-
-assert withJpegSupport -> libjpeg != null;
-assert withPngSupport -> libpng != null;
-assert withTiffSupport -> libtiff != null;
-
-let
-  version = "4.1";
-  deb_patch = "25";
-  debian_patches = fetchzip {
-    url = "mirror://debian/pool/main/x/xloadimage/xloadimage_${version}-${deb_patch}.debian.tar.xz";
-    hash = "sha256-5FbkiYjI8ASUyi1DTFiAcJ9y2z1sEKrNNyKoqnca30I=";
-  };
-in
-stdenv.mkDerivation rec {
-  pname = "xloadimage";
-  inherit version;
-
-  src = fetchurl {
-    url = "mirror://debian/pool/main/x/xloadimage/xloadimage_${version}.orig.tar.gz";
-    sha256 = "1i7miyvk5ydhi6yi8593vapavhwxcwciir8wg9d2dcyg9pccf2s0";
-  };
-
-  postPatch = ''
-    QUILT_PATCHES=${debian_patches}/patches quilt push -a
-  '';
-
-  nativeBuildInputs = [
-    autoreconfHook
-    quilt
-  ];
-
-  buildInputs = [
-    libx11
-    libxt
-  ]
-  ++ lib.optionals withJpegSupport [
-    libjpeg
-  ]
-  ++ lib.optionals withPngSupport [
-    libpng
-  ]
-  ++ lib.optionals withTiffSupport [
-    libtiff
-  ];
-
-  # NOTE: we patch the build-info script so that it never detects the utilities
-  # it's trying to find; one of the Debian patches adds support for
-  # $SOURCE_DATE_EPOCH, but we want to make sure we don't even call these.
-  preConfigure = ''
-    substituteInPlace build-info \
-      --replace-fail '[ -x /bin/date ]' 'false' \
-      --replace-fail '[ -x /bin/id ]' 'false' \
-      --replace-fail '[ -x /bin/uname ]' 'false' \
-      --replace-fail '[ -x /usr/bin/id ]' 'false'
-
-    chmod +x build-info configure
-  '';
-
-  enableParallelBuilding = true;
-
-  # creating patch would add more complexity
-  env.CFLAGS = "-Wno-implicit-int";
-
-  # NOTE: we're not installing the `uufilter` binary; if needed, the standard
-  # `uudecode` tool should work just fine.
-  installPhase = ''
-    install -Dm755 xloadimage $out/bin/xloadimage
-    ln -sv $out/bin/{xloadimage,xsetbg}
-
-    install -D -m644 xloadimagerc $out/etc/xloadimagerc.example
-    install -D -m644 xloadimage.man $out/share/man/man1/xloadimage.1x
-    ln -sv $out/share/man/man1/{xloadimage,xsetbg}.1x
-  '';
-
-  meta = {
-    description = "Graphics file viewer under X11";
-
-    longDescription = ''
-      Can view png, jpeg, gif, tiff, niff, sunraster, fbm, cmuraster, pbm,
-      faces, rle, xwd, vff, mcidas, vicar, pcx, gem, macpaint, xpm and xbm
-      files. Can view images, put them on the root window, or dump them. Does a
-      variety of processing, including: clipping, dithering, depth reduction,
-      zoom, brightening/darkening and merging.
-    '';
-
-    license = lib.licenses.gpl2Plus;
-
-    maintainers = [ ];
-    platforms = lib.platforms.linux; # arbitrary choice
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d04309901da9..6f3880f4dd01 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2272,6 +2272,7 @@ mapAliases {
   xjump = throw "'xjump' has been removed as it is unmaintained"; # Added 2025-08-22
   xkeyboardconfig = xkeyboard-config; # Added 2026-02-04
   xkeyboardconfig_custom = xkeyboard-config_custom; # Added 2026-01-19
+  xloadimage = throw "'xloadimage' has been removed as it was unmaintained upstream"; # Added 2026-05-05
   xmlada = throw "'xmlada' has been renamed to/replaced by 'gnatPackages.xmlada'"; # Converted to throw 2025-10-27
   xmlroff = throw "'xmlroff' has been removed as it is unmaintained and broken"; # Added 2025-05-18
   xo = throw "Use 'dbtpl' instead of 'xo'"; # Added 2025-09-28
