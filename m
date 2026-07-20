From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyportainer: 1.0.41 -> 1.0.42
Date: Mon, 20 Jul 2026 02:04:18 +0000
Message-ID: <543673.patch.030773f8f857@nixpkgs.nixlore.dev>
In-Reply-To: <543673@nixpkgs.nixlore.dev>
References: <543673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543673/commits/030773f8f8571b871282225061ccc0bf4cd3b5de
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/erwindouna/pyportainer/compare/v1.0.41...v1.0.42

Changelog: https://github.com/erwindouna/pyportainer/releases/tag/v1.0.42
Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
---
 .../python-modules/pyportainer/default.nix            | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pyportainer/default.nix b/pkgs/development/python-modules/pyportainer/default.nix
index 4cb6fd4c0e3b..d70bc3a7c59e 100644
--- a/pkgs/development/python-modules/pyportainer/default.nix
+++ b/pkgs/development/python-modules/pyportainer/default.nix
@@ -8,7 +8,6 @@
   lib,
   mashumaro,
   orjson,
-  pyprojectVersionPatchHook,
   pytest-cov-stub,
   pytestCheckHook,
   syrupy,
@@ -18,22 +17,18 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyportainer";
-  version = "1.0.41";
+  version = "1.0.42";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "erwindouna";
     repo = "pyportainer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pQGObEYmj5Off573wwxLdU6p+kJsGqDyPVPzmD6vCc8=";
+    hash = "sha256-Mnn9cpTei7dJCPomON0XskvNDSEb+XP9tMihoN7vS8E=";
   };
 
   build-system = [ hatchling ];
 
-  nativeBuildInputs = [
-    pyprojectVersionPatchHook
-  ];
-
   dependencies = [
     aiohttp
     mashumaro
@@ -52,6 +47,8 @@ buildPythonPackage (finalAttrs: {
     syrupy
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     changelog = "https://github.com/erwindouna/pyportainer/releases/tag/${finalAttrs.src.tag}";
     description = "Asynchronous Python client for the Portainer API";
