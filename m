From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] simplebluez: rename from simpleBluez
Date: Wed, 04 Feb 2026 10:22:54 +0000
Message-ID: <486879.patch.a747d5bcdbae@nixpkgs.nixlore.dev>
In-Reply-To: <486879@nixpkgs.nixlore.dev>
References: <486879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486879/commits/a747d5bcdbaece5bc2383205e1814b47594c8586
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rename to lowercase to fit package naming conventions
---
 pkgs/by-name/si/simpleBluez/package.nix | 47 -------------------------
 pkgs/by-name/si/simplebluez/package.nix | 47 +++++++++++++++++++++++++
 pkgs/by-name/zm/zmkBATx/package.nix     |  6 ++--
 pkgs/top-level/aliases.nix              |  1 +
 4 files changed, 51 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/by-name/si/simpleBluez/package.nix
 create mode 100644 pkgs/by-name/si/simplebluez/package.nix

diff --git a/pkgs/by-name/si/simpleBluez/package.nix b/pkgs/by-name/si/simpleBluez/package.nix
deleted file mode 100644
index ce34edefc01e..000000000000
--- a/pkgs/by-name/si/simpleBluez/package.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  dbus,
-  fmt_9,
-  lib,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "simpleBluez";
-
-  version = "0.11.0";
-
-  src = fetchFromGitHub {
-    owner = "OpenBluetoothToolbox";
-    repo = "SimpleBLE";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-SWZdVWBC8udwkn195FdvsXSniMtzd8+WfnMsARLYSQ4=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  sourceRoot = "${finalAttrs.src.name}/simplebluez";
-
-  cmakeFlags = [ "-DLIBFMT_LOCAL_PATH=${fmt_9.src}" ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    dbus
-  ];
-
-  meta = {
-    description = "C++ abstraction layer for BlueZ over DBus";
-    homepage = "https://github.com/OpenBluetoothToolbox/SimpleBLE";
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ aciceri ];
-  };
-})
diff --git a/pkgs/by-name/si/simplebluez/package.nix b/pkgs/by-name/si/simplebluez/package.nix
new file mode 100644
index 000000000000..7d61526657de
--- /dev/null
+++ b/pkgs/by-name/si/simplebluez/package.nix
@@ -0,0 +1,47 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  dbus,
+  fmt_9,
+  lib,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "simplebluez";
+
+  version = "0.11.0";
+
+  src = fetchFromGitHub {
+    owner = "OpenBluetoothToolbox";
+    repo = "SimpleBLE";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-SWZdVWBC8udwkn195FdvsXSniMtzd8+WfnMsARLYSQ4=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  sourceRoot = "${finalAttrs.src.name}/simplebluez";
+
+  cmakeFlags = [ "-DLIBFMT_LOCAL_PATH=${fmt_9.src}" ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    dbus
+  ];
+
+  meta = {
+    description = "C++ abstraction layer for BlueZ over DBus";
+    homepage = "https://github.com/OpenBluetoothToolbox/SimpleBLE";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ aciceri ];
+  };
+})
diff --git a/pkgs/by-name/zm/zmkBATx/package.nix b/pkgs/by-name/zm/zmkBATx/package.nix
index c715bc24d0d5..449ce0c9ed78 100644
--- a/pkgs/by-name/zm/zmkBATx/package.nix
+++ b/pkgs/by-name/zm/zmkBATx/package.nix
@@ -5,12 +5,12 @@
   qt6,
   pkg-config,
   dbus,
-  simpleBluez,
+  simplebluez,
   simpledbus,
 }:
 let
   # zmkBATx is incompatible against the new ABI
-  simpleBluez' = simpleBluez.overrideAttrs rec {
+  simplebluez' = simplebluez.overrideAttrs rec {
     version = "0.7.3";
     src = fetchFromGitHub {
       owner = "OpenBluetoothToolbox";
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtconnectivity
     dbus.lib
     simpledbus
-    simpleBluez'
+    simplebluez'
   ];
 
   postPatch = ''
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 828c2207e76c..c428977c9628 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1726,6 +1726,7 @@ mapAliases {
   siduck76-st = throw "'siduck76-st' has been renamed to/replaced by 'st-snazzy'"; # Converted to throw 2025-10-27
   sierra-breeze-enhanced = throw "'sierra-breeze-enhanced' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   signal-desktop-source = throw "'signal-desktop-source' has been renamed to/replaced by 'signal-desktop'"; # Converted to throw 2025-10-27
+  simpleBluez = warnAlias "'simpleBluez' has been renamed to 'simplebluez'" simplebluez; # Added 2026-02-18
   simpleDBus = warnAlias "'simpleDBus' has been renamed to 'simpledbus'" simpledbus; # Added 2026-02-12
   simplesamlphp = throw "'simplesamlphp' was removed because it was unmaintained in nixpkgs"; # Added 2025-10-17
   simpleTpmPk11 = warnAlias "'simpleTpmPk11' has been renamed to 'simple-tpm-pk11'" simple-tpm-pk11; # Added 2026-02-12
