From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] fcitx5-with-addons: rename from qt6Packages.fcitx5-with-addons
Date: Thu, 04 Jun 2026 22:19:39 +0000
Message-ID: <528151.patch.06bb7b8ae39d@nixpkgs.nixlore.dev>
In-Reply-To: <528151@nixpkgs.nixlore.dev>
References: <528151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528151/commits/06bb7b8ae39d7912efe1f380331953a5c5c2dbc8
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`kdePackages` should extend `qt6Packages`, and we want no backwards
dependence of `qt6Packages` on `kdePackages`. `fcitx5-with-addons`
depends on `kdePackages.fcitx5-qt` (and even `libsForQt5.fcitx5-qt`!),
so it is not a good idea to include it in `qt6Packages`.
---
 .../by-name/fc/fcitx5-with-addons/package.nix | 64 +++++++++++++++++++
 .../tools/inputmethods/fcitx5/with-addons.nix | 64 -------------------
 pkgs/top-level/aliases.nix                    |  1 -
 pkgs/top-level/qt6-packages.nix               |  5 +-
 4 files changed, 67 insertions(+), 67 deletions(-)
 create mode 100644 pkgs/by-name/fc/fcitx5-with-addons/package.nix
 delete mode 100644 pkgs/tools/inputmethods/fcitx5/with-addons.nix

