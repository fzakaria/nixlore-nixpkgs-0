From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.arviz: 0.23.0 -> 0.23.1
Date: Fri, 16 Jan 2026 15:24:41 +0000
Message-ID: <480728.patch.3a97ab6cdd12@nixpkgs.nixlore.dev>
In-Reply-To: <480728@nixpkgs.nixlore.dev>
References: <480728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480728/commits/3a97ab6cdd127eb4cbd27fb308feb2a713165c06
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/arviz-devs/arviz/compare/v0.23.0...v0.23.1

Changelog: https://github.com/arviz-devs/arviz/blob/v0.23.1/CHANGELOG.md
---
 pkgs/development/python-modules/arviz/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/arviz/default.nix b/pkgs/development/python-modules/arviz/default.nix
index c77a786b2cdd..02e9fbcd0593 100644
--- a/pkgs/development/python-modules/arviz/default.nix
+++ b/pkgs/development/python-modules/arviz/default.nix
@@ -39,16 +39,16 @@
   zarr,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "arviz";
-  version = "0.23.0";
+  version = "0.23.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "arviz-devs";
     repo = "arviz";
-    tag = "v${version}";
-    hash = "sha256-/Xz4hTKB1lh9cxHkVXAZY8NsZoqdadukI/V1/LRZu24=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-twAYCH8jsOnXVD3+sstOLEGG1Enbq8M8ZQWffFVzS48=";
   };
 
   nativeBuildInputs = [
@@ -65,6 +65,7 @@ buildPythonPackage rec {
 
   dependencies = [
     h5netcdf
+    h5py
     matplotlib
     numpy
     pandas
@@ -79,7 +80,6 @@ buildPythonPackage rec {
     cloudpickle
     emcee
     ffmpeg
-    h5py
     jax
     jaxlib
     numba
@@ -124,8 +124,8 @@ buildPythonPackage rec {
   meta = {
     description = "Library for exploratory analysis of Bayesian models";
     homepage = "https://arviz-devs.github.io/arviz/";
-    changelog = "https://github.com/arviz-devs/arviz/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/arviz-devs/arviz/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ omnipotententity ];
   };
-}
+})
