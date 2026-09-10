From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vips_8_17: drop
Date: Thu, 10 Sep 2026 16:57:04 +0000
Message-ID: <561952.patch.e13c7b1743a4@nixpkgs.nixlore.dev>
In-Reply-To: <561952@nixpkgs.nixlore.dev>
References: <561952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561952/commits/e13c7b1743a45611345c97b53aefd7baa0387729
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vips_8_17/package.nix | 177 --------------------------
 pkgs/top-level/aliases.nix            |   1 +
 2 files changed, 1 insertion(+), 177 deletions(-)
 delete mode 100644 pkgs/by-name/vi/vips_8_17/package.nix

diff --git a/pkgs/by-name/vi/vips_8_17/package.nix b/pkgs/by-name/vi/vips_8_17/package.nix
deleted file mode 100644
index 85b20e7222be..000000000000
--- a/pkgs/by-name/vi/vips_8_17/package.nix
+++ /dev/null
@@ -1,177 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-
-  # Native build inputs
-  docbook-xsl-nons,
-  gi-docgen,
-  gobject-introspection,
-  meson,
-  ninja,
-  pkg-config,
-  buildPackages,
-
-  # Build inputs
-  expat,
-  glib,
-  libxml2,
-  python3,
-
-  # Optional dependencies
-  cfitsio,
-  cgif,
-  fftw,
-  imagemagick,
-  lcms2,
-  libarchive,
-  libexif,
-  libheif,
-  libhwy,
-  libimagequant,
-  libjpeg,
-  libjxl,
-  librsvg,
-  libpng,
-  libtiff,
-  libwebp,
-  matio,
-  openexr,
-  openjpeg,
-  openslide,
-  pango,
-  poppler,
-  withIntrospection ?
-    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
-    && stdenv.hostPlatform.emulatorAvailable buildPackages,
-
-  # passthru
-  testers,
-  nix-update-script,
-
-  # meta
-  immich,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "vips";
-  version = "8.17.3";
-
-  outputs = [
-    "bin"
-    "out"
-    "man"
-    "dev"
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isFreeBSD) [ "devdoc" ];
-
-  src = fetchFromGitHub {
-    owner = "libvips";
-    repo = "libvips";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-yxjfkb2R3JPHbz0vCG4hkW9Davoc9MUPHL9Cqc+Ik0Y=";
-    # Remove unicode file names which leads to different checksums on HFS+
-    # vs. other filesystems because of unicode normalisation.
-    postFetch = ''
-      rm -r $out/test/test-suite/images/
-    '';
-  };
-
-  postPatch = ''
-    patchShebangs .
-  '';
-
-  nativeBuildInputs = [
-    docbook-xsl-nons
-    gobject-introspection
-    meson
-    ninja
-    pkg-config
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isFreeBSD) [
-    gi-docgen
-  ];
-
-  buildInputs = [
-    glib
-    libxml2
-    expat
-    (python3.withPackages (p: [ p.pycairo ]))
-
-    # Optional dependencies
-    cfitsio
-    cgif
-    fftw
-    imagemagick
-    lcms2
-    libarchive
-    libexif
-    libheif
-    libhwy
-    libimagequant
-    libjpeg
-    libjxl
-    librsvg
-    libpng
-    libtiff
-    libwebp
-    matio
-    openexr
-    openjpeg
-    openslide
-    pango
-    poppler
-  ];
-
-  # Required by .pc file
-  propagatedBuildInputs = [
-    glib
-  ];
-
-  mesonFlags = [
-    (lib.mesonEnable "pdfium" false)
-    (lib.mesonEnable "nifti" false)
-    (lib.mesonEnable "spng" false) # we want to use libpng
-    (lib.mesonEnable "introspection" withIntrospection)
-  ]
-  ++ lib.optional (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isFreeBSD) (
-    lib.mesonBool "docs" true
-  )
-  ++ lib.optional (imagemagick == null) (lib.mesonEnable "magick" false);
-
-  postFixup = ''
-    moveToOutput "share/doc" "$devdoc"
-  '';
-
-  passthru = {
-    tests = {
-      pkg-config = testers.hasPkgConfigModules {
-        package = finalAttrs.finalPackage;
-      };
-      version = testers.testVersion {
-        package = finalAttrs.finalPackage;
-        command = "vips --version";
-      };
-    };
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--version-regex"
-        "^v([0-9.]+)$"
-      ];
-    };
-  };
-
-  meta = {
-    changelog = "https://github.com/libvips/libvips/blob/${finalAttrs.src.rev}/ChangeLog";
-    homepage = "https://www.libvips.org/";
-    description = "Image processing system for large images";
-    license = lib.licenses.lgpl2Plus;
-    inherit (immich.meta) maintainers;
-    pkgConfigModules = [
-      "vips"
-      "vips-cpp"
-    ];
-    platforms = lib.platforms.unix;
-    mainProgram = "vips";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3c071c369a2b..5ea11f197543 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2621,6 +2621,7 @@ mapAliases {
   vimHugeX = throw "'vimHugeX' has been renamed to/replaced by 'vim-full'"; # Converted to throw 2025-10-27
   vimix-gtk-themes = throw "'vimix-gtk-themes' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   vimpc = throw "'vimpc' has been removed as it is unmaintained and depends on pcre, which is deprecated"; # Added 2026-06-06
+  vips_8_17 = throw "'vips_8_17' was removed because immich no longer needs it"; # added 2026-09-10
   virt-manager-qt = throw "'virt-manager-qt' has been dropped as it depends on KDE Gear 5, and is unmaintained"; # Added 2025-08-20
   virtkey = throw "'virtkey' has been removed, as it was unmaintained, abandoned upstream, and relied on gtk2."; # Added 2025-10-12
   vistafonts = throw "'vistafonts' has been renamed to/replaced by 'vista-fonts'"; # Converted to throw 2025-10-27
