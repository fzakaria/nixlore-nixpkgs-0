From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/23] python3Packages.execnb: 0.1.18 -> 0.3.2
Date: Tue, 18 Aug 2026 15:18:25 +0000
Message-ID: <553966.patch.deee13b52320@nixpkgs.nixlore.dev>
In-Reply-To: <553966@nixpkgs.nixlore.dev>
References: <553966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553966/commits/deee13b52320cbd7e4827923cc083411d4b57870
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/fastai/execnb/releases/tag/0.3.2
---
 pkgs/development/python-modules/execnb/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/execnb/default.nix b/pkgs/development/python-modules/execnb/default.nix
index ed6b860bd16f..56bfdfd766df 100644
--- a/pkgs/development/python-modules/execnb/default.nix
+++ b/pkgs/development/python-modules/execnb/default.nix
@@ -8,16 +8,18 @@
   traitlets,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "execnb";
-  version = "0.1.18";
+  version = "0.3.2";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-VM2WsdFICc7trCjfupL5wW0UFTzRW5RPfWs6jYpCSDM=";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-cj0By2OIwRKtDroUJGN8EFrS++2Vx4m6/3IWB4+uQdo=";
   };
 
+  pythonRelaxDeps = [ "fastcore" ];
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -34,9 +36,9 @@ buildPythonPackage rec {
   meta = {
     description = "Execute a jupyter notebook, fast, without needing jupyter";
     homepage = "https://github.com/fastai/execnb";
-    changelog = "https://github.com/fastai/execnb/releases/tag/${version}";
+    changelog = "https://github.com/fastai/execnb/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ rxiao ];
     mainProgram = "exec_nb";
   };
-}
+})
