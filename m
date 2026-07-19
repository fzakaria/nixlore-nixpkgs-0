From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] gnomeExtensions.unite: 84 -> 85
Date: Sun, 19 Jul 2026 17:39:13 +0000
Message-ID: <543561.patch.ae3ee2881e39@nixpkgs.nixlore.dev>
In-Reply-To: <543561@nixpkgs.nixlore.dev>
References: <543561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543561/commits/ae3ee2881e390709db33b12d2a7d62c9d9cbafe3
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/extensions/unite/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/unite/default.nix b/pkgs/desktops/gnome/extensions/unite/default.nix
index 03529846c871..b462010eb96c 100644
--- a/pkgs/desktops/gnome/extensions/unite/default.nix
+++ b/pkgs/desktops/gnome/extensions/unite/default.nix
@@ -1,21 +1,21 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   gnome-shell,
   fetchFromGitHub,
   xprop,
   glib,
 }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "gnome-shell-extension-unite";
-  version = "84";
+  version = "85";
 
   src = fetchFromGitHub {
     owner = "hardpixel";
     repo = "unite-shell";
-    rev = "v${version}";
-    hash = "sha256-ZaZs+PqnwMHfCejPt4wBZttT4J5gUlFQ8NjhaOPWGqQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SN5DYyyZux3jeGgrOc/fd9QcjPRReb2rVZk987saXmQ=";
   };
 
   passthru = {
@@ -47,4 +47,4 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/hardpixel/unite-shell";
     broken = lib.versionOlder gnome-shell.version "3.32";
   };
-}
+})