diff --git a/pkgs/by-name/fc/fcitx5-with-addons/package.nix b/pkgs/by-name/fc/fcitx5-with-addons/package.nix
new file mode 100644
index 000000000000..55ff5bd32c7f
--- /dev/null
+++ b/pkgs/by-name/fc/fcitx5-with-addons/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  symlinkJoin,
+  makeBinaryWrapper,
+  fcitx5,
+  withConfigtool ? true,
+  fcitx5-configtool,
+  libsForQt5,
+  kdePackages,
+  fcitx5-gtk,
+  librsvg,
+  addons ? [ ],
+}:
+
+let
+  extraLdLibraries = lib.flatten (map (x: x.extraLdLibraries or [ ]) addons);
+in
+symlinkJoin {
+  name = "fcitx5-with-addons-${fcitx5.version}";
+
+  paths = [
+    fcitx5
+    libsForQt5.fcitx5-qt
+    kdePackages.fcitx5-qt
+    fcitx5-gtk
+  ]
+  ++ lib.optionals withConfigtool [
+    fcitx5-configtool
+  ]
+  ++ addons;
+
+  buildInputs = [
+    librsvg
+  ];
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  postBuild = ''
+    wrapProgram $out/bin/fcitx5 \
+      --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE" \
+      --prefix FCITX_ADDON_DIRS : "$out/lib/fcitx5" \
+      --suffix XDG_DATA_DIRS : "$out/share" \
+      --suffix PATH : "$out/bin" ${
+        lib.optionalString (
+          extraLdLibraries != [ ]
+        ) ''--suffix LD_LIBRARY_PATH : "${lib.makeLibraryPath extraLdLibraries}"''
+      }
+
+    ${lib.optionalString withConfigtool ''
+      # Configtool call libexec/fcitx5-qt5-gui-wrapper for gui addons in FCITX_ADDON_DIRS
+      wrapProgram $out/bin/fcitx5-config-qt --prefix FCITX_ADDON_DIRS : "$out/lib/fcitx5"
+    ''}
+
+    pushd $out
+    grep -Rl --include=\*.{desktop,service} share/applications etc/xdg/autostart share/dbus-1/services -e ${fcitx5} | while read -r file; do
+      rm $file
+      cp ${fcitx5}/$file $file
+      substituteInPlace $file --replace-fail ${fcitx5} $out
+    done
+    popd
+  '';
+
+  inherit (fcitx5) meta;
+}
diff --git a/pkgs/tools/inputmethods/fcitx5/with-addons.nix b/pkgs/tools/inputmethods/fcitx5/with-addons.nix
deleted file mode 100644
index 7523f7c3b127..000000000000
--- a/pkgs/tools/inputmethods/fcitx5/with-addons.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  symlinkJoin,
-  makeBinaryWrapper,
-  fcitx5,
-  withConfigtool ? true,
-  fcitx5-configtool,
-  libsForQt5,
-  qt6Packages,
-  fcitx5-gtk,
-  librsvg,
-  addons ? [ ],
-}:
-
-let
-  extraLdLibraries = lib.flatten (map (x: x.extraLdLibraries or [ ]) addons);
-in
-symlinkJoin {
-  name = "fcitx5-with-addons-${fcitx5.version}";
-
-  paths = [
-    fcitx5
-    libsForQt5.fcitx5-qt
-    qt6Packages.fcitx5-qt
-    fcitx5-gtk
-  ]
-  ++ lib.optionals withConfigtool [
-    fcitx5-configtool
-  ]
-  ++ addons;
-
-  buildInputs = [
-    librsvg
-  ];
-
-  nativeBuildInputs = [ makeBinaryWrapper ];
-
-  postBuild = ''
-    wrapProgram $out/bin/fcitx5 \
-      --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE" \
-      --prefix FCITX_ADDON_DIRS : "$out/lib/fcitx5" \
-      --suffix XDG_DATA_DIRS : "$out/share" \
-      --suffix PATH : "$out/bin" ${
-        lib.optionalString (
-          extraLdLibraries != [ ]
-        ) ''--suffix LD_LIBRARY_PATH : "${lib.makeLibraryPath extraLdLibraries}"''
-      }
-
-    ${lib.optionalString withConfigtool ''
-      # Configtool call libexec/fcitx5-qt5-gui-wrapper for gui addons in FCITX_ADDON_DIRS
-      wrapProgram $out/bin/fcitx5-config-qt --prefix FCITX_ADDON_DIRS : "$out/lib/fcitx5"
-    ''}
-
-    pushd $out
-    grep -Rl --include=\*.{desktop,service} share/applications etc/xdg/autostart share/dbus-1/services -e ${fcitx5} | while read -r file; do
-      rm $file
-      cp ${fcitx5}/$file $file
-      substituteInPlace $file --replace-fail ${fcitx5} $out
-    done
-    popd
-  '';
-
-  inherit (fcitx5) meta;
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5e42c12b2c1c..c3fa9549a6b0 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -880,7 +880,6 @@ mapAliases {
   fcitx5-chinese-addons = throw "'fcitx5-chinese-addons' has been renamed to/replaced by 'qt6Packages.fcitx5-chinese-addons'"; # Converted to throw 2025-10-27
   fcitx5-skk-qt = throw "'fcitx5-skk-qt' has been renamed to/replaced by 'qt6Packages.fcitx5-skk-qt'"; # Converted to throw 2025-10-27
   fcitx5-unikey = throw "'fcitx5-unikey' has been renamed to/replaced by 'qt6Packages.fcitx5-unikey'"; # Converted to throw 2025-10-27
-  fcitx5-with-addons = throw "'fcitx5-with-addons' has been renamed to/replaced by 'qt6Packages.fcitx5-with-addons'"; # Converted to throw 2025-10-27
   fedifetcher = throw "'fedifetcher' has been removed because there is now a similar native feature in Mastodon."; # Added 2025-12-08
   fennel = throw "'fennel' has been renamed to/replaced by 'luaPackages.fennel'"; # Converted to throw 2025-10-27
   fetchbower = throw "fetchbower has been removed as bower was removed. It is recommended to migrate to yarn."; # Added 2025-09-17
diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index cdc6dfe96880..a3a1737dd6af 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -55,8 +55,6 @@ makeScopeWithSplicing' {
 
       fcitx5-unikey = callPackage ../tools/inputmethods/fcitx5/fcitx5-unikey.nix { };
 
-      fcitx5-with-addons = callPackage ../tools/inputmethods/fcitx5/with-addons.nix { };
-
       kdsoap = callPackage ../development/libraries/kdsoap { };
 
       kcolorpicker = callPackage ../development/libraries/kcolorpicker { };
@@ -158,6 +156,9 @@ makeScopeWithSplicing' {
       wayqt = callPackage ../development/libraries/wayqt { };
     }
     // lib.optionalAttrs config.allowAliases {
+      fcitx5-with-addons = throw ''
+        'qt6Packages.fcitx5-with-addons' has been replaced by top-level 'fcitx5-with-addons'.
+      ''; # Added 2026-11-01
       fcitx5-configtool = throw ''
         'qt6Packages.fcitx5-configtool' has been replaced by top-level 'fcitx5-configtool'.
       ''; # Added 2026-11-01
