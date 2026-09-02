From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/93] python3Packages.renault-api: 0.5.12 -> 0.5.13
Date: Wed, 02 Sep 2026 20:40:08 +0000
Message-ID: <559280.patch.a531ed641525@nixpkgs.nixlore.dev>
In-Reply-To: <559280@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280/commits/a531ed6415258ee1fb7e3da3629502bb7553dc16
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hacf-fr/renault-api/compare/v0.5.12...v0.5.13

Changelog: https://github.com/hacf-fr/renault-api/releases/tag/v0.5.13
---
 .../python-modules/renault-api/default.nix           | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/renault-api/default.nix b/pkgs/development/python-modules/renault-api/default.nix
index 86d6d6a4f489..b3714a1e6e44 100644
--- a/pkgs/development/python-modules/renault-api/default.nix
+++ b/pkgs/development/python-modules/renault-api/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   aiohttp,
-  aioresponses,
+  aiointercept,
   buildPythonPackage,
   click,
   cryptography,
@@ -12,21 +12,21 @@
   pyjwt,
   pytest-asyncio,
   pytestCheckHook,
-  syrupy,
+  syrupy_6,
   tabulate,
   typeguard,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "renault-api";
-  version = "0.5.12";
+  version = "0.5.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hacf-fr";
     repo = "renault-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XUrI03gr3U0wfEXLNGaxGil2tOfXrmeUUuH5lVKF0e0=";
+    hash = "sha256-+kzIPnz34uTjUQ9hksxr3RIEg0+/w+8BdoH+ruenzi0=";
   };
 
   build-system = [ poetry-core ];
@@ -47,10 +47,10 @@ buildPythonPackage (finalAttrs: {
   };
 
   nativeCheckInputs = [
-    aioresponses
+    aiointercept
     pytest-asyncio
     pytestCheckHook
-    syrupy
+    syrupy_6
     typeguard
   ]
   ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
