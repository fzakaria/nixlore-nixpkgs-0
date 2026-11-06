From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] python3Packages.pyintelliclima: 0.4.1 -> 0.5.0
Date: Fri, 06 Nov 2026 01:24:27 +0000
Message-ID: <583840.patch.52e665700ec3@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/52e665700ec39ddc086f7fe96cdba621a4faaaf1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dvdinth/pyintelliclima/compare/v0.4.1...v0.5.0

Changelog: https://github.com/dvdinth/pyintelliclima/releases/tag/v0.5.0
---
 .../development/python-modules/pyintelliclima/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyintelliclima/default.nix b/pkgs/development/python-modules/pyintelliclima/default.nix
index 49b323ab2b4d..d1837d3a4d7f 100644
--- a/pkgs/development/python-modules/pyintelliclima/default.nix
+++ b/pkgs/development/python-modules/pyintelliclima/default.nix
@@ -7,23 +7,22 @@
   hatchling,
   pytest-asyncio,
   pytestCheckHook,
+  typing-extensions,
   uv-dynamic-versioning,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pyintelliclima";
-  version = "0.4.1";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dvdinth";
     repo = "pyintelliclima";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9Ny+muA1fYSZu3Y6fA6Z3Pwk5T9wVRG+UalcMxMOjxo=";
+    hash = "sha256-CPGu1fq8CBlitQOVaUir2lrBijpOXQ6dx7SekQJATWk=";
   };
 
-  pythonRelaxDeps = [ "dacite" ];
-
   build-system = [
     hatchling
     uv-dynamic-versioning
@@ -32,6 +31,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     aiohttp
     dacite
+    typing-extensions
   ];
 
   nativeCheckInputs = [
