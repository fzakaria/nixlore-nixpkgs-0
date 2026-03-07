From: "HoneySlatt" <SavaneFofana@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] steam-metadata-editor: fix formatting
Date: Sat, 07 Mar 2026 18:24:37 +0000
Message-ID: <497662.patch.332d91d09bf2@nixpkgs.nixlore.dev>
In-Reply-To: <497662@nixpkgs.nixlore.dev>
References: <497662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497662/commits/332d91d09bf2719429805b017c700ce183267d83
X-GitHub-Login: HoneySlatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../st/steam-metadata-editor/package.nix      | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/st/steam-metadata-editor/package.nix b/pkgs/by-name/st/steam-metadata-editor/package.nix
index 9e6cd2bd5c7e..525881836479 100644
--- a/pkgs/by-name/st/steam-metadata-editor/package.nix
+++ b/pkgs/by-name/st/steam-metadata-editor/package.nix
@@ -1,16 +1,17 @@
-{ lib
-, stdenv
-, python3
-, fetchFromGitHub
-, makeWrapper
-, copyDesktopItems
-, makeDesktopItem
+{
+  lib,
+  stdenv,
+  python3,
+  fetchFromGitHub,
+  makeWrapper,
+  copyDesktopItems,
+  makeDesktopItem,
 }:
 
 let
   python = python3.withPackages (ps: [ ps.tkinter ]);
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "steam-metadata-editor";
   version = "unstable-2025-03-07";
 
@@ -21,7 +22,10 @@ stdenv.mkDerivation rec {
     hash = "sha256-+80NYqzTjWA7JZxHx0N1R96/B/XKtvnILhJ06JMwcX4=";
   };
 
-  nativeBuildInputs = [ makeWrapper copyDesktopItems ];
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+  ];
   buildInputs = [ python ];
 
   dontBuild = true;
