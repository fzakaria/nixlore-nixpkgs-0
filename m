From: "Bart Louwers" <bart@emeel.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-builder: build the user manual
Date: Wed, 11 Nov 2026 08:40:35 +0000
Message-ID: <586619.patch.93125be653d5@nixpkgs.nixlore.dev>
In-Reply-To: <586619@nixpkgs.nixlore.dev>
References: <586619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586619/commits/93125be653d544cf6a6e2bb260beebabf194f55f
X-GitHub-Login: louwers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Help (F1) opens $out/share/doc/gnome-builder/en/index.html in a WebKit
page, but the Sphinx manual is only built with -Dhelp=true, so the page
pointed at a file that did not exist.

Co-authored-by: winston <hey@winston.sh>
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/gn/gnome-builder/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnome-builder/package.nix b/pkgs/by-name/gn/gnome-builder/package.nix
index e0d73bc14464..763a8365a416 100644
--- a/pkgs/by-name/gn/gnome-builder/package.nix
+++ b/pkgs/by-name/gn/gnome-builder/package.nix
@@ -76,7 +76,10 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
-    python3
+    (python3.withPackages (ps: [
+      ps.sphinx
+      ps.sphinx-rtd-theme
+    ]))
     wrapGAppsHook4
   ];
 
@@ -116,6 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonFlags = [
     "-Ddocs=true"
+    "-Dhelp=true"
 
     # Making the build system correctly detect clang header and library paths
     # is difficult. Somebody should look into fixing this.
