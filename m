From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] python3Packages.gardena-bluetooth: 2.10.1 -> 3.1.0
Date: Thu, 03 Dec 2026 01:25:01 +0000
Message-ID: <596878.patch.6027d361b8ae@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/6027d361b8ae652cf5c26e903db11c41e323ec77
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/elupus/gardena-bluetooth/compare/2.10.1...3.1.0

Changelog: https://github.com/elupus/gardena-bluetooth/releases/tag/3.1.0
---
 .../python-modules/gardena-bluetooth/default.nix            | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gardena-bluetooth/default.nix b/pkgs/development/python-modules/gardena-bluetooth/default.nix
index 5808677a7451..48ea5efd15a5 100644
--- a/pkgs/development/python-modules/gardena-bluetooth/default.nix
+++ b/pkgs/development/python-modules/gardena-bluetooth/default.nix
@@ -8,20 +8,21 @@
   hatchling,
   pytest-asyncio,
   pytestCheckHook,
+  syrupy,
   tzlocal,
   uv-dynamic-versioning,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "gardena-bluetooth";
-  version = "2.10.1";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "elupus";
     repo = "gardena-bluetooth";
     tag = finalAttrs.version;
-    hash = "sha256-7f+2EpjG5Ea4kWvhFP+UWxgYvOM/V3B4ZBMAfvZpRLw=";
+    hash = "sha256-akP0aoc10WDvzwOLIEUXexkB9rF9ymUdodByFJFnrUo=";
   };
 
   build-system = [
@@ -42,6 +43,7 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     pytestCheckHook
     pytest-asyncio
+    syrupy
   ];
 
   pythonImportsCheck = [ "gardena_bluetooth" ];
