From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fractal: 13 -> 14
Date: Fri, 12 Jun 2026 16:59:30 +0000
Message-ID: <531082.patch.eac9bd5fd93f@nixpkgs.nixlore.dev>
In-Reply-To: <531082@nixpkgs.nixlore.dev>
References: <531082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531082/commits/eac9bd5fd93f0471f1021b9c89a828a9234d849b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3bd59abdd38fa5ff0f9960e660a93e27850d28e8)
---
 pkgs/by-name/fr/fractal/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fr/fractal/package.nix b/pkgs/by-name/fr/fractal/package.nix
index 2aae752c96e6..d74d1e036524 100644
--- a/pkgs/by-name/fr/fractal/package.nix
+++ b/pkgs/by-name/fr/fractal/package.nix
@@ -26,26 +26,26 @@
   sqlite,
   xdg-desktop-portal,
   libseccomp,
-  libglycin,
+  libglycin-gtk4,
   glycin-loaders,
   libwebp,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fractal";
-  version = "13";
+  version = "14";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "fractal";
     tag = finalAttrs.version;
-    hash = "sha256-zIB04OIhMSm6OWHalnLO9Ng87dsvsmYurrro3hKwoYU=";
+    hash = "sha256-pgu+O9fRyZiRYkxRTlPgnd5jaGPL1nN0agMR+x6+oGg=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-5wI74sKytewbRs0T/IQZFEaRTgJcF6HyDEK0mpjy0LU=";
+    hash = "sha256-Fsw0hIAYiF+31PNuC5a9SatRatY7A8OwABhlyHIl1Lc=";
   };
 
   patches = [
@@ -58,13 +58,14 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace src/meson.build --replace-fail \
       "target_dir / rust_target / meson.project_name()" \
       "target_dir / '${stdenv.hostPlatform.rust.cargoShortTarget}' / rust_target / meson.project_name()"
+
+    patchShebangs ./build-aux/compile-blueprints.sh
   '';
 
   nativeBuildInputs = [
     glib
     grass-sass
     gtk4
-    libglycin.patchVendorHook
     meson
     ninja
     pkg-config
@@ -80,12 +81,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     glib
-    libglycin.setupHook
     glycin-loaders
     gtk4
     gtksourceview5
     lcms2
     libadwaita
+    libglycin-gtk4
     openssl
     pipewire
     libshumate
