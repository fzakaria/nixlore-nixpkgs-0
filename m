From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/32] keybinder: move to pkgs/by-name
Date: Sat, 17 Jan 2026 00:06:25 +0000
Message-ID: <480855.patch.b80de2d7404b@nixpkgs.nixlore.dev>
In-Reply-To: <480855@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855/commits/b80de2d7404bce971b73a363f4531508048e6365
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/ke/keybinder/package.nix         | 67 +++++++++++++++++++
 .../libraries/keybinder/default.nix           | 65 ------------------
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 67 insertions(+), 69 deletions(-)
 create mode 100644 pkgs/by-name/ke/keybinder/package.nix
 delete mode 100644 pkgs/development/libraries/keybinder/default.nix

diff --git a/pkgs/by-name/ke/keybinder/package.nix b/pkgs/by-name/ke/keybinder/package.nix
new file mode 100644
index 000000000000..958d32612857
--- /dev/null
+++ b/pkgs/by-name/ke/keybinder/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoconf,
+  automake,
+  libtool,
+  pkg-config,
+  gnome-common,
+  gtk-doc,
+  gtk2,
+  lua5_1,
+  gobject-introspection,
+}:
+let
+  lua = lua5_1;
+in
+stdenv.mkDerivation rec {
+  pname = "keybinder";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "engla";
+    repo = "keybinder";
+    rev = "v${version}";
+    sha256 = "sha256-elL6DZtzCwAtoyGZYP0jAma6tHPks2KAtrziWtBENGU=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    autoconf
+    automake
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    libtool
+    gnome-common
+    gtk-doc
+    gtk2
+    lua
+  ];
+
+  configureFlags = [ "--disable-python" ];
+
+  preConfigure = ''
+    ./autogen.sh --prefix="$out" $configureFlags
+  '';
+
+  meta = {
+    description = "Library for registering global key bindings";
+    longDescription = ''
+      keybinder is a library for registering global keyboard shortcuts.
+      Keybinder works with GTK-based applications using the X Window System.
+
+      The library contains:
+
+      * A C library, ``libkeybinder``
+      * Gobject-Introspection (gir)  generated bindings
+      * Lua bindings, ``lua-keybinder``
+    '';
+    homepage = "https://github.com/engla/keybinder/";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.bjornfor ];
+  };
+}
diff --git a/pkgs/development/libraries/keybinder/default.nix b/pkgs/development/libraries/keybinder/default.nix
deleted file mode 100644
index 1c083b5ee98c..000000000000
--- a/pkgs/development/libraries/keybinder/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoconf,
-  automake,
-  libtool,
-  pkg-config,
-  gnome-common,
-  gtk-doc,
-  gtk2,
-  lua,
-  gobject-introspection,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "keybinder";
-  version = "0.3.1";
-
-  src = fetchFromGitHub {
-    owner = "engla";
-    repo = "keybinder";
-    rev = "v${version}";
-    sha256 = "sha256-elL6DZtzCwAtoyGZYP0jAma6tHPks2KAtrziWtBENGU=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    autoconf
-    automake
-    gobject-introspection
-  ];
-
-  buildInputs = [
-    libtool
-    gnome-common
-    gtk-doc
-    gtk2
-    lua
-  ];
-
-  configureFlags = [ "--disable-python" ];
-
-  preConfigure = ''
-    ./autogen.sh --prefix="$out" $configureFlags
-  '';
-
-  meta = {
-    description = "Library for registering global key bindings";
-    longDescription = ''
-      keybinder is a library for registering global keyboard shortcuts.
-      Keybinder works with GTK-based applications using the X Window System.
-
-      The library contains:
-
-      * A C library, ``libkeybinder``
-      * Gobject-Introspection (gir)  generated bindings
-      * Lua bindings, ``lua-keybinder``
-    '';
-    homepage = "https://github.com/engla/keybinder/";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.bjornfor ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5bc82192bba4..621eac15c0e0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7118,10 +7118,6 @@ with pkgs;
 
   json2yaml = haskell.lib.compose.justStaticExecutables haskellPackages.json2yaml;
 
-  keybinder = callPackage ../development/libraries/keybinder {
-    lua = lua5_1;
-  };
-
   keybinder3 = callPackage ../development/libraries/keybinder3 {
     gtk3 = if stdenv.hostPlatform.isDarwin then gtk3-x11 else gtk3;
   };
