From: "structix" <janek@schoff.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fokus: 2.3.3 -> 3.1.3
Date: Wed, 29 Jul 2026 13:39:28 +0000
Message-ID: <547091.patch.32b7ae9fbc6f@nixpkgs.nixlore.dev>
In-Reply-To: <547091@nixpkgs.nixlore.dev>
References: <547091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547091/commits/32b7ae9fbc6fc515b814e6edc17b57cf9b3a99e2
X-GitHub-Login: STRUCTiX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fokus/package.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fo/fokus/package.nix b/pkgs/by-name/fo/fokus/package.nix
index 0ac85516f8a5..4871cbab47d8 100644
--- a/pkgs/by-name/fo/fokus/package.nix
+++ b/pkgs/by-name/fo/fokus/package.nix
@@ -3,27 +3,30 @@
   stdenv,
   fetchFromGitLab,
   kdePackages,
-  nix-update-script,
+  gitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fokus";
-  version = "2.3.3";
+  version = "3.1.3";
 
   src = fetchFromGitLab {
     owner = "divinae";
     repo = "focus-plasmoid";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-S/0hAAt9zzj8pP5juFDvT0Z2B+GKpFnBsIVdJjSEakI=";
+    hash = "sha256-FQH2d1w0QjCkneLN8ZRTUfLb//+tbRo21U8379kxgoI=";
   };
 
   dontWrapQtApps = true;
 
+  # No build is needed, as this is a plasmoid with QML files only.
+  dontBuild = true;
+
   postPatch = ''
     substituteInPlace package/contents/config/main.xml package/contents/ui/configNotifications.qml \
          --replace-fail "/usr/share/sounds" "${kdePackages.ocean-sound-theme}/share/sounds"
 
-    substituteInPlace package/contents/ui/configNotifications.qml package/contents/ui/configScripts.qml package/contents/ui/main.qml package/contents/ui/NotificationManager.qml \
+    substituteInPlace package/contents/ui/Sfx.qml \
          --replace-fail 'import QtMultimedia' 'import "file://${kdePackages.qtmultimedia}/lib/qt-6/qml/QtMultimedia"'
   '';
 
@@ -36,11 +39,16 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script { };
+  # nix-update-script would stick on v2.3.3 as this is the only Gitlab Release upstream. Releases are marked with Git tags.
+  passthru.updateScript = gitUpdater {
+    url = "https://gitlab.com/divinae/focus-plasmoid.git";
+    rev-prefix = "v";
+  };
 
   meta = {
     description = "Simple pomodoro KDE Plasma plasmoid";
     homepage = "https://gitlab.com/divinae/focus-plasmoid";
+    changelog = "https://gitlab.com/divinae/focus-plasmoid/-/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ structix ];
     platforms = lib.platforms.linux;
