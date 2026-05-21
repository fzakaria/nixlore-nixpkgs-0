From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wslink: 2.5.0 -> 2.5.7
Date: Thu, 21 May 2026 13:54:24 +0000
Message-ID: <522665.patch.83e8d505ba5c@nixpkgs.nixlore.dev>
In-Reply-To: <522665@nixpkgs.nixlore.dev>
References: <522665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522665/commits/83e8d505ba5cef8e974c95727232c4732d4431e9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kitware/wslink/compare/v2.5.0...v2.5.7

Changelog: https://github.com/Kitware/wslink/releases/tag/v2.5.7
---
 .../python-modules/wslink/default.nix         | 21 +++++++------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/wslink/default.nix b/pkgs/development/python-modules/wslink/default.nix
index ac95520aa2eb..5245d30efdda 100644
--- a/pkgs/development/python-modules/wslink/default.nix
+++ b/pkgs/development/python-modules/wslink/default.nix
@@ -1,33 +1,26 @@
 {
   lib,
+  aiohttp,
   buildPythonPackage,
+  cryptography,
   fetchFromGitHub,
-  setuptools,
-  aiohttp,
+  hatchling,
   msgpack,
-  cryptography,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "wslink";
-  version = "2.5.0";
+  version = "2.5.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kitware";
     repo = "wslink";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-g1I8qCuqfv+pA3IP7b57PZ7vCsykpfJNG97NgJ+N5lE=";
+    hash = "sha256-47vHc+b5Z3ipkLZ5k0yEasNaKz0Seu2jiGBVmAI5u6U=";
   };
 
-  sourceRoot = "${finalAttrs.src.name}/python";
-
-  # add missing version string to dist-info
-  postPatch = ''
-    sed -i "/name *= */a\    version='${finalAttrs.version}'," setup.py
-  '';
-
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
 
   dependencies = [
     aiohttp
@@ -46,7 +39,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Python/JavaScript library for communicating over WebSocket";
     homepage = "https://github.com/Kitware/wslink";
-    changelog = "https://github.com/Kitware/wslink/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/Kitware/wslink/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ qbisi ];
   };
