From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/29] python3Packages.incomfort-client: 0.7.0 -> 0.7.1
Date: Fri, 14 Aug 2026 19:53:14 +0000
Message-ID: <552745.patch.2b75259d500d@nixpkgs.nixlore.dev>
In-Reply-To: <552745@nixpkgs.nixlore.dev>
References: <552745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552745/commits/2b75259d500daf40426a5942d5c58489cbbe5eb3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zxdavb/incomfort-client/compare/v0.7.0...v0.7.1

Changelog: https://github.com/jbouwh/incomfort-client/releases/tag/v0.7.1
---
 .../python-modules/incomfort-client/default.nix           | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/incomfort-client/default.nix b/pkgs/development/python-modules/incomfort-client/default.nix
index d163bfdd3203..200e542e006c 100644
--- a/pkgs/development/python-modules/incomfort-client/default.nix
+++ b/pkgs/development/python-modules/incomfort-client/default.nix
@@ -1,9 +1,9 @@
 {
   lib,
   aiohttp,
-  aioresponses,
   buildPythonPackage,
   fetchFromGitHub,
+  pytest-aiohttp,
   pytest-asyncio,
   pytestCheckHook,
   poetry-core,
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "incomfort-client";
-  version = "0.7.0";
+  version = "0.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zxdavb";
     repo = "incomfort-client";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-myjT9mx3QfXFTVDPYusLGrpB61+qywu5r0K5InzMhYA=";
+    hash = "sha256-OxrsRoP3HLHEE2YVLUEXA+VlYNoAJR+1Uph11M/Zv68=";
   };
 
   build-system = [ poetry-core ];
@@ -27,7 +27,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [ aiohttp ];
 
   nativeCheckInputs = [
-    aioresponses
+    pytest-aiohttp
     pytest-asyncio
     pytestCheckHook
   ];
