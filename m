From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.qt6ct: 0.10 -> 0.11
Date: Sun, 28 Sep 2025 17:57:43 +0000
Message-ID: <446953.patch.8e889daad3d1@nixpkgs.nixlore.dev>
In-Reply-To: <446953@nixpkgs.nixlore.dev>
References: <446953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446953/commits/8e889daad3d157c398c73c684cc0cc2b31d69013
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes https://github.com/NixOS/nixpkgs/pull/446803

Upstream now supports setting PLUGINDIR as a CMake option, removing the
need to patch CMakeLists.txt for our package.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/tools/misc/qt6ct/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/qt6ct/default.nix b/pkgs/tools/misc/qt6ct/default.nix
index 5fb7301afd4e..25c2b67ddb63 100644
--- a/pkgs/tools/misc/qt6ct/default.nix
+++ b/pkgs/tools/misc/qt6ct/default.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qt6ct";
-  version = "0.10";
+  version = "0.11";
 
   src = fetchFromGitLab {
     domain = "www.opencode.net";
     owner = "trialuser";
     repo = "qt6ct";
     tag = finalAttrs.version;
-    hash = "sha256-o2k/b4AGiblS1CkNInqNrlpM1Y7pydIJzEVgVd3ao50=";
+    hash = "sha256-aQmqLpM0vogMsYaDS9OeKVI3N53uY4NBC4FF10hK8Uw=";
   };
 
   nativeBuildInputs = [
@@ -34,10 +34,9 @@ stdenv.mkDerivation (finalAttrs: {
     qtwayland
   ];
 
-  postPatch = ''
-    substituteInPlace src/qt6ct-qtplugin/CMakeLists.txt src/qt6ct-style/CMakeLists.txt \
-      --replace-fail "\''${PLUGINDIR}" "$out/${qtbase.qtPluginPrefix}"
-  '';
+  cmakeFlags = [
+    (lib.cmakeFeature "PLUGINDIR" "$out/${qtbase.qtPluginPrefix}")
+  ];
 
   meta = {
     description = "Qt6 Configuration Tool";
