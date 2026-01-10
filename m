From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] treewide: rename all references to xorg.lndir to lndir
Date: Sat, 10 Jan 2026 21:51:17 +0000
Message-ID: <478832.patch.2211c0102b1a@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/2211c0102b1a2c8b8b63b88548eff7afe6c15267
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 nixos/lib/systemd-lib.nix                     |  2 +-
 .../services/display-managers/default.nix     |  4 +-
 nixos/modules/services/monitoring/grafana.nix | 78 +++++++++----------
 nixos/modules/services/web-apps/akkoma.md     |  2 +-
 nixos/tests/containers-imperative.nix         |  2 +-
 nixos/tests/ec2.nix                           |  2 +-
 nixos/tests/installer.nix                     |  2 +-
 nixos/tests/os-prober.nix                     |  2 +-
 .../applications/backup/timeshift/wrapper.nix |  4 +-
 .../office/libreoffice/wrapper.nix            |  4 +-
 pkgs/applications/radio/gnuradio/wrapper.nix  |  4 +-
 pkgs/applications/radio/soapysdr/default.nix  |  2 +-
 pkgs/build-support/build-nim-sbom.nix         |  4 +-
 .../build-rust-crate/test/rcgen-crates.nix    |  2 +-
 .../budgie-desktop-with-plugins/package.nix   |  4 +-
 .../ca/caprine-bin/build-from-appimage.nix    |  4 +-
 pkgs/by-name/cl/clapper/package.nix           |  4 +-
 pkgs/by-name/fo/forgejo/generic.nix           |  4 +-
 pkgs/by-name/ga/gauge/package.nix             |  4 +-
 pkgs/by-name/gn/gnome-panel/wrapper.nix       |  6 +-
 pkgs/by-name/me/mediagoblin/package.nix       |  4 +-
 .../on/onlyoffice-documentserver/package.nix  |  6 +-
 pkgs/by-name/pa/paperless-ngx/package.nix     |  4 +-
 pkgs/by-name/xq/xquartz/package.nix           |  3 +-
 pkgs/desktops/mate/caja/with-extensions.nix   |  4 +-
 .../desktops/mate/mate-panel/with-applets.nix |  4 +-
 .../pantheon/apps/switchboard/wrapper.nix     |  4 +-
 .../pantheon/desktop/wingpanel/wrapper.nix    |  4 +-
 .../flutter/artifacts/fetch-artifacts.nix     |  4 +-
 .../gobject-introspection/wrapper.nix         |  4 +-
 pkgs/development/misc/msp430/newlib.nix       |  8 +-
 .../python-modules/libretranslate/default.nix |  4 +-
 32 files changed, 96 insertions(+), 97 deletions(-)

diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
index 2d5dbdfcbf36..a913d361d280 100644
--- a/nixos/lib/systemd-lib.nix
+++ b/nixos/lib/systemd-lib.nix
@@ -57,7 +57,7 @@ let
   inherit (lib.strings) toJSON;
 
   cfg = config.systemd;
-  lndir = "${pkgs.buildPackages.xorg.lndir}/bin/lndir";
+  lndir = "${pkgs.buildPackages.lndir}/bin/lndir";
   systemd = cfg.package;
 in
 rec {
diff --git a/nixos/modules/services/display-managers/default.nix b/nixos/modules/services/display-managers/default.nix
index 800a10f17d80..eb59238f57dc 100644
--- a/nixos/modules/services/display-managers/default.nix
+++ b/nixos/modules/services/display-managers/default.nix
@@ -29,10 +29,10 @@ let
           done
 
           if test -d ${pkg}/share/xsessions; then
-            ${pkgs.buildPackages.xorg.lndir}/bin/lndir ${pkg}/share/xsessions $out/share/xsessions
+            ${pkgs.buildPackages.lndir}/bin/lndir ${pkg}/share/xsessions $out/share/xsessions
           fi
           if test -d ${pkg}/share/wayland-sessions; then
-            ${pkgs.buildPackages.xorg.lndir}/bin/lndir ${pkg}/share/wayland-sessions $out/share/wayland-sessions
+            ${pkgs.buildPackages.lndir}/bin/lndir ${pkg}/share/wayland-sessions $out/share/wayland-sessions
           fi
         '') cfg.sessionPackages}
       '';
diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
index 8c58b0ba70d0..5115a76babe1 100644
--- a/nixos/modules/services/monitoring/grafana.nix
+++ b/nixos/modules/services/monitoring/grafana.nix
@@ -84,46 +84,44 @@ let
         ln -sf ${src} $out/${dir}/${filename}.yaml
       fi
     '';
-  provisionConfDir =
-    pkgs.runCommand "grafana-provisioning" { nativeBuildInputs = [ pkgs.xorg.lndir ]; }
-      ''
-        mkdir -p $out/{alerting,datasources,dashboards,plugins}
-        ${ln {
-          src = datasourceFileOrDir;
-          dir = "datasources";
-          filename = "datasource";
-        }}
-        ${ln {
-          src = dashboardFileOrDir;
-          dir = "dashboards";
-          filename = "dashboard";
-        }}
-        ${ln {
-          src = rulesFileOrDir;
-          dir = "alerting";
-          filename = "rules";
-        }}
-        ${ln {
-          src = contactPointsFileOrDir;
-          dir = "alerting";
-          filename = "contactPoints";
-        }}
-        ${ln {
-          src = policiesFileOrDir;
-          dir = "alerting";
-          filename = "policies";
-        }}
-        ${ln {
-          src = templatesFileOrDir;
-          dir = "alerting";
-          filename = "templates";
-        }}
-        ${ln {
-          src = muteTimingsFileOrDir;
-          dir = "alerting";
-          filename = "muteTimings";
-        }}
-      '';
+  provisionConfDir = pkgs.runCommand "grafana-provisioning" { nativeBuildInputs = [ pkgs.lndir ]; } ''
+    mkdir -p $out/{alerting,datasources,dashboards,plugins}
+    ${ln {
+      src = datasourceFileOrDir;
+      dir = "datasources";
+      filename = "datasource";
+    }}
+    ${ln {
+      src = dashboardFileOrDir;
+      dir = "dashboards";
+      filename = "dashboard";
+    }}
+    ${ln {
+      src = rulesFileOrDir;
+      dir = "alerting";
+      filename = "rules";
+    }}
+    ${ln {
+      src = contactPointsFileOrDir;
+      dir = "alerting";
+      filename = "contactPoints";
+    }}
+    ${ln {
+      src = policiesFileOrDir;
+      dir = "alerting";
+      filename = "policies";
+    }}
+    ${ln {
+      src = templatesFileOrDir;
+      dir = "alerting";
+      filename = "templates";
+    }}
+    ${ln {
+      src = muteTimingsFileOrDir;
+      dir = "alerting";
+      filename = "muteTimings";
+    }}
+  '';
 
   # Get a submodule without any embedded metadata:
   _filter = x: removeAttrs x [ "_module" ];
diff --git a/nixos/modules/services/web-apps/akkoma.md b/nixos/modules/services/web-apps/akkoma.md
index e05ab034de2d..7f07f2c73df8 100644
--- a/nixos/modules/services/web-apps/akkoma.md
+++ b/nixos/modules/services/web-apps/akkoma.md
@@ -187,7 +187,7 @@ derivation.
         };
         nativeBuildInputs = with pkgs; [
           jq
-          xorg.lndir
+          lndir
         ];
         passAsFile = [ "config" ];
       }
diff --git a/nixos/tests/containers-imperative.nix b/nixos/tests/containers-imperative.nix
index eb36ce9df60d..752630e898b3 100644
--- a/nixos/tests/containers-imperative.nix
+++ b/nixos/tests/containers-imperative.nix
@@ -53,7 +53,7 @@
           docbook5
           libxml2
           docbook_xsl_ns
-          xorg.lndir
+          lndir
           documentation-highlighter
           perlPackages.ConfigIniFiles
         ];
diff --git a/nixos/tests/ec2.nix b/nixos/tests/ec2.nix
index 508b943910da..7a336445d793 100644
--- a/nixos/tests/ec2.nix
+++ b/nixos/tests/ec2.nix
@@ -44,7 +44,7 @@ let
             stdenvNoCC
             texinfo
             unionfs-fuse
-            xorg.lndir
+            lndir
 
             # These are used in the configure-from-userdata tests
             # for EC2. Httpd and valgrind are requested by the
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index cef75b350be5..892c066c568b 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -740,7 +740,7 @@ let
                   switch-to-configuration-ng
                   texinfo
                   unionfs-fuse
