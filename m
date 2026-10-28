From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crosswords: Update together with libipuz
Date: Wed, 28 Oct 2026 17:49:29 +0000
Message-ID: <580157.patch.27b1fda37084@nixpkgs.nixlore.dev>
In-Reply-To: <580157@nixpkgs.nixlore.dev>
References: <580157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580157/commits/27b1fda37084f52c962dee55f91fbe02036b4380
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now, these packages cannot be updated independently.
---
 pkgs/by-name/cr/crosswords/package.nix | 10 +++++++++-
 pkgs/by-name/li/libipuz/package.nix    |  2 --
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/crosswords/package.nix b/pkgs/by-name/cr/crosswords/package.nix
index abd1b225d4de..2380642d24c5 100644
--- a/pkgs/by-name/cr/crosswords/package.nix
+++ b/pkgs/by-name/cr/crosswords/package.nix
@@ -14,6 +14,7 @@
   pkg-config,
   shared-mime-info,
   wrapGAppsHook4,
+  _experimental-update-script-combinators,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -58,7 +59,14 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "Exec=crosswords-thumbnailer" "Exec=$out/bin/crosswords-thumbnailer"
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = _experimental-update-script-combinators.sequence [
+    (nix-update-script {
+      attrPath = "libipuz";
+    })
+    (nix-update-script {
+      attrPath = "crosswords";
+    })
+  ];
 
   meta = {
     description = "Crossword player and editor for GNOME";
diff --git a/pkgs/by-name/li/libipuz/package.nix b/pkgs/by-name/li/libipuz/package.nix
index a7bb22e51311..ac381f505ac8 100644
--- a/pkgs/by-name/li/libipuz/package.nix
+++ b/pkgs/by-name/li/libipuz/package.nix
@@ -53,8 +53,6 @@ stdenv.mkDerivation (finalAttrs: {
     json-glib
   ];
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     description = "Library for parsing .ipuz puzzle files";
     homepage = "https://gitlab.gnome.org/jrb/libipuz";
