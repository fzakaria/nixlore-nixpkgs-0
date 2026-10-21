From: "tincotema" <tincotema@tincotema.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.quango: 3.3.8 -> 3.4.2
Date: Wed, 21 Oct 2026 14:22:01 +0000
Message-ID: <576862.patch.9d4e3741d8d3@nixpkgs.nixlore.dev>
In-Reply-To: <576862@nixpkgs.nixlore.dev>
References: <576862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576862/commits/9d4e3741d8d3d81f0ac6e33ba70d024c3911fb85
X-GitHub-Login: tincotema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install the upstream desktop file and icon. 3.4.2 fixes the Icon= entry
and sets the Qt desktop file name, so the Wayland app_id is "quango".

Assisted-by: Claude Code:claude-opus-5-5
---
 pkgs/development/python-modules/quango/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/quango/default.nix b/pkgs/development/python-modules/quango/default.nix
index eb64439d8821..6da560f893d7 100644
--- a/pkgs/development/python-modules/quango/default.nix
+++ b/pkgs/development/python-modules/quango/default.nix
@@ -14,13 +14,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "quango";
-  version = "3.3.8";
+  version = "3.4.2";
   pyproject = true;
 
   src = fetchgit {
     url = "https://forge.frm2.tum.de/review/frm2/tango/apps/quango";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-0txeDVX8ohtZFoIm/5rAmdCz3JyNFIXr0X3E/1GN0G4=";
+    hash = "sha256-eMOc6fdWkAmGGpxq7mk8KmpcXOXXQ6H2nS8ldKkT2Uo=";
   };
 
   build-system = [
@@ -41,6 +41,11 @@ buildPythonPackage (finalAttrs: {
     qt5.wrapQtAppsHook
   ];
 
+  postInstall = ''
+    install -Dm644 etc/quango.desktop -t $out/share/applications
+    install -Dm644 res/appicon.svg $out/share/icons/hicolor/scalable/apps/quango.svg
+  '';
+
   # wrapQTAppsHook seems to not find the python script.
   # Thus the manual preFixup step
   # https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/qt.section.md
