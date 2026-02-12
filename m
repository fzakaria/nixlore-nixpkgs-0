From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simplebluez: rename from simpleBluez
Date: Thu, 12 Feb 2026 04:17:50 +0000
Message-ID: <489659.patch.54a830f1d965@nixpkgs.nixlore.dev>
In-Reply-To: <489659@nixpkgs.nixlore.dev>
References: <489659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489659/commits/54a830f1d9659063f74cc985742ebceffd33df34
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rename to lowercase to fit package naming conventions
---
 pkgs/by-name/si/simpleBluez/package.nix | 47 ------------------------
 pkgs/by-name/si/simplebluez/package.nix | 48 +++++++++++++++++++++++++
 pkgs/by-name/zm/zmkBATx/package.nix     |  4 +--
 pkgs/top-level/aliases.nix              |  1 +
 4 files changed, 51 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/by-name/si/simpleBluez/package.nix
 create mode 100644 pkgs/by-name/si/simplebluez/package.nix

diff --git a/pkgs/by-name/si/simpleBluez/package.nix b/pkgs/by-name/si/simpleBluez/package.nix
deleted file mode 100644
index 97ad1fe35b7d..000000000000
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
-  version = "0.7.3";
-
-  src = fetchFromGitHub {
-    owner = "OpenBluetoothToolbox";
-    repo = "SimpleBLE";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-CPBdPnBeQ0c3VjSX0Op6nCHF3w0MdXGULbk1aavr+LM=";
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
index 000000000000..8eacce24f62a
--- /dev/null
+++ b/pkgs/by-name/si/simplebluez/package.nix
@@ -0,0 +1,48 @@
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
+  # warning: updating to >=0.9.0 changes the license
+  version = "0.7.3";
+
+  src = fetchFromGitHub {
+    owner = "OpenBluetoothToolbox";
+    repo = "SimpleBLE";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-CPBdPnBeQ0c3VjSX0Op6nCHF3w0MdXGULbk1aavr+LM=";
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
index dbd2bc288d25..7bda4d5b2478 100644
--- a/pkgs/by-name/zm/zmkBATx/package.nix
+++ b/pkgs/by-name/zm/zmkBATx/package.nix
@@ -5,7 +5,7 @@
   qt6,
   pkg-config,
   dbus,
-  simpleBluez,
+  simplebluez,
   simpleDBus,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtbase
     qt6.qtconnectivity
     dbus.lib
-    simpleBluez
+    simplebluez
     simpleDBus
   ];
 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8823598b6f53..ed11cbea28f5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1702,6 +1702,7 @@ mapAliases {
   siduck76-st = throw "'siduck76-st' has been renamed to/replaced by 'st-snazzy'"; # Converted to throw 2025-10-27
   sierra-breeze-enhanced = throw "'sierra-breeze-enhanced' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   signal-desktop-source = throw "'signal-desktop-source' has been renamed to/replaced by 'signal-desktop'"; # Converted to throw 2025-10-27
+  simpleBluez = warnAlias "'simpleBluez' has been renamed to 'simplebluez'" simplebluez; # Added 2026-02-12
   simplesamlphp = throw "'simplesamlphp' was removed because it was unmaintained in nixpkgs"; # Added 2025-10-17
   sioclient = throw "'sioclient' has been removed as it is no longer used by freedv, and doesn't build with newer asio"; # Added 2025-12-03
   siproxd = throw "'siproxd' has been removed as it was unmaintained and incompatible with newer libosip versions"; # Added 2025-05-18
