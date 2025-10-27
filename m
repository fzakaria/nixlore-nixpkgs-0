From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6Packages.maplibre-native-qt: fix build with Qt 6.10
Date: Mon, 27 Oct 2025 18:40:38 +0000
Message-ID: <456271.patch.ad185452bcea@nixpkgs.nixlore.dev>
In-Reply-To: <456271@nixpkgs.nixlore.dev>
References: <456271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456271/commits/ad185452bceae94fbaf356cda44f462aaef33685
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: aware70 <7832566+aware70@users.noreply.github.com>
---
 .../libraries/maplibre-native-qt/default.nix         | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/libraries/maplibre-native-qt/default.nix b/pkgs/development/libraries/maplibre-native-qt/default.nix
index 89230500a68f..3784356e6a2a 100644
--- a/pkgs/development/libraries/maplibre-native-qt/default.nix
+++ b/pkgs/development/libraries/maplibre-native-qt/default.nix
@@ -18,10 +18,22 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  postPatch = lib.optionals (lib.versionAtLeast qtlocation.version "6.10") ''
+    # fix build with Qt 6.10
+    # included in https://github.com/maplibre/maplibre-native-qt/pull/216
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'find_package(Qt''${QT_VERSION_MAJOR} COMPONENTS Location REQUIRED)' \
+                     'find_package(Qt''${QT_VERSION_MAJOR} COMPONENTS Location LocationPrivate REQUIRED)'
+  '';
+
   nativeBuildInputs = [
     cmake
   ];
 
+  env.CXXFLAGS = toString [
+    "-DQT_NO_USE_NODISCARD_FILE_OPEN"
+  ];
+
   buildInputs = [
     qtlocation
   ];
