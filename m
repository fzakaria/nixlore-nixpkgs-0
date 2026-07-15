From: "Jonathan Dexter" <jonathan.dexter@monkeyjumplabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickup: 3.5.185 -> 3.5.230
Date: Wed, 15 Jul 2026 18:40:19 +0000
Message-ID: <542323.patch.0a12a06f7089@nixpkgs.nixlore.dev>
In-Reply-To: <542323@nixpkgs.nixlore.dev>
References: <542323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542323/commits/0a12a06f7089326f1d63f094afc1e02f9fe7fb10
X-GitHub-Login: jrwdexter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 4.8)
---
 pkgs/by-name/cl/clickup/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cl/clickup/package.nix b/pkgs/by-name/cl/clickup/package.nix
index 6f77e0149a61..1b7ad28b2067 100644
--- a/pkgs/by-name/cl/clickup/package.nix
+++ b/pkgs/by-name/cl/clickup/package.nix
@@ -10,12 +10,12 @@
 }:
 let
   pname = "clickup";
-  version = "3.5.185";
+  version = "3.5.230";
 
   src = fetchurl {
     # Using archive.org because the website doesn't store older versions of the software.
-    url = "https://web.archive.org/web/20260323060753/https://desktop.clickup.com/linux";
-    hash = "sha256-szPbhY1vsEG0Zq4TD2I9qVTa4wAUYfoVA2O2xP4HGeE=";
+    url = "https://web.archive.org/web/20260715180901/https://desktop.clickup.com/linux";
+    hash = "sha256-9d4d/9FP158jHJE6xRCSaxL6kPxYLNad51UNl7RVlCs=";
   };
 
   appimage = appimageTools.wrapType2 {
@@ -47,7 +47,7 @@ stdenvNoCC.mkDerivation {
     install -m 444 -D ${appimageContents}/desktop.desktop $out/share/applications/clickup.desktop
 
     substituteInPlace $out/share/applications/clickup.desktop \
-      --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=clickup' \
+      --replace-fail 'Exec=AppRun %U' 'Exec=clickup' \
       --replace-fail 'Icon=desktop' 'Icon=clickup'
 
     wrapProgram $out/bin/${pname} \