-                  xorg.lndir
+                  lndir
                   shellcheck-minimal
 
                   # Only the out output is included here, which is what is
diff --git a/nixos/tests/os-prober.nix b/nixos/tests/os-prober.nix
index fa26be60aa49..1c26d7423a86 100644
--- a/nixos/tests/os-prober.nix
+++ b/nixos/tests/os-prober.nix
@@ -118,7 +118,7 @@ import ./make-test-python.nix (
             switch-to-configuration-ng
             texinfo
             unionfs-fuse
-            xorg.lndir
+            lndir
             shellcheck-minimal
 
             # Only the out output is included here, which is what is
diff --git a/pkgs/applications/backup/timeshift/wrapper.nix b/pkgs/applications/backup/timeshift/wrapper.nix
index 11e27546334b..781741e5984e 100644
--- a/pkgs/applications/backup/timeshift/wrapper.nix
+++ b/pkgs/applications/backup/timeshift/wrapper.nix
@@ -4,7 +4,7 @@
   wrapGAppsHook3,
   gdk-pixbuf,
   librsvg,
-  xorg,
+  lndir,
   shared-mime-info,
 }:
 
@@ -16,7 +16,7 @@ stdenvNoCC.mkDerivation {
 
   nativeBuildInputs = [
     wrapGAppsHook3
-    xorg.lndir
+    lndir
   ];
 
   installPhase = ''
diff --git a/pkgs/applications/office/libreoffice/wrapper.nix b/pkgs/applications/office/libreoffice/wrapper.nix
index 59fbc699961d..58f657c92ec2 100644
--- a/pkgs/applications/office/libreoffice/wrapper.nix
+++ b/pkgs/applications/office/libreoffice/wrapper.nix
@@ -4,7 +4,7 @@
   # The unwrapped libreoffice derivation
   unwrapped,
   makeWrapper,
-  xorg, # for lndir
+  lndir,
   runCommand,
   # For Emulating wrapGAppsHook3
   gsettings-desktop-schemas,
@@ -125,7 +125,7 @@ runCommand "${unwrapped.name}-wrapped"
     paths = [ unwrapped ];
     nativeBuildInputs = [
       makeWrapper
-      xorg.lndir
+      lndir
     ];
     passthru = {
       inherit unwrapped;
diff --git a/pkgs/applications/radio/gnuradio/wrapper.nix b/pkgs/applications/radio/gnuradio/wrapper.nix
index f7b96b1c1b95..f42118d04beb 100644
--- a/pkgs/applications/radio/gnuradio/wrapper.nix
+++ b/pkgs/applications/radio/gnuradio/wrapper.nix
@@ -9,7 +9,7 @@
   # For the wrapper
   makeWrapper,
   # For lndir
-  xorg,
+  lndir,
   # To define a the gnuradio.pkgs scope
   newScope,
   # For Emulating wrapGAppsHook3
@@ -222,7 +222,7 @@ let
           ;
         nativeBuildInputs = [
           makeWrapper
-          xorg.lndir
+          lndir
         ];
         buildCommand = ''
           mkdir $out
diff --git a/pkgs/applications/radio/soapysdr/default.nix b/pkgs/applications/radio/soapysdr/default.nix
index c123a7b6f692..cabb13b6f0f2 100644
--- a/pkgs/applications/radio/soapysdr/default.nix
+++ b/pkgs/applications/radio/soapysdr/default.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Join all plugins via symlinking
     lib.pipe extraPackages [
       (map (pkg: ''
-        ${buildPackages.xorg.lndir}/bin/lndir -silent ${pkg} $out
+        ${buildPackages.lndir}/bin/lndir -silent ${pkg} $out
       ''))
       lib.concatStrings
     ]
diff --git a/pkgs/build-support/build-nim-sbom.nix b/pkgs/build-support/build-nim-sbom.nix
index 1a13196f24a0..b0595028e111 100644
--- a/pkgs/build-support/build-nim-sbom.nix
+++ b/pkgs/build-support/build-nim-sbom.nix
@@ -4,7 +4,7 @@
   fetchgit,
   fetchzip,
   runCommand,
-  xorg,
+  lndir,
   nim,
   nimOverrides,
 }:
@@ -70,7 +70,7 @@ let
           "out"
           "src"
         ];
