From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zmkbatx: rename from zmkBATx
Date: Thu, 12 Feb 2026 09:29:21 +0000
Message-ID: <489739.patch.6a29b8a57c1a@nixpkgs.nixlore.dev>
In-Reply-To: <489739@nixpkgs.nixlore.dev>
References: <489739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489739/commits/6a29b8a57c1ab26c4583cc9c484bb2770a94df1a
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rename to lowercase to fit package naming conventions
---
 pkgs/by-name/zm/zmkBATx/package.nix | 52 -----------------------------
 pkgs/by-name/zm/zmkbatx/package.nix | 51 ++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix          |  1 +
 3 files changed, 52 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/by-name/zm/zmkBATx/package.nix
 create mode 100644 pkgs/by-name/zm/zmkbatx/package.nix

diff --git a/pkgs/by-name/zm/zmkBATx/package.nix b/pkgs/by-name/zm/zmkBATx/package.nix
deleted file mode 100644
index dbd2bc288d25..000000000000
--- a/pkgs/by-name/zm/zmkBATx/package.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  stdenv,
-  fetchFromGitHub,
-  lib,
-  qt6,
-  pkg-config,
-  dbus,
-  simpleBluez,
-  simpleDBus,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "zmkBATx";
-
-  version = "1.0.1";
-
-  src = fetchFromGitHub {
-    owner = "mh4x0f";
-    repo = "zmkBATx";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-xbiwRHVTuaZDH3RZlMK2CpKBThtS8g6q5r3C+OccDZg=";
-  };
-
-  nativeBuildInputs = [
-    qt6.wrapQtAppsHook
-    pkg-config
-    qt6.qmake
-  ];
-
-  buildInputs = [
-    qt6.qtbase
-    qt6.qtconnectivity
-    dbus.lib
-    simpleBluez
-    simpleDBus
-  ];
-
-  postPatch = ''
-    substituteInPlace zmkBATx.pro --replace-fail "/usr/include/dbus-1.0" "${dbus.dev}/include/dbus-1.0"
-    substituteInPlace zmkBATx.pro --replace-fail "/usr/lib/x86_64-linux-gnu/dbus-1.0/include" "${dbus.lib}/lib/dbus-1.0/include"
-  '';
-
-  meta = {
-    description = "Battery monitoring for ZMK split keyboards";
-    longDescription = "Opensource tool for peripheral battery monitoring zmk split keyboard over BLE for linux.";
-    homepage = "https://github.com/mh4x0f/zmkBATx";
-    changelog = "https://github.com/mh4x0f/zmkBATx/releases/tag/${finalAttrs.src.rev}";
-    license = lib.licenses.mit;
-    mainProgram = "zmkbatx";
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ aciceri ];
-  };
-})
diff --git a/pkgs/by-name/zm/zmkbatx/package.nix b/pkgs/by-name/zm/zmkbatx/package.nix
new file mode 100644
index 000000000000..6154af8cc815
--- /dev/null
+++ b/pkgs/by-name/zm/zmkbatx/package.nix
@@ -0,0 +1,51 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  qt6,
+  pkg-config,
+  dbus,
+  simpleBluez,
+  simpleDBus,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zmkbatx";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "mh4x0f";
+    repo = "zmkBATx";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-xbiwRHVTuaZDH3RZlMK2CpKBThtS8g6q5r3C+OccDZg=";
+  };
+
+  nativeBuildInputs = [
+    qt6.wrapQtAppsHook
+    pkg-config
+    qt6.qmake
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtconnectivity
+    dbus.lib
+    simpleBluez
+    simpleDBus
+  ];
+
+  postPatch = ''
+    substituteInPlace zmkBATx.pro --replace-fail "/usr/include/dbus-1.0" "${dbus.dev}/include/dbus-1.0"
+    substituteInPlace zmkBATx.pro --replace-fail "/usr/lib/x86_64-linux-gnu/dbus-1.0/include" "${dbus.lib}/lib/dbus-1.0/include"
+  '';
+
+  meta = {
+    description = "Battery monitoring for ZMK split keyboards";
+    longDescription = "Opensource tool for peripheral battery monitoring zmk split keyboard over BLE for linux.";
+    homepage = "https://github.com/mh4x0f/zmkBATx";
+    changelog = "https://github.com/mh4x0f/zmkBATx/releases/tag/${finalAttrs.src.rev}";
+    license = lib.licenses.mit;
+    mainProgram = "zmkbatx";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ aciceri ];
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e710cbae31af..8bd864c72e1d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2374,6 +2374,7 @@ mapAliases {
   zigbee2mqtt_2 = zigbee2mqtt; # Added 2025-08-11
   zinc = throw "'zinc' has been renamed to/replaced by 'zincsearch'"; # Converted to throw 2025-10-27
   zint = throw "'zint' has been renamed to/replaced by 'zint-qt'"; # Converted to throw 2025-10-27
+  zmkBATx = warnAlias "'zmkBATx' has been renamed to 'zmkbatx'" zmkbatx; # Added 2026-02-12
   zombietrackergps = throw "'zombietrackergps' has been dropped, as it depends on KDE Gear 5 and is unmaintained"; # Added 2025-08-20
   zotero_7 = throw "'zotero_7' has been renamed to/replaced by 'zotero'"; # Added 2025-12-09
   zotify = throw "zotify has been removed due to lack of upstream maintenance"; # Added 2025-09-26
