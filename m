From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] 9menu: modernize, add update script
Date: Sun, 10 Aug 2025 11:47:29 +0000
Message-ID: <432501.patch.737ee7162400@nixpkgs.nixlore.dev>
In-Reply-To: <432501@nixpkgs.nixlore.dev>
References: <432501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432501/commits/737ee71624003c5c96fed2075365bad3557e9050
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_9/_9menu/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/_9/_9menu/package.nix b/pkgs/by-name/_9/_9menu/package.nix
index 2329c41eaac7..3afb96ec4bbe 100644
--- a/pkgs/by-name/_9/_9menu/package.nix
+++ b/pkgs/by-name/_9/_9menu/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  nix-update-script,
   pkg-config,
   meson,
   ninja,
@@ -9,7 +10,7 @@
   libXext,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "9menu";
   version = "unstable-2021-02-24";
 
@@ -30,6 +31,13 @@ stdenv.mkDerivation {
     libXext
   ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "9menu-release-([0-9.]+)"
+    ];
+  };
+
   meta = {
     homepage = "https://github.com/arnoldrobbins/9menu";
     description = "Simple X11 menu program for running commands";
@@ -38,4 +46,4 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [ ];
     platforms = libX11.meta.platforms;
   };
-}
+})
