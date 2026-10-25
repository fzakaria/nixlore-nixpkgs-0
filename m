From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] roundcube: migrate to by-name
Date: Sun, 25 Oct 2026 02:02:49 +0000
Message-ID: <578599.patch.1a79cab31e96@nixpkgs.nixlore.dev>
In-Reply-To: <578599@nixpkgs.nixlore.dev>
References: <578599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578599/commits/1a79cab31e968d04a6643ca385ed56f48be32d1d
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...mlinks-when-trying-to-find-INSTALL_P.patch | 57 ++++++++++++++++++
 pkgs/by-name/ro/roundcube/package.nix         | 58 +++++++++++++++++++
 .../ro/roundcube/plugins/carddav/default.nix  | 11 ++++
 .../roundcube/plugins/contextmenu/default.nix | 11 ++++
 .../roundcube/plugins/custom_from/default.nix | 11 ++++
 pkgs/by-name/ro/roundcube/plugins/default.nix | 11 ++++
 .../plugins/persistent_login/default.nix      | 13 +++++
 pkgs/by-name/ro/roundcube/plugins/plugins.nix | 13 +++++
 .../ro/roundcube/plugins/roundcube-plugin.nix | 11 ++++
 .../plugins/thunderbird_labels/default.nix    | 11 ++++
 ...mlinks-when-trying-to-find-INSTALL_P.patch | 57 ------------------
 pkgs/servers/roundcube/default.nix            | 58 -------------------
 .../roundcube/plugins/carddav/default.nix     | 11 ----
 .../roundcube/plugins/contextmenu/default.nix | 11 ----
 .../roundcube/plugins/custom_from/default.nix | 11 ----
 pkgs/servers/roundcube/plugins/default.nix    | 11 ----
 .../plugins/persistent_login/default.nix      | 13 -----
 pkgs/servers/roundcube/plugins/plugins.nix    | 13 -----
 .../roundcube/plugins/roundcube-plugin.nix    | 11 ----
 .../plugins/thunderbird_labels/default.nix    | 11 ----
 pkgs/top-level/all-packages.nix               |  4 +-
 21 files changed, 208 insertions(+), 210 deletions(-)
 create mode 100644 pkgs/by-name/ro/roundcube/0001-Don-t-resolve-symlinks-when-trying-to-find-INSTALL_P.patch
 create mode 100644 pkgs/by-name/ro/roundcube/package.nix
 create mode 100644 pkgs/by-name/ro/roundcube/plugins/carddav/default.nix
 create mode 100644 pkgs/by-name/ro/roundcube/plugins/contextmenu/default.nix
 create mode 100644 pkgs/by-name/ro/roundcube/plugins/custom_from/default.nix
 create mode 100644 pkgs/by-name/ro/roundcube/plugins/default.nix
 create mode 100644 pkgs/by-name/ro/roundcube/plugins/persistent_login/default.nix
 create mode 100644 pkgs/by-name/ro/roundcube/plugins/plugins.nix
 create mode 100644 pkgs/by-name/ro/roundcube/plugins/roundcube-plugin.nix
 create mode 100644 pkgs/by-name/ro/roundcube/plugins/thunderbird_labels/default.nix
 delete mode 100644 pkgs/servers/roundcube/0001-Don-t-resolve-symlinks-when-trying-to-find-INSTALL_P.patch
 delete mode 100644 pkgs/servers/roundcube/default.nix
 delete mode 100644 pkgs/servers/roundcube/plugins/carddav/default.nix
 delete mode 100644 pkgs/servers/roundcube/plugins/contextmenu/default.nix
 delete mode 100644 pkgs/servers/roundcube/plugins/custom_from/default.nix
 delete mode 100644 pkgs/servers/roundcube/plugins/default.nix
 delete mode 100644 pkgs/servers/roundcube/plugins/persistent_login/default.nix
 delete mode 100644 pkgs/servers/roundcube/plugins/plugins.nix
 delete mode 100644 pkgs/servers/roundcube/plugins/roundcube-plugin.nix
 delete mode 100644 pkgs/servers/roundcube/plugins/thunderbird_labels/default.nix

