From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] comfyui: add updateScript to update coupled packages
Date: Tue, 15 Sep 2026 15:54:11 +0000
Message-ID: <563618.patch.2445f8106fe6@nixpkgs.nixlore.dev>
In-Reply-To: <563618@nixpkgs.nixlore.dev>
References: <563618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563618/commits/2445f8106fe6908427b68753b1fcca08babebd37
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These other packages are tightly coupled to the comfyui version, and so
should always be updated together. As such, also exempt those packages
from auto-update, since they will be updated from here instead.

Originally wanted to put the comfyui-workflow-templates fan-out in its
own `updateScript`, but the problem with that is we cannot pass an
explicit version to it, since `maintainers/scripts/update.nix` does not
support it, and so `nix-update --use-update-script` cannot (since its
`--update-script-args` go to `maintainers/scripts/update.py`, not to the
underlying `updateScript`). This is fine anyway since
comfyui-workflow-templates has auto-update disabled anyway. So just
shove it all in `comfyui.passthru.updateScript`.

Assisted-by: Pi (GLM-5.3-Flash)
---
 pkgs/by-name/co/comfyui/package.nix           | 47 +++++++++++++++++++
 .../python-modules/comfy-aimdo/default.nix    |  2 +
 .../python-modules/comfy-kitchen/default.nix  |  2 +
 .../comfyui-embedded-docs/default.nix         |  2 +
 .../comfyui-frontend-package/default.nix      |  2 +
 .../default.nix                               |  2 +
 .../default.nix                               |  2 +
 .../default.nix                               |  2 +
 .../default.nix                               |  2 +
 .../default.nix                               |  2 +
 .../default.nix                               |  2 +
 .../default.nix                               |  2 +
 .../comfyui-workflow-templates/default.nix    |  2 +
 13 files changed, 71 insertions(+)

diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
index 90de37186be1..676814b844a9 100644
--- a/pkgs/by-name/co/comfyui/package.nix
+++ b/pkgs/by-name/co/comfyui/package.nix
@@ -2,11 +2,17 @@
   lib,
   callPackage,
   cudaPackages_13,
+  common-updater-scripts,
   fetchFromGitHub,
+  gnutar,
+  gzip,
+  nix-update,
   makeBinaryWrapper,
   python3,
   stdenvNoCC,
   withManager ? false,
+  writeShellApplication,
+  yq-go,
 }:
 
 let
