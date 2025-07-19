From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] budgie-media-player-applet: 1.1.1 -> 1.2.0
Date: Sat, 19 Jul 2025 04:25:02 +0000
Message-ID: <426575.patch.c53fc01441b5@nixpkgs.nixlore.dev>
In-Reply-To: <426575@nixpkgs.nixlore.dev>
References: <426575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426575/commits/c53fc01441b50679f1f555de9ffe98d130cce447
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/zalesyc/budgie-media-player-applet/compare/v1.1.1...v1.2.0
---
 .../bu/budgie-media-player-applet/package.nix        | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/budgie-media-player-applet/package.nix b/pkgs/by-name/bu/budgie-media-player-applet/package.nix
index 4f8c0a67a321..b0228b8c9ae4 100644
--- a/pkgs/by-name/bu/budgie-media-player-applet/package.nix
+++ b/pkgs/by-name/bu/budgie-media-player-applet/package.nix
@@ -8,17 +8,18 @@
   ninja,
   nix-update-script,
   python3Packages,
+  xfce,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "budgie-media-player-applet";
-  version = "1.1.1";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "zalesyc";
     repo = "budgie-media-player-applet";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wmtO4Djs1xXBjimAEV6pvPo7zxDM+XQIOi/WOPRieQ8=";
+    hash = "sha256-FTc/cl4qjVYx45SuZPizOGC09JERIuifCo86+Tqu5hk=";
   };
 
   strictDeps = true;
@@ -31,6 +32,13 @@ stdenv.mkDerivation (finalAttrs: {
     python3Packages.wrapPython
   ];
 
+  # To be passed to budgie-desktop-with-plugins.
+  buildInputs = [
+    glib
+    gtk3
+    xfce.libxfce4windowing
+  ];
+
   pythonPath = with python3Packages; [
     requests
   ];