-        nativeBuildInputs = [ xorg.lndir ];
+        nativeBuildInputs = [ lndir ];
       }
       ''
         cat << EOF >> $out
diff --git a/pkgs/build-support/rust/build-rust-crate/test/rcgen-crates.nix b/pkgs/build-support/rust/build-rust-crate/test/rcgen-crates.nix
index bca7163fdeea..857862b54100 100644
--- a/pkgs/build-support/rust/build-rust-crate/test/rcgen-crates.nix
+++ b/pkgs/build-support/rust/build-rust-crate/test/rcgen-crates.nix
@@ -4439,7 +4439,7 @@ rec {
               # recreate a file hierarchy as when running tests with cargo
 
               # the source for test data
-              ${pkgs.xorg.lndir}/bin/lndir ${crate.src}
+              ${pkgs.lndir}/bin/lndir ${crate.src}
 
               # build outputs
               testRoot=target/debug
diff --git a/pkgs/by-name/bu/budgie-desktop-with-plugins/package.nix b/pkgs/by-name/bu/budgie-desktop-with-plugins/package.nix
index 05e1e2eebf26..48ccec922720 100644
--- a/pkgs/by-name/bu/budgie-desktop-with-plugins/package.nix
+++ b/pkgs/by-name/bu/budgie-desktop-with-plugins/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   glib,
   gobject-introspection,
-  xorg,
+  lndir,
   wrapGAppsHook3,
   budgie-desktop,
   plugins ? [ ],
@@ -37,7 +37,7 @@ stdenv.mkDerivation {
   installPhase = ''
     mkdir -p $out
     for i in $(cat $pathsPath); do
-      ${xorg.lndir}/bin/lndir -silent $i $out
+      ${lndir}/bin/lndir -silent $i $out
     done
   '';
 
diff --git a/pkgs/by-name/ca/caprine-bin/build-from-appimage.nix b/pkgs/by-name/ca/caprine-bin/build-from-appimage.nix
index 51307ae91d12..bb04e0b7cc69 100644
--- a/pkgs/by-name/ca/caprine-bin/build-from-appimage.nix
+++ b/pkgs/by-name/ca/caprine-bin/build-from-appimage.nix
@@ -1,7 +1,7 @@
 {
   fetchurl,
   appimageTools,
-  xorg,
+  lndir,
   pname,
   version,
   sha256,
@@ -29,7 +29,7 @@ in
 
   extraInstallCommands = ''
     mkdir -p $out/share
-    "${xorg.lndir}/bin/lndir" -silent "${extracted}/usr/share" "$out/share"
+    "${lndir}/bin/lndir" -silent "${extracted}/usr/share" "$out/share"
     ln -s ${extracted}/caprine.png $out/share/icons/caprine.png
     mkdir $out/share/applications
     cp ${extracted}/caprine.desktop $out/share/applications/
diff --git a/pkgs/by-name/cl/clapper/package.nix b/pkgs/by-name/cl/clapper/package.nix
index e1c0393e23ea..56154daf4c3d 100644
--- a/pkgs/by-name/cl/clapper/package.nix
+++ b/pkgs/by-name/cl/clapper/package.nix
@@ -3,7 +3,7 @@
   clapper-unwrapped,
   wrapGAppsHook4,
   gobject-introspection,
-  xorg,
+  lndir,
   clapper-enhancers,
 }:
 
@@ -19,7 +19,7 @@ stdenvNoCC.mkDerivation {
   nativeBuildInputs = [
     wrapGAppsHook4
     gobject-introspection
-    xorg.lndir
+    lndir
   ];
 
   buildInputs = [ clapper-unwrapped ] ++ clapper-unwrapped.buildInputs;
diff --git a/pkgs/by-name/fo/forgejo/generic.nix b/pkgs/by-name/fo/forgejo/generic.nix
index f3eff48d9700..c11dd55225ca 100644
--- a/pkgs/by-name/fo/forgejo/generic.nix
+++ b/pkgs/by-name/fo/forgejo/generic.nix
@@ -21,7 +21,7 @@
   nixosTests,
   openssh,
   sqliteSupport ? true,
-  xorg,
+  lndir,
   runCommand,
   stdenv,
   fetchFromGitea,
@@ -167,7 +167,7 @@ buildGoModule rec {
         {
           nativeBuildInputs = [
             brotli
-            xorg.lndir
+            lndir
           ];
         }
         ''
diff --git a/pkgs/by-name/ga/gauge/package.nix b/pkgs/by-name/ga/gauge/package.nix
index cbc37f6d0a2f..5f568a9321ae 100644
--- a/pkgs/by-name/ga/gauge/package.nix
+++ b/pkgs/by-name/ga/gauge/package.nix
@@ -4,7 +4,7 @@
   makeWrapper,
   stdenvNoCC,
   lib,
-  xorg,
+  lndir,
   gaugePlugins,
   plugins ? [ ],
 }:
@@ -47,7 +47,7 @@ stdenvNoCC.mkDerivation {
   nativeBuildInputs = [
     gauge-unwrapped
     makeWrapper
-    xorg.lndir
+    lndir
   ];
 
   passthru = {
diff --git a/pkgs/by-name/gn/gnome-panel/wrapper.nix b/pkgs/by-name/gn/gnome-panel/wrapper.nix
index 0d7fb34e4772..cb7f6d5d160d 100644
--- a/pkgs/by-name/gn/gnome-panel/wrapper.nix
+++ b/pkgs/by-name/gn/gnome-panel/wrapper.nix
@@ -4,7 +4,7 @@
   buildEnv,
   gnome-panel,
   gnome-flashback,
-  xorg,
+  lndir,
   glib,
   wrapGAppsHook3,
   panelModulePackages ? [ ],
@@ -49,10 +49,10 @@ stdenv.mkDerivation {
     runHook preInstall
 
     mkdir -p $out
-    ${xorg.lndir}/bin/lndir -silent ${gnome-panel} $out
+    ${lndir}/bin/lndir -silent ${gnome-panel} $out
 
     rm -r $out/lib/gnome-panel/modules
-    ${xorg.lndir}/bin/lndir -silent ${panelModulesEnv} $out
+    ${lndir}/bin/lndir -silent ${panelModulesEnv} $out
 
     rm $out/share/systemd/user/gnome-panel.service
     substitute ${gnome-panel}/share/systemd/user/gnome-panel.service \
diff --git a/pkgs/by-name/me/mediagoblin/package.nix b/pkgs/by-name/me/mediagoblin/package.nix
index f9a71182c4ca..9018249bba28 100644
--- a/pkgs/by-name/me/mediagoblin/package.nix
+++ b/pkgs/by-name/me/mediagoblin/package.nix
@@ -7,7 +7,7 @@
   gst_all_1,
   poppler-utils,
   python3,
-  xorg,
+  lndir,
 }:
 
 let
@@ -76,7 +76,7 @@ python.pkgs.buildPythonApplication rec {
   nativeBuildInputs = [
     gobject-introspection
     python3.pkgs.babel
-    xorg.lndir
+    lndir
   ];
 
   build-system = with python.pkgs; [
diff --git a/pkgs/by-name/on/onlyoffice-documentserver/package.nix b/pkgs/by-name/on/onlyoffice-documentserver/package.nix
index e55f0cfc5da9..b7d31ac2a8de 100644
--- a/pkgs/by-name/on/onlyoffice-documentserver/package.nix
+++ b/pkgs/by-name/on/onlyoffice-documentserver/package.nix
@@ -9,7 +9,7 @@
   gcc-unwrapped,
   liberation_ttf_v1,
   writeScript,
-  xorg,
+  lndir,
   nixosTests,
 }:
 
@@ -114,9 +114,9 @@ let
 
             # onlyoffice places generated files in those directores
             rm -rf var/www/onlyoffice/documentserver/sdkjs/common/*
-            ${xorg.lndir}/bin/lndir -silent ${onlyoffice-documentserver}/var/www/onlyoffice/documentserver/sdkjs/common/ var/www/onlyoffice/documentserver/sdkjs/common/
+            ${lndir}/bin/lndir -silent ${onlyoffice-documentserver}/var/www/onlyoffice/documentserver/sdkjs/common/ var/www/onlyoffice/documentserver/sdkjs/common/
             rm -rf var/www/onlyoffice/documentserver/server/FileConverter/bin/*
-            ${xorg.lndir}/bin/lndir -silent ${onlyoffice-documentserver}/var/www/onlyoffice/documentserver/server/FileConverter/bin/ var/www/onlyoffice/documentserver/server/FileConverter/bin/
+            ${lndir}/bin/lndir -silent ${onlyoffice-documentserver}/var/www/onlyoffice/documentserver/server/FileConverter/bin/ var/www/onlyoffice/documentserver/server/FileConverter/bin/
 
             # https://github.com/ONLYOFFICE/document-server-package/blob/master/common/documentserver/bin/documentserver-generate-allfonts.sh.m4
             echo -n Generating AllFonts.js, please wait...
diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 0c77aa145c0d..0e5a09c3ca3e 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -27,7 +27,7 @@
   pkg-config,
   symlinkJoin,
   nltk-data,
-  xorg,
+  lndir,
 }:
 let
   version = "2.20.3";
@@ -169,7 +169,7 @@ python.pkgs.buildPythonApplication rec {
 
   nativeBuildInputs = [
     gettext
-    xorg.lndir
+    lndir
   ];
 
   pythonRelaxDeps = [
diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index 05b4ce4df78a..afe2b248f8f6 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  lndir,
   iceauth,
   bdftopcf,
   font-encodings,
@@ -122,7 +123,7 @@ let
     xorg.fontutil
     iceauth
     xorg.libXpm
-    xorg.lndir
+    lndir
     xorg.luit
     xorg.makedepend
     xorg.mkfontscale
diff --git a/pkgs/desktops/mate/caja/with-extensions.nix b/pkgs/desktops/mate/caja/with-extensions.nix
index 6a380e6b377b..30724613c9d3 100644
--- a/pkgs/desktops/mate/caja/with-extensions.nix
+++ b/pkgs/desktops/mate/caja/with-extensions.nix
@@ -3,7 +3,7 @@
   lib,
   glib,
   wrapGAppsHook3,
-  xorg,
+  lndir,
   caja,
   cajaExtensions,
   extensions ? [ ],
@@ -22,7 +22,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     glib
     wrapGAppsHook3
-    xorg.lndir
+    lndir
   ];
 
   buildInputs =
diff --git a/pkgs/desktops/mate/mate-panel/with-applets.nix b/pkgs/desktops/mate/mate-panel/with-applets.nix
index 9e81c5715ee6..b63e6d7a886b 100644
--- a/pkgs/desktops/mate/mate-panel/with-applets.nix
+++ b/pkgs/desktops/mate/mate-panel/with-applets.nix
@@ -3,7 +3,7 @@
   lib,
   glib,
   wrapGAppsHook3,
-  xorg,
+  lndir,
   marco,
   mate-panel,
   panelApplets,
@@ -51,7 +51,7 @@ stdenv.mkDerivation {
 
     mkdir -p $out
     for i in $(cat $pathsPath); do
-      ${xorg.lndir}/bin/lndir -silent $i $out
+      ${lndir}/bin/lndir -silent $i $out
     done
 
     runHook postInstall
diff --git a/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix b/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix
index 309d40b029af..b4f06ce9cfa3 100644
--- a/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix
+++ b/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix
@@ -3,7 +3,7 @@
   glib,
   lib,
   stdenv,
-  xorg,
+  lndir,
   switchboard,
   switchboardPlugs,
   plugs,
@@ -51,7 +51,7 @@ stdenv.mkDerivation {
   installPhase = ''
     mkdir -p $out
     for i in $(cat $pathsPath); do
-      ${xorg.lndir}/bin/lndir -silent $i $out
+      ${lndir}/bin/lndir -silent $i $out
     done
 
     dbus_file="share/dbus-1/services/io.elementary.settings.service"
diff --git a/pkgs/desktops/pantheon/desktop/wingpanel/wrapper.nix b/pkgs/desktops/pantheon/desktop/wingpanel/wrapper.nix
index 73f21f000920..cb089c3cd0c5 100644
--- a/pkgs/desktops/pantheon/desktop/wingpanel/wrapper.nix
+++ b/pkgs/desktops/pantheon/desktop/wingpanel/wrapper.nix
@@ -3,7 +3,7 @@
   wrapGAppsHook3,
   glib,
   stdenv,
-  xorg,
+  lndir,
   wingpanel,
   wingpanelIndicators,
   switchboard-with-plugs,
@@ -49,7 +49,7 @@ stdenv.mkDerivation {
   installPhase = ''
     mkdir -p $out
     for i in $(cat $pathsPath); do
-      ${xorg.lndir}/bin/lndir -silent $i $out
+      ${lndir}/bin/lndir -silent $i $out
     done
   '';
 
diff --git a/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix b/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix
index c26fa0a73d2d..a425f8fce636 100644
--- a/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix
+++ b/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix
@@ -6,7 +6,7 @@
 {
   lib,
   runCommand,
-  xorg,
+  lndir,
   cacert,
   unzip,
 
@@ -44,7 +44,7 @@ in
 runCommand "flutter-artifacts-${flutterPlatform}-${systemPlatform}"
   {
     nativeBuildInputs = [
-      xorg.lndir
+      lndir
       flutter'
       unzip
     ];
diff --git a/pkgs/development/libraries/gobject-introspection/wrapper.nix b/pkgs/development/libraries/gobject-introspection/wrapper.nix
index 67ad4ff31d6a..0327e2ee36f8 100644
--- a/pkgs/development/libraries/gobject-introspection/wrapper.nix
+++ b/pkgs/development/libraries/gobject-introspection/wrapper.nix
@@ -50,7 +50,7 @@ then
       eval fixupPhase
       ${lib.concatMapStrings (output: ''
         mkdir -p ${"$" + "${output}"}
-        ${lib.getExe buildPackages.xorg.lndir} ${overriddenUnwrappedGir.${output}} ${"$" + "${output}"}
+        ${lib.getExe buildPackages.lndir} ${overriddenUnwrappedGir.${output}} ${"$" + "${output}"}
       '') overriddenUnwrappedGir.outputs}
 
       cp $dev/bin/g-ir-compiler $dev/bin/.g-ir-compiler-wrapped
@@ -109,7 +109,7 @@ else
       eval fixupPhase
       ${lib.concatMapStrings (output: ''
         mkdir -p ${"$" + "${output}"}
-        ${lib.getExe buildPackages.xorg.lndir} ${overriddenUnwrappedGir.${output}} ${"$" + "${output}"}
+        ${lib.getExe buildPackages.lndir} ${overriddenUnwrappedGir.${output}} ${"$" + "${output}"}
       '') overriddenUnwrappedGir.outputs}
     '';
   })
diff --git a/pkgs/development/misc/msp430/newlib.nix b/pkgs/development/misc/msp430/newlib.nix
index 323c26c8d3a7..b7a88a99de17 100644
--- a/pkgs/development/misc/msp430/newlib.nix
+++ b/pkgs/development/misc/msp430/newlib.nix
@@ -1,6 +1,6 @@
 {
   stdenvNoCC,
-  xorg,
+  lndir,
   newlib,
   msp430GccSupport,
 }:
@@ -15,9 +15,9 @@ stdenvNoCC.mkDerivation {
 
   buildCommand = ''
     mkdir $out
-    ${xorg.lndir}/bin/lndir -silent $newlib $out
-    ${xorg.lndir}/bin/lndir -silent $msp430GccSupport/include $out/${newlib.incdir}
-    ${xorg.lndir}/bin/lndir -silent $msp430GccSupport/lib $out/${newlib.libdir}
+    ${lndir}/bin/lndir -silent $newlib $out
+    ${lndir}/bin/lndir -silent $msp430GccSupport/include $out/${newlib.incdir}
+    ${lndir}/bin/lndir -silent $msp430GccSupport/lib $out/${newlib.libdir}
   '';
 
   passthru = {
diff --git a/pkgs/development/python-modules/libretranslate/default.nix b/pkgs/development/python-modules/libretranslate/default.nix
index 4af6b9bedc73..7acf802dcf86 100644
--- a/pkgs/development/python-modules/libretranslate/default.nix
+++ b/pkgs/development/python-modules/libretranslate/default.nix
@@ -29,7 +29,7 @@
   prometheus-client,
   polib,
   python,
-  xorg,
+  lndir,
 }:
 
 buildPythonPackage rec {
@@ -95,7 +95,7 @@ buildPythonPackage rec {
         {
           nativeBuildInputs = [
             pkgs.brotli
-            xorg.lndir
+            lndir
           ];
         }
         ''
