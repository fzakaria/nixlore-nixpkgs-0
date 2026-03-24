From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doomrunner: 1.9.1 -> 1.9.2
Date: Tue, 24 Mar 2026 11:28:37 +0000
Message-ID: <503009.patch.ddd32c6f0d0e@nixpkgs.nixlore.dev>
In-Reply-To: <503009@nixpkgs.nixlore.dev>
References: <503009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503009/commits/ddd32c6f0d0eaeec6e3dbf6cd74f1084b131f332
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doomrunner/package.nix | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/do/doomrunner/package.nix b/pkgs/by-name/do/doomrunner/package.nix
index a7609c649116..862133accdd6 100644
--- a/pkgs/by-name/do/doomrunner/package.nix
+++ b/pkgs/by-name/do/doomrunner/package.nix
@@ -1,27 +1,31 @@
 {
   lib,
   stdenv,
-  kdePackages,
+  qt6,
+  minizip,
   fetchFromGitHub,
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "doomrunner";
-  version = "1.9.1";
+  version = "1.9.2";
 
   src = fetchFromGitHub {
     owner = "Youda008";
     repo = "DoomRunner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-N5kj2Z3QW29kOw2khET6Z4E9nFBBjNTgKw2xbCQrWKY=";
+    hash = "sha256-YkLW3og51e2sydWUiMDr2DOr1uHxzv4Z3rr/WRys5bY=";
   };
 
-  buildInputs = [ kdePackages.qtbase ];
+  buildInputs = [
+    minizip
+    qt6.qtbase
+  ];
 
   nativeBuildInputs = [
-    kdePackages.qmake
-    kdePackages.wrapQtAppsHook
+    qt6.qmake
+    qt6.wrapQtAppsHook
   ];
 
   makeFlags = [
@@ -46,12 +50,12 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
+    changelog = "https://github.com/Youda008/DoomRunner/blob/${finalAttrs.src.rev}/changelog.txt";
     description = "Preset-oriented graphical launcher of various ported Doom engines";
-    mainProgram = "DoomRunner";
     homepage = "https://github.com/Youda008/DoomRunner";
-    changelog = "https://github.com/Youda008/DoomRunner/blob/${finalAttrs.src.rev}/changelog.txt";
     license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.all;
+    mainProgram = "DoomRunner";
     maintainers = with lib.maintainers; [ keenanweaver ];
+    platforms = lib.platforms.all;
   };
 })
