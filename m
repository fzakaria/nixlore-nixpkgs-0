From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: remove minijackson maintenanceship of some pkgs & modules
Date: Fri, 07 Aug 2026 16:21:38 +0000
Message-ID: <550234.patch.f6990596227d@nixpkgs.nixlore.dev>
In-Reply-To: <550234@nixpkgs.nixlore.dev>
References: <550234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550234/commits/f6990596227d08e023356bc35fd517a3eedc9eb8
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I'm not personnaly using those packages & modules anymore,
I haven't been active in maintening them…
---
 nixos/modules/config/xdg/portals/wlr.nix           | 2 +-
 nixos/modules/services/web-apps/mobilizon.nix      | 1 -
 nixos/tests/mobilizon.nix                          | 1 -
 pkgs/applications/editors/neovim/gnvim/default.nix | 2 +-
 pkgs/by-name/mo/mobilizon/frontend.nix             | 1 -
 pkgs/by-name/mo/mobilizon/package.nix              | 1 -
 pkgs/by-name/os/ossia-score/package.nix            | 1 -
 pkgs/by-name/pa/pandoc-katex/package.nix           | 1 -
 pkgs/by-name/qu/quarto/package.nix                 | 1 -
 pkgs/by-name/se/sequoia-sq/package.nix             | 1 -
 pkgs/by-name/xd/xdg-desktop-portal-wlr/package.nix | 2 +-
 11 files changed, 3 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/config/xdg/portals/wlr.nix b/nixos/modules/config/xdg/portals/wlr.nix
index a5997adb803a..1ad004d4798b 100644
--- a/nixos/modules/config/xdg/portals/wlr.nix
+++ b/nixos/modules/config/xdg/portals/wlr.nix
@@ -12,7 +12,7 @@ let
 in
 {
   meta = {
-    maintainers = with lib.maintainers; [ minijackson ];
+    maintainers = [ ];
   };
 
   options.xdg.portal.wlr = {
diff --git a/nixos/modules/services/web-apps/mobilizon.nix b/nixos/modules/services/web-apps/mobilizon.nix
index 77a19e60a074..9421e0d361bd 100644
--- a/nixos/modules/services/web-apps/mobilizon.nix
+++ b/nixos/modules/services/web-apps/mobilizon.nix
@@ -479,7 +479,6 @@ in
   };
 
   meta.maintainers = with lib.maintainers; [
-    minijackson
     erictapen
   ];
 }
diff --git a/nixos/tests/mobilizon.nix b/nixos/tests/mobilizon.nix
index 5800ac702f16..31c7b6652312 100644
--- a/nixos/tests/mobilizon.nix
+++ b/nixos/tests/mobilizon.nix
@@ -8,7 +8,6 @@ in
 {
   name = "mobilizon";
   meta.maintainers = with lib.maintainers; [
-    minijackson
     erictapen
   ];
 
diff --git a/pkgs/applications/editors/neovim/gnvim/default.nix b/pkgs/applications/editors/neovim/gnvim/default.nix
index 19ac86417e71..17228c698566 100644
--- a/pkgs/applications/editors/neovim/gnvim/default.nix
+++ b/pkgs/applications/editors/neovim/gnvim/default.nix
@@ -50,6 +50,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "gnvim";
     homepage = "https://github.com/vhakulinen/gnvim";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ minijackson ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/mo/mobilizon/frontend.nix b/pkgs/by-name/mo/mobilizon/frontend.nix
index 6861254546bd..f2a9fbd70e00 100644
--- a/pkgs/by-name/mo/mobilizon/frontend.nix
+++ b/pkgs/by-name/mo/mobilizon/frontend.nix
@@ -24,7 +24,6 @@ buildNpmPackage {
     homepage = "https://joinmobilizon.org/";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [
-      minijackson
       erictapen
     ];
   };
diff --git a/pkgs/by-name/mo/mobilizon/package.nix b/pkgs/by-name/mo/mobilizon/package.nix
index 3409d5b8b97c..e1f458ee11f0 100644
--- a/pkgs/by-name/mo/mobilizon/package.nix
+++ b/pkgs/by-name/mo/mobilizon/package.nix
@@ -157,7 +157,6 @@ beamPackages.mixRelease rec {
     changelog = "https://framagit.org/framasoft/mobilizon/-/releases/${src.tag}";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [
-      minijackson
       erictapen
     ];
   };
diff --git a/pkgs/by-name/os/ossia-score/package.nix b/pkgs/by-name/os/ossia-score/package.nix
index 406f508a7cae..8693d4dda27e 100644
--- a/pkgs/by-name/os/ossia-score/package.nix
+++ b/pkgs/by-name/os/ossia-score/package.nix
@@ -163,7 +163,6 @@ clangStdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       jcelerier
-      minijackson
     ];
   };
 })
diff --git a/pkgs/by-name/pa/pandoc-katex/package.nix b/pkgs/by-name/pa/pandoc-katex/package.nix
index e281f79b8359..18f50e190c12 100644
--- a/pkgs/by-name/pa/pandoc-katex/package.nix
+++ b/pkgs/by-name/pa/pandoc-katex/package.nix
@@ -25,7 +25,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       mit
     ];
     maintainers = with lib.maintainers; [
-      minijackson
       euxane
     ];
     mainProgram = "pandoc-katex";
diff --git a/pkgs/by-name/qu/quarto/package.nix b/pkgs/by-name/qu/quarto/package.nix
index f7d808b2cd30..155f9eddf12a 100644
--- a/pkgs/by-name/qu/quarto/package.nix
+++ b/pkgs/by-name/qu/quarto/package.nix
@@ -106,7 +106,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/quarto-dev/quarto-cli/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
-      minijackson
       mrtarantoga
     ];
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/se/sequoia-sq/package.nix b/pkgs/by-name/se/sequoia-sq/package.nix
index 383f556a1ad6..025206edc06b 100644
--- a/pkgs/by-name/se/sequoia-sq/package.nix
+++ b/pkgs/by-name/se/sequoia-sq/package.nix
@@ -76,7 +76,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://gitlab.com/sequoia-pgp/sequoia-sq/-/blob/v${finalAttrs.version}/NEWS";
     license = lib.licenses.lgpl2Plus;
     maintainers = with lib.maintainers; [
-      minijackson
       doronbehar
       dvn0
       anish
diff --git a/pkgs/by-name/xd/xdg-desktop-portal-wlr/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-wlr/package.nix
index 9430f779366e..1d53e7fe7910 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-wlr/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-wlr/package.nix
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://github.com/emersion/xdg-desktop-portal-wlr";
     description = "xdg-desktop-portal backend for wlroots";
-    maintainers = with lib.maintainers; [ minijackson ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     license = lib.licenses.mit;
   };
