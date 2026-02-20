From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osmscout-server: migrate to by-name
Date: Fri, 20 Feb 2026 18:23:14 +0000
Message-ID: <492542.patch.e7d1b8649618@nixpkgs.nixlore.dev>
In-Reply-To: <492542@nixpkgs.nixlore.dev>
References: <492542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492542/commits/e7d1b8649618d29603105c5e77137a234d82d865
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/osmscout-server/default.nix          | 80 ------------------
 pkgs/by-name/os/osmscout-server/package.nix   | 81 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  8 --
 3 files changed, 81 insertions(+), 88 deletions(-)
 delete mode 100644 pkgs/applications/misc/osmscout-server/default.nix
 create mode 100644 pkgs/by-name/os/osmscout-server/package.nix

diff --git a/pkgs/applications/misc/osmscout-server/default.nix b/pkgs/applications/misc/osmscout-server/default.nix
deleted file mode 100644
index 00719698e9b8..000000000000
--- a/pkgs/applications/misc/osmscout-server/default.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  qmake,
-  qttools,
-  wrapQtAppsHook,
-  boost,
-  kirigami2,
-  kyotocabinet,
-  libmicrohttpd,
-  libosmscout,
-  libpostal,
-  marisa,
-  osrm-backend,
-  protobuf,
-  qtquickcontrols2,
-  qtlocation,
-  sqlite,
-  valhalla,
-}:
-
-let
-  date = fetchFromGitHub {
-    owner = "HowardHinnant";
-    repo = "date";
-    rev = "a45ea7c17b4a7f320e199b71436074bd624c9e15";
-    hash = "sha256-Mq7Yd+y8M3JNG9BEScwVEmxGWYEy6gaNNSlTGgR9LB4=";
-  };
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "osmscout-server";
-  version = "3.1.5";
-
-  src = fetchFromGitHub {
-    owner = "rinigus";
-    repo = "osmscout-server";
-    tag = finalAttrs.version;
-    hash = "sha256-gmAHX7Gt2oAvTSTCypAjzI5a9TWOPDAYAMD1i1fJVUY=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    qmake
-    pkg-config
-    qttools
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    kirigami2
-    qtquickcontrols2
-    qtlocation
-    valhalla
-    libosmscout
-    osrm-backend
-    libmicrohttpd
-    libpostal
-    sqlite
-    marisa
-    kyotocabinet
-    boost
-    protobuf
-    date
-  ];
-
-  qmakeFlags = [
-    "SCOUT_FLAVOR=kirigami" # Choose to build the kirigami UI variant
-    "CONFIG+=disable_mapnik" # Disable the optional mapnik backend
-  ];
-
-  meta = {
-    description = "Maps server providing tiles, geocoder, and router";
-    homepage = "https://github.com/rinigus/osmscout-server";
-    license = lib.licenses.gpl3Only;
-    maintainers = [ lib.maintainers.Thra11 ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/os/osmscout-server/package.nix b/pkgs/by-name/os/osmscout-server/package.nix
new file mode 100644
index 000000000000..abef0c0d53df
--- /dev/null
+++ b/pkgs/by-name/os/osmscout-server/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  boost,
+  libsForQt5,
+  kyotocabinet,
+  libmicrohttpd,
+  libosmscout,
+  libpostal,
+  marisa,
+  osrm-backend,
+  protobuf_21,
+  sqlite,
+  valhalla,
+  abseil-cpp_202103,
+}:
+
+let
+  date = fetchFromGitHub {
+    owner = "HowardHinnant";
+    repo = "date";
+    rev = "a45ea7c17b4a7f320e199b71436074bd624c9e15";
+    hash = "sha256-Mq7Yd+y8M3JNG9BEScwVEmxGWYEy6gaNNSlTGgR9LB4=";
+  };
+  protobuf' = protobuf_21.override {
+    abseil-cpp = abseil-cpp_202103.override {
+      cxxStandard = "17";
+    };
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "osmscout-server";
+  version = "3.1.5";
+
+  src = fetchFromGitHub {
+    owner = "rinigus";
+    repo = "osmscout-server";
+    tag = finalAttrs.version;
+    hash = "sha256-gmAHX7Gt2oAvTSTCypAjzI5a9TWOPDAYAMD1i1fJVUY=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    libsForQt5.qmake
+    pkg-config
+    libsForQt5.qttools
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libsForQt5.kirigami2
+    libsForQt5.qtquickcontrols2
+    libsForQt5.qtlocation
+    valhalla
+    libosmscout
+    osrm-backend
+    libmicrohttpd
+    libpostal
+    sqlite
+    marisa
+    kyotocabinet
+    boost
+    protobuf'
+    date
+  ];
+
+  qmakeFlags = [
+    "SCOUT_FLAVOR=kirigami" # Choose to build the kirigami UI variant
+    "CONFIG+=disable_mapnik" # Disable the optional mapnik backend
+  ];
+
+  meta = {
+    description = "Maps server providing tiles, geocoder, and router";
+    homepage = "https://github.com/rinigus/osmscout-server";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.Thra11 ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c710b9473bd4..4c8dbd3b5ff0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10545,14 +10545,6 @@ with pkgs;
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
 
-  osmscout-server = libsForQt5.callPackage ../applications/misc/osmscout-server {
-    protobuf = protobuf_21.override {
-      abseil-cpp = abseil-cpp_202103.override {
-        cxxStandard = "17";
-      };
-    };
-  };
-
   pantalaimon = callPackage ../applications/networking/instant-messengers/pantalaimon { };
 
   pantalaimon-headless = callPackage ../applications/networking/instant-messengers/pantalaimon {
