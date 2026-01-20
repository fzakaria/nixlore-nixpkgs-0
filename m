From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/22] python3Packages.optax: 0.2.6 -> 0.2.8
Date: Tue, 20 Jan 2026 23:38:10 +0000
Message-ID: <482118.patch.8e1622ad9fe0@nixpkgs.nixlore.dev>
In-Reply-To: <482118@nixpkgs.nixlore.dev>
References: <482118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482118/commits/8e1622ad9fe08b30d3b7ea640d2631a2a75f8ac0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/deepmind/optax/compare/v0.2.6...v0.2.8

Changelog: https://github.com/deepmind/optax/releases/tag/v0.2.8
---
 pkgs/development/python-modules/optax/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/optax/default.nix b/pkgs/development/python-modules/optax/default.nix
index 3284c81b9214..d37345deeb20 100644
--- a/pkgs/development/python-modules/optax/default.nix
+++ b/pkgs/development/python-modules/optax/default.nix
@@ -8,7 +8,6 @@
 
   # dependencies
   absl-py,
-  chex,
   jax,
   jaxlib,
   numpy,
@@ -17,16 +16,16 @@
   callPackage,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "optax";
-  version = "0.2.6";
+  version = "0.2.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "deepmind";
     repo = "optax";
-    tag = "v${version}";
-    hash = "sha256-+9Q/Amb60m65ZiJsmH93e6tQmpJlMyzVUL0A7q3mS8Y=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dVmMacQx6V5lv0z4nWUTlekuEDqtIZlxJazAeA9UR+E=";
   };
 
   outputs = [
@@ -38,7 +37,6 @@ buildPythonPackage rec {
 
   dependencies = [
     absl-py
-    chex
     jax
     jaxlib
     numpy
@@ -61,8 +59,8 @@ buildPythonPackage rec {
   meta = {
     description = "Gradient processing and optimization library for JAX";
     homepage = "https://github.com/deepmind/optax";
-    changelog = "https://github.com/deepmind/optax/releases/tag/v${version}";
+    changelog = "https://github.com/deepmind/optax/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ ndl ];
   };
-}
+})
