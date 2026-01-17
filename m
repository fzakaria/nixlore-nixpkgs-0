From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/32] keybinder3: move to pkgs/by-name
Date: Sat, 17 Jan 2026 00:06:26 +0000
Message-ID: <480855.patch.1ce9f2340c9d@nixpkgs.nixlore.dev>
In-Reply-To: <480855@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855/commits/1ce9f2340c9d521f6081975b35d7911d91bd2971
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/ke/keybinder3/package.nix        | 62 +++++++++++++++++++
 .../libraries/keybinder3/default.nix          | 60 ------------------
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 62 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/by-name/ke/keybinder3/package.nix
 delete mode 100644 pkgs/development/libraries/keybinder3/default.nix

diff --git a/pkgs/by-name/ke/keybinder3/package.nix b/pkgs/by-name/ke/keybinder3/package.nix
new file mode 100644
index 000000000000..7399f3dc0568
--- /dev/null
+++ b/pkgs/by-name/ke/keybinder3/package.nix
@@ -0,0 +1,62 @@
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
+  gtk3,
+  gtk3-x11,
+  gtk3' ? (if stdenv.hostPlatform.isDarwin then gtk3-x11 else gtk3),
+  libX11,
+  libXext,
+  libXrender,
+  gobject-introspection,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "keybinder3";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "kupferlauncher";
+    repo = "keybinder";
+    rev = "keybinder-3.0-v${version}";
+    sha256 = "196ibn86j54fywfwwgyh89i9wygm4vh7ls19fn20vrnm6ijlzh9r";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    autoconf
+    automake
+    libtool
+    pkg-config
+    gnome-common
+    gtk-doc
+    gobject-introspection
+  ];
+  buildInputs = [
+    gtk3'
+    libX11
+    libXext
+    libXrender
+  ];
+
+  preConfigure = ''
+    # NOCONFIGURE fixes 'If you meant to cross compile, use `--host'.'
+    NOCONFIGURE=1 ./autogen.sh --prefix="$out"
+    substituteInPlace ./configure \
+      --replace "dummy pkg-config" 'dummy ''${ac_tool_prefix}pkg-config'
+  '';
+
+  meta = {
+    description = "Library for registering global key bindings";
+    homepage = "https://github.com/kupferlauncher/keybinder/";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/libraries/keybinder3/default.nix b/pkgs/development/libraries/keybinder3/default.nix
deleted file mode 100644
index c1d19455c597..000000000000
--- a/pkgs/development/libraries/keybinder3/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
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
-  gtk3,
-  libX11,
-  libXext,
-  libXrender,
-  gobject-introspection,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "keybinder3";
-  version = "0.3.2";
-
-  src = fetchFromGitHub {
-    owner = "kupferlauncher";
-    repo = "keybinder";
-    rev = "keybinder-3.0-v${version}";
-    sha256 = "196ibn86j54fywfwwgyh89i9wygm4vh7ls19fn20vrnm6ijlzh9r";
-  };
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    autoconf
-    automake
-    libtool
-    pkg-config
-    gnome-common
-    gtk-doc
-    gobject-introspection
-  ];
-  buildInputs = [
-    gtk3
-    libX11
-    libXext
-    libXrender
-  ];
-
-  preConfigure = ''
-    # NOCONFIGURE fixes 'If you meant to cross compile, use `--host'.'
-    NOCONFIGURE=1 ./autogen.sh --prefix="$out"
-    substituteInPlace ./configure \
-      --replace "dummy pkg-config" 'dummy ''${ac_tool_prefix}pkg-config'
-  '';
-
-  meta = {
-    description = "Library for registering global key bindings";
-    homepage = "https://github.com/kupferlauncher/keybinder/";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.unix;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 621eac15c0e0..1069222a6157 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7118,10 +7118,6 @@ with pkgs;
 
   json2yaml = haskell.lib.compose.justStaticExecutables haskellPackages.json2yaml;
 
-  keybinder3 = callPackage ../development/libraries/keybinder3 {
-    gtk3 = if stdenv.hostPlatform.isDarwin then gtk3-x11 else gtk3;
-  };
-
   libkrb5 = krb5; # TODO(de11n) Try to make krb5 reuse libkrb5 as a dependency
 
   l-smash = callPackage ../development/libraries/l-smash {
