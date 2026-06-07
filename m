From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] glom: drop
Date: Sun, 07 Jun 2026 22:46:36 +0000
Message-ID: <529295.patch.c3f3d49ff555@nixpkgs.nixlore.dev>
In-Reply-To: <529295@nixpkgs.nixlore.dev>
References: <529295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529295/commits/c3f3d49ff555948543117eee3449632665bb1a6c
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

glom has been archived upstream, and hasn't otherwise received code
changes since 2020. It transitively depends on the insecure libsoup 2.4
via libepc, so we drop it as part of that removal effort.
---
 pkgs/by-name/gl/glom/package.nix | 161 -------------------------------
 pkgs/top-level/aliases.nix       |   1 +
 2 files changed, 1 insertion(+), 161 deletions(-)
 delete mode 100644 pkgs/by-name/gl/glom/package.nix

diff --git a/pkgs/by-name/gl/glom/package.nix b/pkgs/by-name/gl/glom/package.nix
deleted file mode 100644
index 7b734670b04d..000000000000
--- a/pkgs/by-name/gl/glom/package.nix
+++ /dev/null
@@ -1,161 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  autoconf,
-  automake,
-  libtool,
-  mm-common,
-  intltool,
-  itstool,
-  doxygen,
-  graphviz,
-  makeFontsConf,
-  freefont_ttf,
-  boost,
-  libxmlxx3,
-  libxslt,
-  libgdamm,
-  libarchive,
-  libepc,
-  python311,
-  python3,
-  ncurses,
-  glibmm,
-  gtk3,
-  openssl,
-  gtkmm3,
-  goocanvasmm2,
-  evince,
-  isocodes,
-  gtksourceview,
-  gtksourceviewmm,
-  postgresql,
-  gobject-introspection,
-  yelp-tools,
-  wrapGAppsHook3,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "glom";
-  version = "1.32.0";
-
-  outputs = [
-    "out"
-    "lib"
-    "dev"
-    "doc"
-    "devdoc"
-  ];
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/glom/${lib.versions.majorMinor finalAttrs.version}/glom-${finalAttrs.version}.tar.xz";
-    hash = "sha256-U78gfryoLFY7nme86XdFmhfn/ZTjXCfBlphnNtokjfE=";
-  };
-
-  gda = libgdamm.override {
-    mysqlSupport = true;
-    postgresSupport = true;
-  };
-
-  python = python311.withPackages (
-    pkgs: with pkgs; [
-      pygobject3
-      distutils
-    ]
-  );
-
-  python_boost = python311.withPackages (pkgs: with pkgs; [ pygobject3 ]);
-
-  sphinx-build = python311.pkgs.sphinx.overrideAttrs (super: {
-    postFixup = super.postFixup or "" + ''
-      # Do not propagate Python
-      rm $out/nix-support/propagated-build-inputs
-    '';
-  });
-
-  boost_python = boost.override {
-    enablePython = true;
-    python = finalAttrs.python_boost;
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    autoconf
-    automake
-    libtool
-    mm-common
-    intltool
-    (yelp-tools.override {
-      python3 = python311;
-    })
-    itstool
-    doxygen
-    graphviz
-    finalAttrs.sphinx-build
-    wrapGAppsHook3
-    gobject-introspection # for setup hook
-  ];
-
-  buildInputs = [
-    finalAttrs.boost_python
-    glibmm
-    gtk3
-    openssl
-    libxmlxx3
-    libxslt
-    python311.pkgs.pygobject3
-    finalAttrs.gda
-    libarchive
-    libepc
-    finalAttrs.python
-    ncurses # for python
-    gtkmm3
-    goocanvasmm2
-    evince
-    isocodes
-    gtksourceview
-    gtksourceviewmm
-    postgresql # for postgresql utils
-  ];
-
-  enableParallelBuilding = true;
-
-  preConfigure = "NOCONFIGURE=1 ./autogen.sh";
-
-  configureFlags = [
-    "--with-boost-python=boost_python${lib.versions.major python311.version}${lib.versions.minor python311.version}"
-    "--with-postgres-utils=${lib.getBin postgresql}/bin"
-  ];
-
-  makeFlags = [
-    "libdocdir=${placeholder "doc"}/share/doc/$(book_name)"
-    "devhelpdir=${placeholder "devdoc"}/share/devhelp/books/$(book_name)"
-  ];
-
-  # Fontconfig error: Cannot load default config file
-  env.FONTCONFIG_FILE = makeFontsConf {
-    fontDirectories = [ freefont_ttf ];
-  };
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --prefix PYTHONPATH : "${placeholder "out"}/${python311.sitePackages}"
-      --set PYTHONHOME "${finalAttrs.python}"
-    )
-  '';
-
-  meta = {
-    description = "Easy-to-use database designer and user interface";
-    license = with lib.licenses; [
-      lgpl2
-      gpl2
-    ];
-    homepage = "https://gitlab.gnome.org/Archive/glom";
-    maintainers = with lib.maintainers; [
-      bot-wxt1221
-    ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ef29cfa94f57..304673153894 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -881,6 +881,7 @@ mapAliases {
   glfw-wayland = throw "'glfw-wayland' has been renamed to/replaced by 'glfw'"; # Converted to throw 2025-10-27
   glfw-wayland-minecraft = throw "'glfw-wayland-minecraft' has been renamed to/replaced by 'glfw3-minecraft'"; # Converted to throw 2025-10-27
   globalprotect-openconnect = throw "'globalprotect-openconnect' was removed because it was unmaintained in Nixpkgs and needed upgrading to the Tauri rewrite, as the old version depends on the removed Qt 5 WebEngine"; # Added 2026-04-26
+  glom = throw "'glom' has been removed as it was archived upstream and depended on libsoup 2.4"; # Added 2026-06-07
   glxinfo = throw "'glxinfo' has been renamed to/replaced by 'mesa-demos'"; # Converted to throw 2025-10-27
   gmnisrv = throw "'gmnisrv' has been removed due to lack of maintenance upstream"; # Added 2025-06-07
   gmu = throw "'gmu' has been removed as it was broken and unmaintained in Nixpkgs"; # Added 2026-04-04
