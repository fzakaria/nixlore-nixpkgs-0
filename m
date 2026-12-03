From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] python3Packages.solarlog-cli: 0.7.1 -> 0.7.3
Date: Thu, 03 Dec 2026 01:25:58 +0000
Message-ID: <596878.patch.6951eb812df5@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/6951eb812df50c3e2418f414f54b734aa6f77af8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dontinelli/solarlog_cli/compare/v0.7.1...v0.7.3

Changelog: https://github.com/dontinelli/solarlog_cli/releases/tag/v0.7.3
---
 .../python-modules/solarlog-cli/default.nix          | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/solarlog-cli/default.nix b/pkgs/development/python-modules/solarlog-cli/default.nix
index eba6fffac044..15fe75508d20 100644
--- a/pkgs/development/python-modules/solarlog-cli/default.nix
+++ b/pkgs/development/python-modules/solarlog-cli/default.nix
@@ -7,15 +7,15 @@
   aiohttp,
   bcrypt,
   mashumaro,
-  aioresponses,
-  pytest-aio,
+  aiointercept,
+  pytest-asyncio,
   pytestCheckHook,
   syrupy,
 }:
 
 buildPythonPackage rec {
   pname = "solarlog-cli";
-  version = "0.7.1";
+  version = "0.7.3";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "dontinelli";
     repo = "solarlog_cli";
     tag = "v${version}";
-    hash = "sha256-sZ3H2x4QkDMjxo50HHEktfdjOwwGqdPr8tiUq6AafS4=";
+    hash = "sha256-8dL1+Rxh1H5qhgveQqXDO4WErBfsqM9Ho2lvUyk/1ec=";
   };
 
   build-system = [ hatchling ];
@@ -38,8 +38,8 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "solarlog_cli" ];
 
   nativeCheckInputs = [
-    aioresponses
-    pytest-aio
+    aiointercept
+    pytest-asyncio
     pytestCheckHook
     syrupy
   ];
