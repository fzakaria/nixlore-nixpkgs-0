From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clickup: 3.5.185 -> 3.5.230
Date: Thu, 16 Jul 2026 14:56:38 +0000
Message-ID: <542610.patch.da09d5c84baa@nixpkgs.nixlore.dev>
In-Reply-To: <542610@nixpkgs.nixlore.dev>
References: <542610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542610/commits/da09d5c84baac50ec248e86e86db06985ca64f71
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickup/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cl/clickup/package.nix b/pkgs/by-name/cl/clickup/package.nix
index 372386773a2f..2ceecfb0ca45 100644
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
+    url = "https://web.archive.org/web/20260716144548/https://desktop.clickup.com/linux";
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
