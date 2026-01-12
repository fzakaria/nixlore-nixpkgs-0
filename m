From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/32] enchant_2: move to pkgs/by-name, rename from enchant2
Date: Mon, 12 Jan 2026 16:31:35 +0000
Message-ID: <479415.patch.af2cd523311a@nixpkgs.nixlore.dev>
In-Reply-To: <479415@nixpkgs.nixlore.dev>
References: <479415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479415/commits/af2cd523311aa46916544d791b8231922b70e313
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../elisp-packages/elpa-common-overrides.nix  |  2 +-
 .../emacs/elisp-packages/melpa-packages.nix   |  2 +-
 .../remote/citrix-workspace/generic.nix       |  4 +-
 pkgs/by-name/en/enchant_2/package.nix         | 94 +++++++++++++++++++
 pkgs/by-name/ge/geary/package.nix             |  4 +-
 pkgs/by-name/gs/gspell/package.nix            |  4 +-
 pkgs/by-name/he/hexchat/package.nix           |  4 +-
 pkgs/development/libraries/enchant/2.x.nix    | 94 -------------------
 .../libraries/webkitgtk/default.nix           |  4 +-
 .../python-modules/pyenchant/default.nix      |  6 +-
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  3 +-
 pkgs/top-level/php-packages.nix               |  4 +-
 pkgs/top-level/python-packages.nix            |  2 +-
 14 files changed, 114 insertions(+), 114 deletions(-)
 create mode 100644 pkgs/by-name/en/enchant_2/package.nix
 delete mode 100644 pkgs/development/libraries/enchant/2.x.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix
index 3074bd44c18e..1fc3f359f07e 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix
@@ -154,7 +154,7 @@ in
 
     nativeBuildInputs = old.nativeBuildInputs or [ ] ++ [ pkgs.pkg-config ];
 
-    buildInputs = old.buildInputs or [ ] ++ [ pkgs.enchant2 ];
+    buildInputs = old.buildInputs or [ ] ++ [ pkgs.enchant_2 ];
 
     postBuild =
       old.postBuild or ""
diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index cd304700ee5f..cd06872a5d1b 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -353,7 +353,7 @@ let
                 pkgs.pkg-config
               ];
 
-              buildInputs = (old.buildInputs or [ ]) ++ [ pkgs.enchant2 ];
+              buildInputs = (old.buildInputs or [ ]) ++ [ pkgs.enchant_2 ];
 
               postBuild = ''
                 NIX_CFLAGS_COMPILE="$($PKG_CONFIG --cflags enchant-2) $NIX_CFLAGS_COMPILE"
diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index 2dc0171aa9c5..6a7afab23b3d 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -10,7 +10,7 @@
   cacert,
   cairo,
   dconf,
-  enchant2,
+  enchant,
   file,
   fontconfig,
   freetype,
