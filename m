From: "Johannes Fleck" <jfleck@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] artisan: 4.2.0 -> 5.0.0
Date: Sun, 08 Nov 2026 14:50:28 +0000
Message-ID: <584965.patch.6ff3f7011f7e@nixpkgs.nixlore.dev>
In-Reply-To: <584965@nixpkgs.nixlore.dev>
References: <584965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584965/commits/6ff3f7011f7eee501a2e3b0702872acd44cc4e11
X-GitHub-Login: Bohreromir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/artisan/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/artisan/package.nix b/pkgs/by-name/ar/artisan/package.nix
index 548a0393b39b..4ce2b76ebf1d 100644
--- a/pkgs/by-name/ar/artisan/package.nix
+++ b/pkgs/by-name/ar/artisan/package.nix
@@ -6,12 +6,14 @@
 }:
 appimageTools.wrapType2 (finalAttrs: {
   pname = "artisan";
-  version = "4.2.0";
+  version = "5.0.0";
   src = fetchurl {
     url = "https://github.com/artisan-roaster-scope/artisan/releases/download/v${finalAttrs.version}/${finalAttrs.pname}-linux-${finalAttrs.version}.AppImage";
-    hash = "sha256-4vhdx97Y8ntj4HU2T/pHq/ZgioeY0yi+ydVcDFrHRrQ=";
+    hash = "sha256-mgnviWpJG0f3GeRTGnHNjPoddYL7VaKbYuHxzvMPEic=";
   };
 
+  extraPkgs = pkgs: [ pkgs.libgpg-error ];
+
   extraInstallCommands = ''
     install -m 444 -D ${finalAttrs.contents}/org.artisan_scope.artisan.desktop $out/share/applications/org.artisan_scope.artisan.desktop
     install -m 444 -D ${finalAttrs.contents}/artisan.png $out/share/applications/artisan.png
