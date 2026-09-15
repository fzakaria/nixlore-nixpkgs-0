From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] vim, vim-full: add pixman to enable +image
Date: Tue, 15 Sep 2026 20:37:37 +0000
Message-ID: <563698.patch.afc96c60c041@nixpkgs.nixlore.dev>
In-Reply-To: <563698@nixpkgs.nixlore.dev>
References: <563698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563698/commits/afc96c60c041faf921b8e29d63c4fa7dc8601b48
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 9.2.1161, the +image feature (sixel/kitty terminal images and
GUI image popups) is only enabled when configure finds pixman-1 via
pkg-config. Without it, plain vim silently drops +image, and vim-full
only got it transitively through gtk3 -> cairo -> pixman.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/applications/editors/vim/default.nix | 2 ++
 pkgs/applications/editors/vim/full.nix    | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/applications/editors/vim/default.nix b/pkgs/applications/editors/vim/default.nix
index ec3e7c9a6253..41c3cee2939a 100644
--- a/pkgs/applications/editors/vim/default.nix
+++ b/pkgs/applications/editors/vim/default.nix
@@ -4,6 +4,7 @@
   fetchurl,
   callPackage,
   ncurses,
+  pixman,
   bash,
   gawk,
   gettext,
@@ -40,6 +41,7 @@ stdenv.mkDerivation {
   ];
   buildInputs = [
     ncurses
+    pixman
     bash
     gawk
   ];
diff --git a/pkgs/applications/editors/vim/full.nix b/pkgs/applications/editors/vim/full.nix
index a2a105e3182c..f484038cc7e5 100644
--- a/pkgs/applications/editors/vim/full.nix
+++ b/pkgs/applications/editors/vim/full.nix
@@ -4,6 +4,7 @@
   lib,
   stdenv,
   ncurses,
+  pixman,
   pkg-config,
   gettext,
   writeText,
@@ -174,6 +175,7 @@ stdenv.mkDerivation {
   buildInputs = [
     ncurses
     glib
+    pixman
   ]
   # All X related dependencies
   ++ lib.optionals (guiSupport == "gtk2" || guiSupport == "gtk3") [
