From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] euphonica: 0.99.7-beta-1 -> 0.99.8-beta
Date: Wed, 14 Oct 2026 16:54:23 +0000
Message-ID: <574065.patch.c7e8f4005a94@nixpkgs.nixlore.dev>
In-Reply-To: <574065@nixpkgs.nixlore.dev>
References: <574065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574065/commits/c7e8f4005a941fd37d6f491fcd4836fe7d8469b7
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that intentionally `mpd` is not added to the wrapper, see:

- https://github.com/htkhiem/euphonica/issues/380

Diff: https://github.com/htkhiem/euphonica/compare/v0.99.7-beta-1...v0.99.8-beta
---
 pkgs/by-name/eu/euphonica/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/eu/euphonica/package.nix b/pkgs/by-name/eu/euphonica/package.nix
index 2891b5c516db..c79729ee18c5 100644
--- a/pkgs/by-name/eu/euphonica/package.nix
+++ b/pkgs/by-name/eu/euphonica/package.nix
@@ -10,6 +10,7 @@
   rustPlatform,
   rustc,
   wrapGAppsHook4,
+  alsa-lib,
   cairo,
   dbus,
   gdk-pixbuf,
@@ -30,13 +31,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "euphonica";
-  version = "0.99.7-beta-1";
+  version = "0.99.8-beta";
 
   src = fetchFromGitHub {
     owner = "htkhiem";
     repo = "euphonica";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Te6/LAP4J1kW1aOvSVVrbLJSBfBwt3ia0dM7cBzOOD8=";
+    hash = "sha256-AKM/gyvndgq2rnusoI/TU3C9hIplymQH/RxgBFE42Rs=";
     fetchSubmodules = true;
   };
 
@@ -49,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-TRERgKHkQa+/32JS2xUiuXxg9bEsur1Z7hITbhQOFEM=";
+    hash = "sha256-ppWKQkQu37HNvG37I9BEO+MA/pU29kZ7w3KGdzXLbVM=";
   };
 
   mesonBuildType = "release";
@@ -81,6 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    alsa-lib
     cairo
     dbus
     gdk-pixbuf
