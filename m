From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] simpledbus: rename from simpleDBus
Date: Thu, 12 Feb 2026 04:17:49 +0000
Message-ID: <489658.patch.2f10c26840c6@nixpkgs.nixlore.dev>
In-Reply-To: <489658@nixpkgs.nixlore.dev>
References: <489658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489658/commits/2f10c26840c6fac43ef729ad04239bbbe9c07ac4
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rename to lowercase to fit package naming conventions
---
 pkgs/by-name/si/simpleDBus/package.nix | 47 --------------------------
 pkgs/by-name/si/simpledbus/package.nix | 47 ++++++++++++++++++++++++++
 pkgs/by-name/zm/zmkBATx/package.nix    |  4 +--
 pkgs/top-level/aliases.nix             |  1 +
 4 files changed, 50 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/by-name/si/simpleDBus/package.nix
 create mode 100644 pkgs/by-name/si/simpledbus/package.nix

diff --git a/pkgs/by-name/si/simpleDBus/package.nix b/pkgs/by-name/si/simpleDBus/package.nix
deleted file mode 100644
index 672b85ee54c9..000000000000
--- a/pkgs/by-name/si/simpleDBus/package.nix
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
-  pname = "simpleDBus";
-
-  version = "0.10.4";
-
-  src = fetchFromGitHub {
-    owner = "OpenBluetoothToolbox";
-    repo = "SimpleBLE";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-KNSrw+NhfHRuvDwkWpWTSnP6LWoSVWAa33fVikb60A8=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  sourceRoot = "${finalAttrs.src.name}/simpledbus";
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
-    description = "C++ wrapper for libdbus-1";
-    homepage = "https://github.com/OpenBluetoothToolbox/SimpleBLE";
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ aciceri ];
-  };
-})
diff --git a/pkgs/by-name/si/simpledbus/package.nix b/pkgs/by-name/si/simpledbus/package.nix
new file mode 100644
index 000000000000..b86db86660d5
--- /dev/null
+++ b/pkgs/by-name/si/simpledbus/package.nix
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
+  pname = "simpledbus";
+
+  version = "0.10.4";
+
+  src = fetchFromGitHub {
+    owner = "OpenBluetoothToolbox";
+    repo = "SimpleBLE";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-KNSrw+NhfHRuvDwkWpWTSnP6LWoSVWAa33fVikb60A8=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  sourceRoot = "${finalAttrs.src.name}/simpledbus";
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
+    description = "C++ wrapper for libdbus-1";
+    homepage = "https://github.com/OpenBluetoothToolbox/SimpleBLE";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ aciceri ];
+  };
+})
diff --git a/pkgs/by-name/zm/zmkBATx/package.nix b/pkgs/by-name/zm/zmkBATx/package.nix
index dbd2bc288d25..d600789f71b9 100644
--- a/pkgs/by-name/zm/zmkBATx/package.nix
+++ b/pkgs/by-name/zm/zmkBATx/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   dbus,
   simpleBluez,
-  simpleDBus,
+  simpledbus,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "zmkBATx";
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtconnectivity
     dbus.lib
     simpleBluez
-    simpleDBus
+    simpledbus
   ];
 
   postPatch = ''
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8823598b6f53..935c0bfcb50e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1702,6 +1702,7 @@ mapAliases {
   siduck76-st = throw "'siduck76-st' has been renamed to/replaced by 'st-snazzy'"; # Converted to throw 2025-10-27
   sierra-breeze-enhanced = throw "'sierra-breeze-enhanced' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   signal-desktop-source = throw "'signal-desktop-source' has been renamed to/replaced by 'signal-desktop'"; # Converted to throw 2025-10-27
+  simpleDBus = warnAlias "'simpleDBus' has been renamed to 'simpledbus'" simpledbus; # Added 2026-02-12
   simplesamlphp = throw "'simplesamlphp' was removed because it was unmaintained in nixpkgs"; # Added 2025-10-17
   sioclient = throw "'sioclient' has been removed as it is no longer used by freedv, and doesn't build with newer asio"; # Added 2025-12-03
   siproxd = throw "'siproxd' has been removed as it was unmaintained and incompatible with newer libosip versions"; # Added 2025-05-18
