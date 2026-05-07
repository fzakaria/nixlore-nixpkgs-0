From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] gwenhywfar: migrate to by-name
Date: Thu, 07 May 2026 15:13:24 +0000
Message-ID: <517721.patch.a50d9268ac42@nixpkgs.nixlore.dev>
In-Reply-To: <517721@nixpkgs.nixlore.dev>
References: <517721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517721/commits/a50d9268ac42e353b1ff6a165d438edb56e76a04
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gw/gwenhywfar/package.nix        | 94 ++++++++++++++++++
 .../libraries/aqbanking/gwenhywfar.nix        | 96 -------------------
 .../libraries/aqbanking/sources.nix           |  7 --
 pkgs/top-level/all-packages.nix               |  2 -
 4 files changed, 94 insertions(+), 105 deletions(-)
 create mode 100644 pkgs/by-name/gw/gwenhywfar/package.nix
 delete mode 100644 pkgs/development/libraries/aqbanking/gwenhywfar.nix

diff --git a/pkgs/by-name/gw/gwenhywfar/package.nix b/pkgs/by-name/gw/gwenhywfar/package.nix
new file mode 100644
index 000000000000..36bf33875c1a
--- /dev/null
+++ b/pkgs/by-name/gw/gwenhywfar/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gnutls,
+  openssl,
+  libgcrypt,
+  libgpg-error,
+  pkg-config,
+  gettext,
+  which,
+
+  # GUI support
+  gtk3,
+  qt5,
+
+  pluginSearchPaths ? [
+    "/run/current-system/sw/lib/gwenhywfar/plugins"
+    ".nix-profile/lib/gwenhywfar/plugins"
+  ],
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gwenhywfar";
+  version = "5.14.1";
+  releaseId = "630";
+
+  src = fetchurl {
+    url = "https://www.aquamaniac.de/rdm/attachments/download/${releaseId}/gwenhywfar-${version}.tar.gz";
+    hash = "sha256-iRb+qpnLlU+WPyy6jdLf/lfKz38oTa8A6rBxqtb+KrM=";
+  };
+
+  configureFlags = [
+    "--with-openssl-includes=${openssl.dev}/include"
+    "--with-openssl-libs=${lib.getLib openssl}/lib"
+  ];
+
+  preConfigure = ''
+    configureFlagsArray+=("--with-guis=gtk3 qt5")
+  '';
+
+  postPatch =
+    let
+      isRelative = path: builtins.substring 0 1 path != "/";
+      mkSearchPath =
+        path:
+        ''
+          p; g; s,\<PLUGINDIR\>,"${path}",g;
+        ''
+        + lib.optionalString (isRelative path) ''
+          s/AddPath(\(.*\));/AddRelPath(\1, GWEN_PathManager_RelModeHome);/g
+        '';
+
+    in
+    ''
+      sed -i -e '/GWEN_PathManager_DefinePath.*GWEN_PM_PLUGINDIR/,/^#endif/ {
+        /^#if/,/^#endif/ {
+          H; /^#endif/ {
+            ${lib.concatMapStrings mkSearchPath pluginSearchPaths}
+          }
+        }
+      }' src/gwenhywfar.c
+
+      # Strip off the effective SO version from the path so that for example
+      # "lib/gwenhywfar/plugins/60" becomes just "lib/gwenhywfar/plugins".
+      sed -i -e '/^gwenhywfar_plugindir=/s,/\''${GWENHYWFAR_SO_EFFECTIVE},,' \
+        configure
+    '';
+
+  nativeBuildInputs = [
+    pkg-config
+    gettext
+    which
+  ];
+
+  buildInputs = [
+    gtk3
+    qt5.qtbase
+    gnutls
+    openssl
+    libgcrypt
+    libgpg-error
+  ];
+
+  dontWrapQtApps = true;
+
+  meta = {
+    description = "OS abstraction functions used by aqbanking and related tools";
+    homepage = "https://www.aquamaniac.de/rdm/projects/gwenhywfar";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/development/libraries/aqbanking/gwenhywfar.nix b/pkgs/development/libraries/aqbanking/gwenhywfar.nix
deleted file mode 100644
index bbb65fd95ac9..000000000000
--- a/pkgs/development/libraries/aqbanking/gwenhywfar.nix
+++ /dev/null
@@ -1,96 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  gnutls,
-  openssl,
-  libgcrypt,
-  libgpg-error,
-  pkg-config,
-  gettext,
-  which,
-
-  # GUI support
-  gtk3,
-  qt5,
-
-  pluginSearchPaths ? [
-    "/run/current-system/sw/lib/gwenhywfar/plugins"
-    ".nix-profile/lib/gwenhywfar/plugins"
-  ],
-}:
-
-let
-  inherit ((import ./sources.nix).gwenhywfar) hash releaseId version;
-in
-stdenv.mkDerivation rec {
-  pname = "gwenhywfar";
-  inherit version;
-
-  src = fetchurl {
-    url = "https://www.aquamaniac.de/rdm/attachments/download/${releaseId}/gwenhywfar-${version}.tar.gz";
-    inherit hash;
-  };
-
-  configureFlags = [
-    "--with-openssl-includes=${openssl.dev}/include"
-    "--with-openssl-libs=${lib.getLib openssl}/lib"
-  ];
-
-  preConfigure = ''
-    configureFlagsArray+=("--with-guis=gtk3 qt5")
-  '';
-
-  postPatch =
-    let
-      isRelative = path: builtins.substring 0 1 path != "/";
-      mkSearchPath =
-        path:
-        ''
-          p; g; s,\<PLUGINDIR\>,"${path}",g;
-        ''
-        + lib.optionalString (isRelative path) ''
-          s/AddPath(\(.*\));/AddRelPath(\1, GWEN_PathManager_RelModeHome);/g
-        '';
-
-    in
-    ''
-      sed -i -e '/GWEN_PathManager_DefinePath.*GWEN_PM_PLUGINDIR/,/^#endif/ {
-        /^#if/,/^#endif/ {
-          H; /^#endif/ {
-            ${lib.concatMapStrings mkSearchPath pluginSearchPaths}
-          }
-        }
-      }' src/gwenhywfar.c
-
-      # Strip off the effective SO version from the path so that for example
-      # "lib/gwenhywfar/plugins/60" becomes just "lib/gwenhywfar/plugins".
-      sed -i -e '/^gwenhywfar_plugindir=/s,/\''${GWENHYWFAR_SO_EFFECTIVE},,' \
-        configure
-    '';
-
-  nativeBuildInputs = [
-    pkg-config
-    gettext
-    which
-  ];
-
-  buildInputs = [
-    gtk3
-    qt5.qtbase
-    gnutls
-    openssl
-    libgcrypt
-    libgpg-error
-  ];
-
-  dontWrapQtApps = true;
-
-  meta = {
-    description = "OS abstraction functions used by aqbanking and related tools";
-    homepage = "https://www.aquamaniac.de/rdm/projects/gwenhywfar";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/development/libraries/aqbanking/sources.nix b/pkgs/development/libraries/aqbanking/sources.nix
index 25d2d331fff5..e8d55dc5fbf8 100644
--- a/pkgs/development/libraries/aqbanking/sources.nix
+++ b/pkgs/development/libraries/aqbanking/sources.nix
@@ -1,11 +1,4 @@
 {
-  # https://www.aquamaniac.de/rdm/projects/gwenhywfar/files
-  gwenhywfar = {
-    version = "5.14.1";
-    hash = "sha256-iRb+qpnLlU+WPyy6jdLf/lfKz38oTa8A6rBxqtb+KrM=";
-    releaseId = "630";
-  };
-
   # https://www.aquamaniac.de/rdm/projects/libchipcard/files
   libchipcard = {
     version = "5.1.6";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c4ecea237155..da94d5464054 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6364,8 +6364,6 @@ with pkgs;
 
   gtksourceview5 = callPackage ../development/libraries/gtksourceview/5.x.nix { };
 
-  gwenhywfar = callPackage ../development/libraries/aqbanking/gwenhywfar.nix { };
-
   hamlib = hamlib_3;
 
   harfbuzzFull = harfbuzz.override {
