From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] vapoursynth-mvtools: 24 -> 29
Date: Wed, 07 Oct 2026 07:00:55 +0000
Message-ID: <571200.patch.eabb7ee593db@nixpkgs.nixlore.dev>
In-Reply-To: <571200@nixpkgs.nixlore.dev>
References: <571200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571200/commits/eabb7ee593dbc7b9d5577b54c9e4d3b6b009f62c
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../va/vapoursynth-mvtools/package.nix        | 37 ++++++++++++-------
 1 file changed, 23 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/va/vapoursynth-mvtools/package.nix b/pkgs/by-name/va/vapoursynth-mvtools/package.nix
index 4aa424120832..e4df361bac06 100644
--- a/pkgs/by-name/va/vapoursynth-mvtools/package.nix
+++ b/pkgs/by-name/va/vapoursynth-mvtools/package.nix
@@ -1,37 +1,46 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  autoreconfHook,
+  fetchPypi,
+  python3Packages,
   vapoursynth,
+  pkg-config,
   nasm,
   fftwFloat,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+python3Packages.buildPythonPackage (finalAttrs: {
   pname = "vapoursynth-mvtools";
-  version = "24";
+  version = "29";
+  pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "dubhatervapoursynth";
-    repo = "vapoursynth-mvtools";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-bEifU1PPNOBr6o9D6DGIzTaG4xjygBxkQYnZxd/4SwQ=";
+  src = fetchPypi {
+    pname = "vapoursynth_mvtools";
+    inherit (finalAttrs) version;
+    hash = "sha256-4XTunwe8xAWMVyVZVy3lxE46hHsI3WWFIKkTCicsWH4=";
   };
 
+  # Fails with undefined symbols if on
+  mesonFlags = [ "-Db_lto=false" ];
+
+  postPatch = ''
+    substituteInPlace src/MVDepan.cpp --replace-fail isfinite std::isfinite
+  '';
+
+  build-system = [
+    python3Packages.meson-python
+  ];
+
   nativeBuildInputs = [
+    nasm
     pkg-config
-    autoreconfHook
   ];
+
   buildInputs = [
-    nasm
     vapoursynth
     fftwFloat
   ];
 
-  configureFlags = [ "--libdir=$(out)/lib/vapoursynth" ];
-
   meta = {
     description = "Set of filters for motion estimation and compensation";
     homepage = "https://github.com/dubhatervapoursynth/vapoursynth-mvtools";