@@ -118,6 +124,47 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   passthru = {
     inherit python pythonEnv;
+
+    updateScript = lib.getExe (writeShellApplication {
+      name = "update-comfyui";
+      runtimeInputs = [
+        common-updater-scripts
+        gnutar
+        gzip
+        nix-update
+        yq-go
+      ];
+      text = ''
+        nix-update comfyui
+
+        src=$(nix-build --no-out-link -A comfyui.src)
+
+        while IFS= read -r requirement; do
+          if [[ $requirement =~ ^comfy.+==.+ ]]; then
+            pkg=''${requirement%%==*}
+            version=''${requirement##*==}
+
+            nix-update "python3Packages.$pkg" --version "$version"
+
+            if [[ $pkg == comfyui-workflow-templates ]]; then
+              wtSrc=$(nix-build --no-out-link -A python3Packages.comfyui-workflow-templates.src)
+
+              while IFS= read -r subRequirement; do
+                if [[ $subRequirement =~ ^comfyui-workflow-templates-.+==.+ ]]; then
+                  subPkg=''${subRequirement%%==*}
+                  subVersion=''${subRequirement##*==}
+
+                  nix-update "python3Packages.$subPkg" --version "$subVersion"
+                fi
+              done < <(
+                tar --extract --gzip --to-stdout --file="$wtSrc" --strip-components=1 --wildcards '*/pyproject.toml' \
+                  | yq --input-format toml --output-format yaml '.project.dependencies[]'
+              )
+            fi
+          fi
+        done < "$src/requirements.txt"
+      '';
+    });
   }
   // lib.optionalAttrs (!withManager) {
     tests.withManager = callPackage ./package.nix {
diff --git a/pkgs/development/python-modules/comfy-aimdo/default.nix b/pkgs/development/python-modules/comfy-aimdo/default.nix
index 61d590e4af10..f7535542184b 100644
--- a/pkgs/development/python-modules/comfy-aimdo/default.nix
+++ b/pkgs/development/python-modules/comfy-aimdo/default.nix
@@ -24,6 +24,8 @@ buildPythonPackage (finalAttrs: {
   version = "0.5.3";
   pyproject = true;
 
+  # nixpkgs-update: no auto update
+  # updated via comfyui
   src = fetchFromGitHub {
     owner = "Comfy-Org";
     repo = "comfy-aimdo";
diff --git a/pkgs/development/python-modules/comfy-kitchen/default.nix b/pkgs/development/python-modules/comfy-kitchen/default.nix
index 322db3afb236..eea6e46962c6 100644
--- a/pkgs/development/python-modules/comfy-kitchen/default.nix
+++ b/pkgs/development/python-modules/comfy-kitchen/default.nix
@@ -20,6 +20,8 @@ buildPythonPackage (finalAttrs: {
   version = "0.2.33";
   pyproject = true;
 
+  # nixpkgs-update: no auto update
+  # updated via comfyui
   src = fetchFromGitHub {
     owner = "Comfy-Org";
     repo = "comfy-kitchen";
diff --git a/pkgs/development/python-modules/comfyui-embedded-docs/default.nix b/pkgs/development/python-modules/comfyui-embedded-docs/default.nix
index 0a1268164363..18feca92ed50 100644
--- a/pkgs/development/python-modules/comfyui-embedded-docs/default.nix
+++ b/pkgs/development/python-modules/comfyui-embedded-docs/default.nix
@@ -11,6 +11,8 @@ buildPythonPackage (finalAttrs: {
   version = "0.5.11";
   pyproject = true;
 
+  # nixpkgs-update: no auto update
+  # updated via comfyui
   src = fetchPypi {
     pname = "comfyui_embedded_docs";
     inherit (finalAttrs) version;
diff --git a/pkgs/development/python-modules/comfyui-frontend-package/default.nix b/pkgs/development/python-modules/comfyui-frontend-package/default.nix
index cbedaaf27df9..ca0ab29a0831 100644
--- a/pkgs/development/python-modules/comfyui-frontend-package/default.nix
+++ b/pkgs/development/python-modules/comfyui-frontend-package/default.nix
@@ -11,6 +11,8 @@ buildPythonPackage (finalAttrs: {
   version = "1.51.10";
   pyproject = true;
 
+  # nixpkgs-update: no auto update
+  # updated via comfyui
   src = fetchPypi {
     pname = "comfyui_frontend_package";
     inherit (finalAttrs) version;
diff --git a/pkgs/development/python-modules/comfyui-workflow-templates-core/default.nix b/pkgs/development/python-modules/comfyui-workflow-templates-core/default.nix
index 3c410e7837c5..d9493c382855 100644
--- a/pkgs/development/python-modules/comfyui-workflow-templates-core/default.nix
+++ b/pkgs/development/python-modules/comfyui-workflow-templates-core/default.nix
@@ -11,6 +11,8 @@ buildPythonPackage (finalAttrs: {
   version = "0.3.337";
   pyproject = true;
 
+  # nixpkgs-update: no auto update
+  # updated via comfyui
   src = fetchPypi {
     pname = "comfyui_workflow_templates_core";
     inherit (finalAttrs) version;
diff --git a/pkgs/development/python-modules/comfyui-workflow-templates-json/default.nix b/pkgs/development/python-modules/comfyui-workflow-templates-json/default.nix
index 7f737e56296e..8d6beb10ba1e 100644
--- a/pkgs/development/python-modules/comfyui-workflow-templates-json/default.nix
+++ b/pkgs/development/python-modules/comfyui-workflow-templates-json/default.nix
@@ -11,6 +11,8 @@ buildPythonPackage (finalAttrs: {
   version = "0.1.72";
   pyproject = true;
 
+  # nixpkgs-update: no auto update
+  # updated via comfyui
   src = fetchPypi {
     pname = "comfyui_workflow_templates_json";
     inherit (finalAttrs) version;
diff --git a/pkgs/development/python-modules/comfyui-workflow-templates-media-api/default.nix b/pkgs/development/python-modules/comfyui-workflow-templates-media-api/default.nix
index 25cdbfc7a5c6..bb8d056ab6f4 100644
--- a/pkgs/development/python-modules/comfyui-workflow-templates-media-api/default.nix
+++ b/pkgs/development/python-modules/comfyui-workflow-templates-media-api/default.nix
@@ -11,6 +11,8 @@ buildPythonPackage (finalAttrs: {
   version = "0.3.84";
   pyproject = true;
 
+  # nixpkgs-update: no auto update
+  # updated via comfyui
   src = fetchPypi {
     pname = "comfyui_workflow_templates_media_api";
     inherit (finalAttrs) version;
diff --git a/pkgs/development/python-modules/comfyui-workflow-templates-media-assets-01/default.nix b/pkgs/development/python-modules/comfyui-workflow-templates-media-assets-01/default.nix
index c0be45bf95c5..87125a4beb96 100644
--- a/pkgs/development/python-modules/comfyui-workflow-templates-media-assets-01/default.nix
+++ b/pkgs/development/python-modules/comfyui-workflow-templates-media-assets-01/default.nix
@@ -11,6 +11,8 @@ buildPythonPackage (finalAttrs: {
   version = "0.1.43";
   pyproject = true;
 
+  # nixpkgs-update: no auto update
+  # updated via comfyui
   src = fetchPypi {
     pname = "comfyui_workflow_templates_media_assets_01";
     inherit (finalAttrs) version;
diff --git a/pkgs/development/python-modules/comfyui-workflow-templates-media-image/default.nix b/pkgs/development/python-modules/comfyui-workflow-templates-media-image/default.nix
index 631a707567e6..6a79133e8057 100644
--- a/pkgs/development/python-modules/comfyui-workflow-templates-media-image/default.nix
+++ b/pkgs/development/python-modules/comfyui-workflow-templates-media-image/default.nix
@@ -11,6 +11,8 @@ buildPythonPackage (finalAttrs: {
   version = "0.3.160";
   pyproject = true;
 
+  # nixpkgs-update: no auto update
+  # updated via comfyui
   src = fetchPypi {
     pname = "comfyui_workflow_templates_media_image";
     inherit (finalAttrs) version;
diff --git a/pkgs/development/python-modules/comfyui-workflow-templates-media-other/default.nix b/pkgs/development/python-modules/comfyui-workflow-templates-media-other/default.nix
index 7afc8b4dd2d3..638a055040ef 100644
--- a/pkgs/development/python-modules/comfyui-workflow-templates-media-other/default.nix
+++ b/pkgs/development/python-modules/comfyui-workflow-templates-media-other/default.nix
@@ -11,6 +11,8 @@ buildPythonPackage (finalAttrs: {
   version = "0.3.229";
   pyproject = true;
 
+  # nixpkgs-update: no auto update
+  # updated via comfyui
   src = fetchPypi {
     pname = "comfyui_workflow_templates_media_other";
     inherit (finalAttrs) version;
diff --git a/pkgs/development/python-modules/comfyui-workflow-templates-media-video/default.nix b/pkgs/development/python-modules/comfyui-workflow-templates-media-video/default.nix
index 856eae8b86f5..f3944f2d97b0 100644
--- a/pkgs/development/python-modules/comfyui-workflow-templates-media-video/default.nix
+++ b/pkgs/development/python-modules/comfyui-workflow-templates-media-video/default.nix
@@ -11,6 +11,8 @@ buildPythonPackage (finalAttrs: {
   version = "0.3.101";
   pyproject = true;
 
+  # nixpkgs-update: no auto update
+  # updated via comfyui
   src = fetchPypi {
     pname = "comfyui_workflow_templates_media_video";
     inherit (finalAttrs) version;
diff --git a/pkgs/development/python-modules/comfyui-workflow-templates/default.nix b/pkgs/development/python-modules/comfyui-workflow-templates/default.nix
index fb3d2cdc2213..69fd38d729b4 100644
--- a/pkgs/development/python-modules/comfyui-workflow-templates/default.nix
+++ b/pkgs/development/python-modules/comfyui-workflow-templates/default.nix
@@ -18,6 +18,8 @@ buildPythonPackage (finalAttrs: {
   version = "0.11.57";
   pyproject = true;
 
+  # nixpkgs-update: no auto update
+  # updated via comfyui
   src = fetchPypi {
     pname = "comfyui_workflow_templates";
     inherit (finalAttrs) version;