@@ -153,7 +153,7 @@ stdenv.mkDerivation rec {
     atk
     cairo
     dconf
-    enchant2
+    enchant
     fontconfig
     freetype
     fuse3'
diff --git a/pkgs/by-name/en/enchant_2/package.nix b/pkgs/by-name/en/enchant_2/package.nix
new file mode 100644
index 000000000000..1ce5f5b2360c
--- /dev/null
+++ b/pkgs/by-name/en/enchant_2/package.nix
@@ -0,0 +1,94 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  aspell,
+  groff,
+  pkg-config,
+  glib,
+  hunspell,
+  hspell,
+  nuspell,
+  libvoikko,
+  unittest-cpp,
+
+  withHspell ? true,
+  withAspell ? true,
+  withHunspell ? true,
+  withNuspell ? true,
+  withVoikko ? true,
+  withAppleSpell ? stdenv.hostPlatform.isDarwin,
+
+}:
+
+assert withAppleSpell -> stdenv.hostPlatform.isDarwin;
+
+stdenv.mkDerivation rec {
+  pname = "enchant";
+  version = "2.6.9";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchurl {
+    url = "https://github.com/rrthomas/enchant/releases/download/v${version}/enchant-${version}.tar.gz";
+    hash = "sha256-2aWhDcmzikOzoPoix27W67fgnrU1r/YpVK/NvUDv/2s=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    groff
+    pkg-config
+  ];
+
+  buildInputs = [
+    glib
+  ]
+  ++ lib.optionals withHunspell [
+    hunspell
+  ]
+  ++ lib.optionals withNuspell [
+    nuspell
+  ]
+  ++ lib.optionals withVoikko [
+    libvoikko
+  ];
+
+  checkInputs = [
+    unittest-cpp
+  ];
+
+  # libtool puts these to .la files
+  propagatedBuildInputs =
+    lib.optionals withHspell [
+      hspell
+    ]
+    ++ lib.optionals withAspell [
+      aspell
+    ];
+
+  enableParallelBuilding = true;
+
+  doCheck = true;
+
+  configureFlags = [
+    "--enable-relocatable" # needed for tests
+    (lib.withFeature withAspell "aspell")
+    (lib.withFeature withHspell "hspell")
+    (lib.withFeature withHunspell "hunspell")
+    (lib.withFeature withNuspell "nuspell")
+    (lib.withFeature withVoikko "voikko")
+    (lib.withFeature withAppleSpell "applespell")
+  ];
+
+  meta = {
+    description = "Generic spell checking library";
+    homepage = "https://rrthomas.github.io/enchant/";
+    license = lib.licenses.lgpl21Plus; # with extra provision for non-free checkers
+    maintainers = with lib.maintainers; [ jtojnar ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/ge/geary/package.nix b/pkgs/by-name/ge/geary/package.nix
index 9602715f550f..b741ac74f993 100644
--- a/pkgs/by-name/ge/geary/package.nix
+++ b/pkgs/by-name/ge/geary/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   gtk3,
   vala,
-  enchant2,
+  enchant,
   wrapGAppsHook3,
   meson,
   ninja,
@@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     adwaita-icon-theme
-    enchant2
+    enchant
     folks
     gcr
     glib-networking
diff --git a/pkgs/by-name/gs/gspell/package.nix b/pkgs/by-name/gs/gspell/package.nix
index e71f3692fc6c..e7fe95307a58 100644
--- a/pkgs/by-name/gs/gspell/package.nix
+++ b/pkgs/by-name/gs/gspell/package.nix
@@ -13,7 +13,7 @@
   mesonEmulatorHook,
   gtk3,
   icu,
-  enchant2,
+  enchant,
   gnome,
 }:
 
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = [
     # required for pkg-config
-    enchant2
+    enchant
   ];
 
   passthru = {
diff --git a/pkgs/by-name/he/hexchat/package.nix b/pkgs/by-name/he/hexchat/package.nix
index 1834fceda867..2991989c85a4 100644
--- a/pkgs/by-name/he/hexchat/package.nix
+++ b/pkgs/by-name/he/hexchat/package.nix
@@ -1,7 +1,7 @@
 {
   dbus-glib,
   desktop-file-utils,
-  enchant2,
+  enchant_2,
   fetchFromGitHub,
   gtk2,
   isocodes,
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
 
   #hexchat and hexchat-text loads enchant spell checking library at run time and so it needs to have route to the path
   postPatch = ''
-    sed -i "s,libenchant-2.so.2,${enchant2}/lib/libenchant-2.so.2,g" src/fe-gtk/sexy-spell-entry.c
+    sed -i "s,libenchant-2.so.2,${enchant_2}/lib/libenchant-2.so.2,g" src/fe-gtk/sexy-spell-entry.c
     sed -i "/flag.startswith('-I')/i if flag.contains('no-such-path')\ncontinue\nendif" plugins/perl/meson.build
     chmod +x meson_post_install.py
     for f in meson_post_install.py \
diff --git a/pkgs/development/libraries/enchant/2.x.nix b/pkgs/development/libraries/enchant/2.x.nix
deleted file mode 100644
index 1ce5f5b2360c..000000000000
--- a/pkgs/development/libraries/enchant/2.x.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  aspell,
-  groff,
-  pkg-config,
-  glib,
-  hunspell,
-  hspell,
-  nuspell,
-  libvoikko,
-  unittest-cpp,
-
-  withHspell ? true,
-  withAspell ? true,
-  withHunspell ? true,
-  withNuspell ? true,
-  withVoikko ? true,
-  withAppleSpell ? stdenv.hostPlatform.isDarwin,
-
-}:
-
-assert withAppleSpell -> stdenv.hostPlatform.isDarwin;
-
-stdenv.mkDerivation rec {
-  pname = "enchant";
-  version = "2.6.9";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchurl {
-    url = "https://github.com/rrthomas/enchant/releases/download/v${version}/enchant-${version}.tar.gz";
-    hash = "sha256-2aWhDcmzikOzoPoix27W67fgnrU1r/YpVK/NvUDv/2s=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    groff
-    pkg-config
-  ];
-
-  buildInputs = [
-    glib
-  ]
-  ++ lib.optionals withHunspell [
-    hunspell
-  ]
-  ++ lib.optionals withNuspell [
-    nuspell
-  ]
-  ++ lib.optionals withVoikko [
-    libvoikko
-  ];
-
-  checkInputs = [
-    unittest-cpp
-  ];
-
-  # libtool puts these to .la files
-  propagatedBuildInputs =
-    lib.optionals withHspell [
-      hspell
-    ]
-    ++ lib.optionals withAspell [
-      aspell
-    ];
-
-  enableParallelBuilding = true;
-
-  doCheck = true;
-
-  configureFlags = [
-    "--enable-relocatable" # needed for tests
-    (lib.withFeature withAspell "aspell")
-    (lib.withFeature withHspell "hspell")
-    (lib.withFeature withHunspell "hunspell")
-    (lib.withFeature withNuspell "nuspell")
-    (lib.withFeature withVoikko "voikko")
-    (lib.withFeature withAppleSpell "applespell")
-  ];
-
-  meta = {
-    description = "Generic spell checking library";
-    homepage = "https://rrthomas.github.io/enchant/";
-    license = lib.licenses.lgpl21Plus; # with extra provision for non-free checkers
-    maintainers = with lib.maintainers; [ jtojnar ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index e54a8077d761..2b5b24356104 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -21,7 +21,7 @@
   wayland-protocols,
   wayland-scanner,
   libwebp,
-  enchant2,
+  enchant,
   xorg,
   libxkbcommon,
   libavif,
@@ -141,7 +141,7 @@ clangStdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     at-spi2-core
     cairo # required even when using skia
-    enchant2
+    enchant
     flite
     libavif
     libepoxy
diff --git a/pkgs/development/python-modules/pyenchant/default.nix b/pkgs/development/python-modules/pyenchant/default.nix
index 6024528bb534..3ca3b126b8f3 100644
--- a/pkgs/development/python-modules/pyenchant/default.nix
+++ b/pkgs/development/python-modules/pyenchant/default.nix
@@ -4,7 +4,7 @@
   buildPythonPackage,
   isPy27,
   fetchPypi,
-  enchant2,
+  enchant_2,
 }:
 
 buildPythonPackage rec {
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     sha256 = "sha256-glKIJGtd68lDb5GWdlCXTvDVY2RYUCYZ4yLEdvEoOJE=";
   };
 
-  propagatedBuildInputs = [ enchant2 ];
+  propagatedBuildInputs = [ enchant_2 ];
 
   postPatch =
     let
@@ -33,7 +33,7 @@ buildPythonPackage rec {
       # it "accidentally" work by pulling something from /opt.
       substituteInPlace enchant/_enchant.py                  \
         --replace 'os.environ.get("PYENCHANT_LIBRARY_PATH")' \
-                  "'${enchant2}/lib/libenchant-2${libext}'"  \
+                  "'${enchant_2}/lib/libenchant-2${libext}'"  \
         --replace '/opt/local/lib/' ""
     '';
 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4e4ae3a8c880..aaf4c59ed243 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -585,6 +585,7 @@ mapAliases {
   EmptyEpsilon = throw "'EmptyEpsilon' has been renamed to/replaced by 'empty-epsilon'"; # Converted to throw 2025-10-27
   emulationstation = throw "emulationstation was removed due to numerous vulnerabilities in freeimage"; # Added 2025-10-23
   emulationstation-de = throw "emulationstation-de was removed due to numerous vulnerabilities in freeimage"; # Added 2025-10-23
+  enchant2 = warnAlias "'enchant2' has been renamed to 'enchant_2'" enchant_2; # Added 2026-01-14
   enyo-doom = throw "'enyo-doom' has been renamed to/replaced by 'enyo-launcher'"; # Converted to throw 2025-10-27
   epapirus-icon-theme = throw "'epapirus-icon-theme' has been removed because 'papirus-icon-theme' no longer supports building with elementaryOS icon support"; # Added 2025-06-15
   eris-go = throw "'eris-go' has been removed due to a hostile upstream moving tags and breaking src FODs"; # Added 2025-09-01
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 14c67ff594c0..9ade9c35105b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6697,8 +6697,7 @@ with pkgs;
 
   vapoursynth-editor = libsForQt5.callPackage ../by-name/va/vapoursynth/editor.nix { };
 
-  enchant2 = callPackage ../development/libraries/enchant/2.x.nix { };
-  enchant = enchant2;
+  enchant = enchant_2;
 
   factorPackages-0_99 = callPackage ./factor-packages.nix {
     factor-unwrapped = callPackage ../development/compilers/factor-lang/0.99.nix { };
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index bd805eef0f1b..b11347318543 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -11,7 +11,7 @@
   bzip2,
   curl,
   cyrus_sasl,
-  enchant2,
+  enchant,
   freetds,
   gd,
   gettext,
@@ -450,7 +450,7 @@ lib.makeScope pkgs.newScope (
             }
             {
               name = "enchant";
-              buildInputs = [ enchant2 ];
+              buildInputs = [ enchant ];
               configureFlags = [ "--with-enchant" ];
               doCheck = false;
             }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a32ba6995988..d1dcb2d1b4f4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13349,7 +13349,7 @@ self: super: with self; {
 
   pyemvue = callPackage ../development/python-modules/pyemvue { };
 
-  pyenchant = callPackage ../development/python-modules/pyenchant { inherit (pkgs) enchant2; };
+  pyenchant = callPackage ../development/python-modules/pyenchant { inherit (pkgs) enchant_2; };
 
   pyenphase = callPackage ../development/python-modules/pyenphase { };
 
