From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lgogdownloader: 3.18 -> 3.19
Date: Mon, 14 Sep 2026 02:18:59 +0000
Message-ID: <563063.patch.670bb2dcc723@nixpkgs.nixlore.dev>
In-Reply-To: <563063@nixpkgs.nixlore.dev>
References: <563063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563063/commits/670bb2dcc72367d7b08384e161d39159c542f8f8
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lg/lgogdownloader/package.nix | 44 ++++++----------------
 1 file changed, 12 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/lg/lgogdownloader/package.nix b/pkgs/by-name/lg/lgogdownloader/package.nix
index 1a943a1e1d67..8fe541633b32 100644
--- a/pkgs/by-name/lg/lgogdownloader/package.nix
+++ b/pkgs/by-name/lg/lgogdownloader/package.nix
@@ -2,65 +2,45 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  boost,
   cmake,
   pkg-config,
   curl,
-  boost,
-  liboauth,
+  html-tidy,
   jsoncpp,
-  htmlcxx,
+  ninja,
+  pkg-config,
   rhash,
   tinyxml-2,
-  help2man,
-  html-tidy,
-  qt6,
-  testers,
-
-  enableGui ? false,
+  zlib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lgogdownloader";
-  version = "3.18";
+  version = "3.19";
 
   src = fetchFromGitHub {
     owner = "Sude-";
     repo = "lgogdownloader";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dVEV2smZxB6+Utm9FApiFydAS3hLm4y9YZja1B/PiEk=";
+    hash = "sha256-4JHV2m5zSekWYpO0j3weH5hiG/kmciDF4Jby46ykxCI=";
   };
 
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "set_property(TARGET \''${PROJECT_NAME} PROPERTY CXX_STANDARD 11)" "set_property(TARGET \''${PROJECT_NAME} PROPERTY CXX_STANDARD 17)"
-  '';
-
   nativeBuildInputs = [
     cmake
+    ninja
     pkg-config
-    help2man
-    html-tidy
-  ]
-  ++ lib.optional enableGui qt6.wrapQtAppsHook;
+  ];
 
   buildInputs = [
     boost
     curl
-    htmlcxx
+    html-tidy
     jsoncpp
     liboauth
     rhash
     tinyxml-2
-  ]
-  ++ lib.optionals enableGui [
-    qt6.qtbase
-    qt6.qtwebengine
-  ];
-
-  cmakeFlags = [
-    (lib.cmakeBool "USE_QT_GUI" enableGui)
-    (lib.cmakeFeature "CMAKE_CXX_STANDARD" "17")
-    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-DJSONCPP_HAS_STRING_VIEW=1")
+    zlib
   ];
 
   passthru.tests = {
@@ -68,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    description = "Unofficial downloader to GOG.com for Linux users. It uses the same API as the official GOGDownloader";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "lgogdownloader";
     homepage = "https://github.com/Sude-/lgogdownloader";
     license = lib.licenses.wtfpl;
