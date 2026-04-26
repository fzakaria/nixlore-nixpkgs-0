From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psi-plus: migrate to qt6, drop 'webkit' chat backend
Date: Sun, 26 Apr 2026 15:49:02 +0000
Message-ID: <513724.patch.35904c4c42c9@nixpkgs.nixlore.dev>
In-Reply-To: <513724@nixpkgs.nixlore.dev>
References: <513724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513724/commits/35904c4c42c90854cbbdf6882ab900a9082e2613
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/psi-plus/default.nix   | 22 +++++++++++--------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
index 8c36016dbd47..a9d04faf3ee6 100644
--- a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
+++ b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
@@ -7,10 +7,9 @@
   qtbase,
   qtmultimedia,
   qtimageformats,
-  qtx11extras,
   qttools,
   libidn,
-  qca-qt5,
+  qca,
   libxscrnsaver,
   hunspell,
   libsecret,
@@ -20,7 +19,6 @@
   qtkeychain,
 
   chatType ? "basic", # See the assertion below for available options
-  qtwebkit,
   qtwebengine,
 
   enablePlugins ? true,
@@ -34,11 +32,16 @@
   gst_all_1,
   enablePsiMedia ? false,
   pkg-config,
+
+  # For tests
+  psi-plus,
 }:
 
+assert lib.assertMsg (lib.toLower chatType != "webkit")
+  "psi-plus: chatType = \"webkit\" was removed because qtwebkit had known vulns and has no Qt6 equivalent. Use chatType = \"webengine\" instead.";
+
 assert builtins.elem (lib.toLower chatType) [
   "basic" # Basic implementation, no web stuff involved
-  "webkit" # Legacy one, based on WebKit (see https://wiki.qt.io/Qt_WebKit)
   "webengine" # QtWebEngine (see https://wiki.qt.io/QtWebEngine)
 ];
 
@@ -59,6 +62,7 @@ stdenv.mkDerivation rec {
     "-DCHAT_TYPE=${chatType}"
     "-DENABLE_PLUGINS=${if enablePlugins then "ON" else "OFF"}"
     "-DBUILD_PSIMEDIA=${if enablePsiMedia then "ON" else "OFF"}"
+    "-DQT_DEFAULT_MAJOR_VERSION=6"
   ];
 
   nativeBuildInputs = [
@@ -74,9 +78,8 @@ stdenv.mkDerivation rec {
     qtbase
     qtmultimedia
     qtimageformats
-    qtx11extras
     libidn
-    qca-qt5
+    qca
     libxscrnsaver
     hunspell
     libsecret
@@ -95,9 +98,6 @@ stdenv.mkDerivation rec {
     libotr
     libomemo-c
   ]
-  ++ lib.optionals (chatType == "webkit") [
-    qtwebkit
-  ]
   ++ lib.optionals (chatType == "webengine") [
     qtwebengine
   ];
@@ -108,6 +108,10 @@ stdenv.mkDerivation rec {
     )
   '';
 
+  passthru.tests = {
+    webengine = psi-plus.override { chatType = "webengine"; };
+  };
+
   meta = {
     homepage = "https://psi-plus.com";
     description = "XMPP (Jabber) client based on Qt5";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ca575294d8bc..9bad7fd49ab7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10144,7 +10144,7 @@ with pkgs;
 
   psi = libsForQt5.callPackage ../applications/networking/instant-messengers/psi { };
 
-  psi-plus = libsForQt5.callPackage ../applications/networking/instant-messengers/psi-plus { };
+  psi-plus = qt6Packages.callPackage ../applications/networking/instant-messengers/psi-plus { };
 
   pulseview = libsForQt5.callPackage ../applications/science/electronics/pulseview { };
 
