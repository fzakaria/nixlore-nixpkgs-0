From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nufraw{,-thumbnailer}: drop
Date: Mon, 03 Aug 2026 15:42:27 +0000
Message-ID: <548855.patch.179717b1bcb5@nixpkgs.nixlore.dev>
In-Reply-To: <548855@nixpkgs.nixlore.dev>
References: <548855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548855/commits/179717b1bcb578b20b2f0844b8ef803406f32b5e
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nufraw does not seem to be particularly maintained upstream (last
updated March 2020) and required the deprecated GTK2 engine. it can
*technically* be built without it, but that leaves a small cli tool that
does not seem to be the point of the application, so we just drop it
here. if the `nufraw-batch` cli tool is particularly useful, this can
be re-added back without support for the GTK UI.
---
 pkgs/by-name/nu/nufraw/nufraw.thumbnailer |  4 -
 pkgs/by-name/nu/nufraw/package.nix        | 96 -----------------------
 pkgs/top-level/aliases.nix                |  2 +
 pkgs/top-level/all-packages.nix           |  4 -
 4 files changed, 2 insertions(+), 104 deletions(-)
 delete mode 100644 pkgs/by-name/nu/nufraw/nufraw.thumbnailer
 delete mode 100644 pkgs/by-name/nu/nufraw/package.nix

diff --git a/pkgs/by-name/nu/nufraw/nufraw.thumbnailer b/pkgs/by-name/nu/nufraw/nufraw.thumbnailer
deleted file mode 100644
index 34b2adc43aee..000000000000
--- a/pkgs/by-name/nu/nufraw/nufraw.thumbnailer
+++ /dev/null
@@ -1,4 +0,0 @@
-[Thumbnailer Entry]
-TryExec=@out@/bin/nufraw-batch
-Exec=@out@/bin/nufraw-batch --silent --size %s --out-type=png --noexif --output=%o --embedded-image %i
-MimeType=image/x-canon-cr2;image/x-canon-crw;image/x-minolta-mrw;image/x-nikon-nef;image/x-pentax-pef;image/x-panasonic-rw2;image/x-panasonic-raw2;image/x-samsung-srw;image/x-olympus-orf;image/x-sony-arw
diff --git a/pkgs/by-name/nu/nufraw/package.nix b/pkgs/by-name/nu/nufraw/package.nix
deleted file mode 100644
index 7d13351ba0ee..000000000000
--- a/pkgs/by-name/nu/nufraw/package.nix
+++ /dev/null
@@ -1,96 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-
-  autoreconfHook,
-  bzip2,
-  cfitsio,
-  exiv2,
-  gettext,
-  gtk2,
-  gtkimageview,
-  lcms2,
-  lensfun,
-  libjpeg,
-  libtiff,
-  perl,
-  pkg-config,
-  zlib,
-
-  addThumbnailer ? false,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "nufraw";
-  version = "0.43-3";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/nufraw/nufraw-${finalAttrs.version}.tar.gz";
-    sha256 = "0b63qvw9r8kaqw36bk3a9zwxc41h8fr6498indkw4glrj0awqz9c";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    gettext
-    perl
-    pkg-config
-  ];
-
-  buildInputs = [
-    bzip2
-    cfitsio
-    exiv2
-    gtk2
-    gtkimageview
-    lcms2
-    lensfun
-    libjpeg
-    libtiff
-    zlib
-  ];
-
-  configureFlags = [
-    "--enable-contrast"
-    "--enable-dst-correction"
-  ];
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-narrowing -Wno-error=incompatible-pointer-types -std=gnu17";
-
-  postInstall = lib.optionalString addThumbnailer ''
-    mkdir -p $out/share/thumbnailers
-    substituteAll ${./nufraw.thumbnailer} $out/share/thumbnailers/nufraw.thumbnailer
-  '';
-
-  patches = [
-    # Fixes an upstream issue where headers with templates were included in an extern-C scope
-    # which caused the build to fail
-    (fetchpatch {
-      name = "0001-nufraw-glib-2.70.patch";
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/gimp-nufraw/-/raw/3405bc864752dbd04f2d182a21b4108d6cc3aa95/0001-nufraw-glib-2.70.patch";
-      hash = "sha256-XgzgjikWTcqymHa7bKmruNZaeb2/lpN19HXoRUt5rTk=";
-    })
-  ]
-  ++ lib.optionals (lib.versionAtLeast exiv2.version "0.28") [
-    (fetchpatch {
-      name = "0002-exiv2-error.patch";
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/gimp-nufraw/-/raw/3405bc864752dbd04f2d182a21b4108d6cc3aa95/0002-exiv2-error.patch";
-      hash = "sha256-40/Wwk1sWiaIWp077EYgP8jFO4k1cvf30heRDMYJw3M=";
-    })
-  ];
-
-  meta = {
-    homepage = "https://nufraw.sourceforge.io/";
-    description = "Utility to read and manipulate raw images from digital cameras";
-    longDescription = ''
-      A new version of the popular raw digital images manipulator ufraw.
-      Forks from the version 0.23 of ufraw (that's why the first nufraw version is the 0.24).
-      Nufraw offers the same features (gimp plugin, batch, ecc) and the same quality of
-      ufraw in a brand new improved user interface.
-    '';
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ asbachb ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9c389502b95d..969563e398e1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1772,6 +1772,8 @@ mapAliases {
   noto-fonts-extra = throw "'noto-fonts-extra' has been renamed to/replaced by 'noto-fonts'"; # Converted to throw 2025-10-27
   nrpl = throw "'nrpl' has been removed as it depends on pcre, which is deprecated"; # Added 2026-06-25
   NSPlist = throw "'NSPlist' has been renamed to/replaced by 'nsplist'"; # Converted to throw 2025-10-27
+  nufraw = throw "'nufraw' has been removed as the UI depended on the deprecated GTK2 engine."; # Added 2026-08-03
+  nufraw-thumbnailer = throw "'nufraw-thumbnailer' has been removed as the UI depended on the deprecated GTK2 engine."; # Added 2026-08-03
   nuget-to-nix = throw "nuget-to-nix has been removed as it was deprecated in favor of nuget-to-json. Please use nuget-to-json instead"; # Added 2025-08-28
   numix-gtk-theme = throw "'numix-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   numix-solarized-gtk-theme = throw "'numix-solarized-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fc29768336c4..438cd641cb3d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9159,10 +9159,6 @@ with pkgs;
 
   muchsync = callPackage ../applications/networking/mailreaders/notmuch/muchsync.nix { };
 
-  nufraw-thumbnailer = nufraw.override {
-    addThumbnailer = true;
-  };
-
   obs-studio = qt6Packages.callPackage ../applications/video/obs-studio { };
 
   obs-studio-plugins = recurseIntoAttrs (callPackage ../applications/video/obs-studio/plugins { });