diff --git a/pkgs/by-name/ro/roundcube/0001-Don-t-resolve-symlinks-when-trying-to-find-INSTALL_P.patch b/pkgs/by-name/ro/roundcube/0001-Don-t-resolve-symlinks-when-trying-to-find-INSTALL_P.patch
new file mode 100644
index 000000000000..4d8168ed742a
--- /dev/null
+++ b/pkgs/by-name/ro/roundcube/0001-Don-t-resolve-symlinks-when-trying-to-find-INSTALL_P.patch
@@ -0,0 +1,57 @@
+From c6b017ce9e85e7a27f65429ba41d3642bd6dc393 Mon Sep 17 00:00:00 2001
+From: Maximilian Bosch <maximilian@mbosch.me>
+Date: Tue, 2 Apr 2019 16:20:50 +0200
+Subject: [PATCH] Don't resolve symlinks when trying to find INSTALL_PATH
+
+Nix specific patch. This behavior breaks roundcube setups where plugins
+are in a store path with symlinks to the actual source.
+
+Also, __DIR__ resolves the symlink from `buildEnv`, so we do
+$_SERVER['SCRIPT_FILENAME'] instead.
+---
+ bin/update.sh          | 2 +-
+ public_html/index.php  | 1 +
+ public_html/static.php | 2 +-
+ 3 files changed, 3 insertions(+), 2 deletions(-)
+
+diff --git a/bin/update.sh b/bin/update.sh
+index 4d8e829cc..3810aa2b9 100755
+--- a/bin/update.sh
++++ b/bin/update.sh
+@@ -19,7 +19,7 @@
+  +-----------------------------------------------------------------------+
+ */
+ 
+-define('INSTALL_PATH', realpath(__DIR__ . '/..') . '/');
++define('INSTALL_PATH', dirname(dirname($argv[0])).'/');
+ 
+ require_once INSTALL_PATH . 'program/include/clisetup.php';
+ 
+diff --git a/public_html/index.php b/public_html/index.php
+index f8a0c4973..5fd1c57ec 100644
+--- a/public_html/index.php
++++ b/public_html/index.php
+@@ -36,6 +36,7 @@
+  +-------------------------------------------------------------------------+
+ */
+ 
++define('INSTALL_PATH', dirname($_SERVER['SCRIPT_FILENAME']) . '/../');
+ // include environment
+ require_once __DIR__ . '/../program/include/iniset.php';
+ 
+diff --git a/public_html/static.php b/public_html/static.php
+index f954ef365..a2cc3c24c 100644
+--- a/public_html/static.php
++++ b/public_html/static.php
+@@ -54,7 +54,7 @@ const ALLOWED_PATHS = [
+     'skins/',
+ ];
+ 
+-define('INSTALL_PATH', realpath(__DIR__ . '/..') . '/');
++define('INSTALL_PATH', dirname($_SERVER['SCRIPT_FILENAME']) . '/../');
+ 
+ $path = validateStaticFile($_SERVER['PATH_INFO']);
+ 
+-- 
+2.51.2
+
diff --git a/pkgs/by-name/ro/roundcube/package.nix b/pkgs/by-name/ro/roundcube/package.nix
new file mode 100644
index 000000000000..cac799cae046
--- /dev/null
+++ b/pkgs/by-name/ro/roundcube/package.nix
@@ -0,0 +1,58 @@
+{
+  fetchurl,
+  lib,
+  stdenv,
+  buildEnv,
+  roundcube,
+  roundcubePlugins,
+  nixosTests,
+  runCommand,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "roundcube";
+  version = "1.7.5";
+
+  src = fetchurl {
+    url = "https://github.com/roundcube/roundcubemail/releases/download/${version}/roundcubemail-${version}-complete.tar.gz";
+    sha256 = "sha256-k6ZslOPv/325MYfBydfzVUZkej4ee5MnzIeRFWTt+dE=";
+  };
+
+  patches = [ ./0001-Don-t-resolve-symlinks-when-trying-to-find-INSTALL_P.patch ];
+
+  dontBuild = true;
+
+  # FIXME: this should be removed after upstream releases the update forcing the use of public_html.
+  dontCheckForBrokenSymlinks = true;
+
+  installPhase = ''
+    mkdir $out
+    cp -r * $out/
+    ln -sf /etc/roundcube/config.inc.php $out/config/config.inc.php
+    rm -rf $out/installer
+  '';
+
+  passthru.withPlugins =
+    f:
+    buildEnv {
+      name = "${roundcube.name}-with-plugins";
+      paths = (f roundcubePlugins) ++ [
+        roundcube
+        (runCommand "dummy" { } ''
+          mkdir -p $out/public_html/
+        '')
+      ];
+    };
+
+  passthru.tests = { inherit (nixosTests) roundcube; };
+
+  meta = {
+    description = "Open Source Webmail Software";
+    maintainers = with lib.maintainers; [
+      vskilet
+      ma27
+    ];
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/by-name/ro/roundcube/plugins/carddav/default.nix b/pkgs/by-name/ro/roundcube/plugins/carddav/default.nix
new file mode 100644
index 000000000000..25013b5330d9
--- /dev/null
+++ b/pkgs/by-name/ro/roundcube/plugins/carddav/default.nix
@@ -0,0 +1,11 @@
+{ roundcubePlugin, fetchzip }:
+
+roundcubePlugin rec {
+  pname = "carddav";
+  version = "5.1.3";
+
+  src = fetchzip {
+    url = "https://github.com/mstilkerich/rcmcarddav/releases/download/v${version}/carddav-v${version}.tar.gz";
+    sha256 = "sha256-INWMFNVs+hDJb0tYjmM3x6JtXpR6WAwPn2ZuVuDzjXo=";
+  };
+}
diff --git a/pkgs/by-name/ro/roundcube/plugins/contextmenu/default.nix b/pkgs/by-name/ro/roundcube/plugins/contextmenu/default.nix
new file mode 100644
index 000000000000..90f130a83f94
--- /dev/null
+++ b/pkgs/by-name/ro/roundcube/plugins/contextmenu/default.nix
@@ -0,0 +1,11 @@
+{ roundcubePlugin, fetchzip }:
+
+roundcubePlugin rec {
+  pname = "contextmenu";
+  version = "3.3.1";
+
+  src = fetchzip {
+    url = "https://github.com/johndoh/roundcube-contextmenu/archive/refs/tags/${version}.tar.gz";
+    sha256 = "0aya3nv8jwfvd9rlvxfxnyfpdcpw858745xal362l3zzkbkhcrmb";
+  };
+}
diff --git a/pkgs/by-name/ro/roundcube/plugins/custom_from/default.nix b/pkgs/by-name/ro/roundcube/plugins/custom_from/default.nix
new file mode 100644
index 000000000000..d7b87a795e8a
--- /dev/null
+++ b/pkgs/by-name/ro/roundcube/plugins/custom_from/default.nix
@@ -0,0 +1,11 @@
+{ roundcubePlugin, fetchzip }:
+
+roundcubePlugin rec {
+  pname = "custom_from";
+  version = "1.6.6";
+
+  src = fetchzip {
+    url = "https://github.com/r3c/custom_from/archive/refs/tags/${version}.zip";
+    hash = "sha256-QvMYwFWY0BZOkzhDtW7XJ77i5mVkDNAiN4JBdsCuUy0=";
+  };
+}
diff --git a/pkgs/by-name/ro/roundcube/plugins/default.nix b/pkgs/by-name/ro/roundcube/plugins/default.nix
new file mode 100644
index 000000000000..ccb5ad9f4e9c
--- /dev/null
+++ b/pkgs/by-name/ro/roundcube/plugins/default.nix
@@ -0,0 +1,11 @@
+{ newScope, pkgs }:
+
+let
+
+  callPackage = newScope (pkgs // plugins);
+
+  plugins = import ./plugins.nix { inherit callPackage; };
+
+in
+
+plugins
diff --git a/pkgs/by-name/ro/roundcube/plugins/persistent_login/default.nix b/pkgs/by-name/ro/roundcube/plugins/persistent_login/default.nix
new file mode 100644
index 000000000000..0b97dd8a0502
--- /dev/null
+++ b/pkgs/by-name/ro/roundcube/plugins/persistent_login/default.nix
@@ -0,0 +1,13 @@
+{ roundcubePlugin, fetchFromGitHub }:
+
+roundcubePlugin rec {
+  pname = "persistent_login";
+  version = "5.3.0";
+
+  src = fetchFromGitHub {
+    owner = "mfreiholz";
+    repo = pname;
+    rev = "version-${version}";
+    sha256 = "1qf7q1sypwa800pgxa3bg6ngcpkf4dqgg6jqx8cnd6cb7ikbfldb";
+  };
+}
diff --git a/pkgs/by-name/ro/roundcube/plugins/plugins.nix b/pkgs/by-name/ro/roundcube/plugins/plugins.nix
new file mode 100644
index 000000000000..8e986f056f25
--- /dev/null
+++ b/pkgs/by-name/ro/roundcube/plugins/plugins.nix
@@ -0,0 +1,13 @@
+{ callPackage }:
+
+{
+  inherit callPackage;
+
+  roundcubePlugin = callPackage ./roundcube-plugin.nix { };
+
+  carddav = callPackage ./carddav { };
+  contextmenu = callPackage ./contextmenu { };
+  custom_from = callPackage ./custom_from { };
+  persistent_login = callPackage ./persistent_login { };
+  thunderbird_labels = callPackage ./thunderbird_labels { };
+}
diff --git a/pkgs/by-name/ro/roundcube/plugins/roundcube-plugin.nix b/pkgs/by-name/ro/roundcube/plugins/roundcube-plugin.nix
new file mode 100644
index 000000000000..e5e5ed150f54
--- /dev/null
+++ b/pkgs/by-name/ro/roundcube/plugins/roundcube-plugin.nix
@@ -0,0 +1,11 @@
+{ runCommand }:
+{
+  pname,
+  version,
+  src,
+}:
+
+runCommand "roundcube-plugin-${pname}-${version}" { inherit pname version; } ''
+  mkdir -p $out/plugins/
+  cp -r ${src} $out/plugins/${pname}
+''
diff --git a/pkgs/by-name/ro/roundcube/plugins/thunderbird_labels/default.nix b/pkgs/by-name/ro/roundcube/plugins/thunderbird_labels/default.nix
new file mode 100644
index 000000000000..38afc81c36b0
--- /dev/null
+++ b/pkgs/by-name/ro/roundcube/plugins/thunderbird_labels/default.nix
@@ -0,0 +1,11 @@
+{ roundcubePlugin, fetchzip }:
+
+roundcubePlugin rec {
+  pname = "thunderbird_labels";
+  version = "1.6.2";
+
+  src = fetchzip {
+    url = "https://github.com/mike-kfed/roundcube-thunderbird_labels/archive/refs/tags/v${version}.tar.gz";
+    hash = "sha256-i06kfA9oxRX+tICTPWBobOyHedqbjBb4JLBmC9ruBmM=";
+  };
+}
diff --git a/pkgs/servers/roundcube/0001-Don-t-resolve-symlinks-when-trying-to-find-INSTALL_P.patch b/pkgs/servers/roundcube/0001-Don-t-resolve-symlinks-when-trying-to-find-INSTALL_P.patch
deleted file mode 100644
index 4d8168ed742a..000000000000
--- a/pkgs/servers/roundcube/0001-Don-t-resolve-symlinks-when-trying-to-find-INSTALL_P.patch
+++ /dev/null
@@ -1,57 +0,0 @@
-From c6b017ce9e85e7a27f65429ba41d3642bd6dc393 Mon Sep 17 00:00:00 2001
-From: Maximilian Bosch <maximilian@mbosch.me>
-Date: Tue, 2 Apr 2019 16:20:50 +0200
-Subject: [PATCH] Don't resolve symlinks when trying to find INSTALL_PATH
-
-Nix specific patch. This behavior breaks roundcube setups where plugins
-are in a store path with symlinks to the actual source.
-
-Also, __DIR__ resolves the symlink from `buildEnv`, so we do
-$_SERVER['SCRIPT_FILENAME'] instead.
----
- bin/update.sh          | 2 +-
- public_html/index.php  | 1 +
- public_html/static.php | 2 +-
- 3 files changed, 3 insertions(+), 2 deletions(-)
-
-diff --git a/bin/update.sh b/bin/update.sh
-index 4d8e829cc..3810aa2b9 100755
---- a/bin/update.sh
-+++ b/bin/update.sh
-@@ -19,7 +19,7 @@
-  +-----------------------------------------------------------------------+
- */
- 
--define('INSTALL_PATH', realpath(__DIR__ . '/..') . '/');
-+define('INSTALL_PATH', dirname(dirname($argv[0])).'/');
- 
- require_once INSTALL_PATH . 'program/include/clisetup.php';
- 
-diff --git a/public_html/index.php b/public_html/index.php
-index f8a0c4973..5fd1c57ec 100644
---- a/public_html/index.php
-+++ b/public_html/index.php
-@@ -36,6 +36,7 @@
-  +-------------------------------------------------------------------------+
- */
- 
-+define('INSTALL_PATH', dirname($_SERVER['SCRIPT_FILENAME']) . '/../');
- // include environment
- require_once __DIR__ . '/../program/include/iniset.php';
- 
-diff --git a/public_html/static.php b/public_html/static.php
-index f954ef365..a2cc3c24c 100644
---- a/public_html/static.php
-+++ b/public_html/static.php
-@@ -54,7 +54,7 @@ const ALLOWED_PATHS = [
-     'skins/',
- ];
- 
--define('INSTALL_PATH', realpath(__DIR__ . '/..') . '/');
-+define('INSTALL_PATH', dirname($_SERVER['SCRIPT_FILENAME']) . '/../');
- 
- $path = validateStaticFile($_SERVER['PATH_INFO']);
- 
--- 
-2.51.2
-
diff --git a/pkgs/servers/roundcube/default.nix b/pkgs/servers/roundcube/default.nix
deleted file mode 100644
index cac799cae046..000000000000
--- a/pkgs/servers/roundcube/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  fetchurl,
-  lib,
-  stdenv,
-  buildEnv,
-  roundcube,
-  roundcubePlugins,
-  nixosTests,
-  runCommand,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "roundcube";
-  version = "1.7.5";
-
-  src = fetchurl {
-    url = "https://github.com/roundcube/roundcubemail/releases/download/${version}/roundcubemail-${version}-complete.tar.gz";
-    sha256 = "sha256-k6ZslOPv/325MYfBydfzVUZkej4ee5MnzIeRFWTt+dE=";
-  };
-
-  patches = [ ./0001-Don-t-resolve-symlinks-when-trying-to-find-INSTALL_P.patch ];
-
-  dontBuild = true;
-
-  # FIXME: this should be removed after upstream releases the update forcing the use of public_html.
-  dontCheckForBrokenSymlinks = true;
-
-  installPhase = ''
-    mkdir $out
-    cp -r * $out/
-    ln -sf /etc/roundcube/config.inc.php $out/config/config.inc.php
-    rm -rf $out/installer
-  '';
-
-  passthru.withPlugins =
-    f:
-    buildEnv {
-      name = "${roundcube.name}-with-plugins";
-      paths = (f roundcubePlugins) ++ [
-        roundcube
-        (runCommand "dummy" { } ''
-          mkdir -p $out/public_html/
-        '')
-      ];
-    };
-
-  passthru.tests = { inherit (nixosTests) roundcube; };
-
-  meta = {
-    description = "Open Source Webmail Software";
-    maintainers = with lib.maintainers; [
-      vskilet
-      ma27
-    ];
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/servers/roundcube/plugins/carddav/default.nix b/pkgs/servers/roundcube/plugins/carddav/default.nix
deleted file mode 100644
index 25013b5330d9..000000000000
--- a/pkgs/servers/roundcube/plugins/carddav/default.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{ roundcubePlugin, fetchzip }:
-
-roundcubePlugin rec {
-  pname = "carddav";
-  version = "5.1.3";
-
-  src = fetchzip {
-    url = "https://github.com/mstilkerich/rcmcarddav/releases/download/v${version}/carddav-v${version}.tar.gz";
-    sha256 = "sha256-INWMFNVs+hDJb0tYjmM3x6JtXpR6WAwPn2ZuVuDzjXo=";
-  };
-}
diff --git a/pkgs/servers/roundcube/plugins/contextmenu/default.nix b/pkgs/servers/roundcube/plugins/contextmenu/default.nix
deleted file mode 100644
index 90f130a83f94..000000000000
--- a/pkgs/servers/roundcube/plugins/contextmenu/default.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{ roundcubePlugin, fetchzip }:
-
-roundcubePlugin rec {
-  pname = "contextmenu";
-  version = "3.3.1";
-
-  src = fetchzip {
-    url = "https://github.com/johndoh/roundcube-contextmenu/archive/refs/tags/${version}.tar.gz";
-    sha256 = "0aya3nv8jwfvd9rlvxfxnyfpdcpw858745xal362l3zzkbkhcrmb";
-  };
-}
diff --git a/pkgs/servers/roundcube/plugins/custom_from/default.nix b/pkgs/servers/roundcube/plugins/custom_from/default.nix
deleted file mode 100644
index d7b87a795e8a..000000000000
--- a/pkgs/servers/roundcube/plugins/custom_from/default.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{ roundcubePlugin, fetchzip }:
-
-roundcubePlugin rec {
-  pname = "custom_from";
-  version = "1.6.6";
-
-  src = fetchzip {
-    url = "https://github.com/r3c/custom_from/archive/refs/tags/${version}.zip";
-    hash = "sha256-QvMYwFWY0BZOkzhDtW7XJ77i5mVkDNAiN4JBdsCuUy0=";
-  };
-}
diff --git a/pkgs/servers/roundcube/plugins/default.nix b/pkgs/servers/roundcube/plugins/default.nix
deleted file mode 100644
index ccb5ad9f4e9c..000000000000
--- a/pkgs/servers/roundcube/plugins/default.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{ newScope, pkgs }:
-
-let
-
-  callPackage = newScope (pkgs // plugins);
-
-  plugins = import ./plugins.nix { inherit callPackage; };
-
-in
-
-plugins
diff --git a/pkgs/servers/roundcube/plugins/persistent_login/default.nix b/pkgs/servers/roundcube/plugins/persistent_login/default.nix
deleted file mode 100644
index 0b97dd8a0502..000000000000
--- a/pkgs/servers/roundcube/plugins/persistent_login/default.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-{ roundcubePlugin, fetchFromGitHub }:
-
-roundcubePlugin rec {
-  pname = "persistent_login";
-  version = "5.3.0";
-
-  src = fetchFromGitHub {
-    owner = "mfreiholz";
-    repo = pname;
-    rev = "version-${version}";
-    sha256 = "1qf7q1sypwa800pgxa3bg6ngcpkf4dqgg6jqx8cnd6cb7ikbfldb";
-  };
-}
diff --git a/pkgs/servers/roundcube/plugins/plugins.nix b/pkgs/servers/roundcube/plugins/plugins.nix
deleted file mode 100644
index 8e986f056f25..000000000000
--- a/pkgs/servers/roundcube/plugins/plugins.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-{ callPackage }:
-
-{
-  inherit callPackage;
-
-  roundcubePlugin = callPackage ./roundcube-plugin.nix { };
-
-  carddav = callPackage ./carddav { };
-  contextmenu = callPackage ./contextmenu { };
-  custom_from = callPackage ./custom_from { };
-  persistent_login = callPackage ./persistent_login { };
-  thunderbird_labels = callPackage ./thunderbird_labels { };
-}
diff --git a/pkgs/servers/roundcube/plugins/roundcube-plugin.nix b/pkgs/servers/roundcube/plugins/roundcube-plugin.nix
deleted file mode 100644
index e5e5ed150f54..000000000000
--- a/pkgs/servers/roundcube/plugins/roundcube-plugin.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{ runCommand }:
-{
-  pname,
-  version,
-  src,
-}:
-
-runCommand "roundcube-plugin-${pname}-${version}" { inherit pname version; } ''
-  mkdir -p $out/plugins/
-  cp -r ${src} $out/plugins/${pname}
-''
diff --git a/pkgs/servers/roundcube/plugins/thunderbird_labels/default.nix b/pkgs/servers/roundcube/plugins/thunderbird_labels/default.nix
deleted file mode 100644
index 38afc81c36b0..000000000000
--- a/pkgs/servers/roundcube/plugins/thunderbird_labels/default.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{ roundcubePlugin, fetchzip }:
-
-roundcubePlugin rec {
-  pname = "thunderbird_labels";
-  version = "1.6.2";
-
-  src = fetchzip {
-    url = "https://github.com/mike-kfed/roundcube-thunderbird_labels/archive/refs/tags/v${version}.tar.gz";
-    hash = "sha256-i06kfA9oxRX+tICTPWBobOyHedqbjBb4JLBmC9ruBmM=";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9b989fde57bf..75e1af7701ad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1636,9 +1636,7 @@ with pkgs;
     rainloop-standard
     ;
 
-  roundcube = callPackage ../servers/roundcube { };
-
-  roundcubePlugins = recurseIntoAttrs (callPackage ../servers/roundcube/plugins { });
+  roundcubePlugins = recurseIntoAttrs (callPackage ../by-name/ro/roundcube/plugins { });
 
   xmlsort = perlPackages.XMLFilterSort;
 
