From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.nilearn: 0.13.1 -> 0.14.0, unbreak
Date: Fri, 14 Aug 2026 21:50:22 +0000
Message-ID: <552801.patch.77fb6a4a62bb@nixpkgs.nixlore.dev>
In-Reply-To: <552801@nixpkgs.nixlore.dev>
References: <552801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552801/commits/77fb6a4a62bbe76ac241ba839cca0e8dbb9f9c94
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nilearn/nilearn/releases/tag/0.14.0

fixes https://hydra.nixos.org/build/341646474
---
 pkgs/development/python-modules/nilearn/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/nilearn/default.nix b/pkgs/development/python-modules/nilearn/default.nix
index 1ce921415d26..8c7b2e837914 100644
--- a/pkgs/development/python-modules/nilearn/default.nix
+++ b/pkgs/development/python-modules/nilearn/default.nix
@@ -9,30 +9,32 @@
 
   # dependencies
   joblib,
-  lxml,
   nibabel,
   numpy,
   pandas,
   requests,
   scikit-learn,
+  jinja2,
   scipy,
   packaging,
 
   pytestCheckHook,
   pytest-timeout,
+  pytest-rerunfailures,
   numpydoc,
+  polars,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "nilearn";
-  version = "0.13.1";
+  version = "0.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nilearn";
     repo = "nilearn";
     tag = finalAttrs.version;
-    hash = "sha256-AStjr+rQoUU4WjKbn+OgT+T+xQ3cTjkKxgF6jX3SX64=";
+    hash = "sha256-WG+ijSNur7XWF3D+MwQU/VUcMalKEEMkFtH0Meca+Mk=";
   };
 
   postPatch = ''
@@ -47,12 +49,12 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     joblib
-    lxml
     nibabel
     numpy
     pandas
     requests
     scikit-learn
+    jinja2
     scipy
     packaging
   ];
@@ -60,7 +62,9 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     pytestCheckHook
     pytest-timeout
+    pytest-rerunfailures
     numpydoc
+    polars
   ];
 
   # do subset of tests which don't fetch resources
