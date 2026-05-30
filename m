From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygti: refactor
Date: Sat, 30 May 2026 05:39:05 +0000
Message-ID: <525848.patch.89022a166ed4@nixpkgs.nixlore.dev>
In-Reply-To: <525848@nixpkgs.nixlore.dev>
References: <525848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525848/commits/89022a166ed47edaa4f3c2889b7ec34f11ddcc72
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygti/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pygti/default.nix b/pkgs/development/python-modules/pygti/default.nix
index f557ffef4610..72ab3d972d5b 100644
--- a/pkgs/development/python-modules/pygti/default.nix
+++ b/pkgs/development/python-modules/pygti/default.nix
@@ -6,8 +6,9 @@
   hatch-vcs,
   aiohttp,
   pydantic,
-  pytz,
-  voluptuous,
+  aioresponses,
+  pytest-asyncio,
+  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -30,12 +31,13 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     aiohttp
     pydantic
-    pytz
-    voluptuous
   ];
 
-  # no tests implemented
-  doCheck = false;
+  nativeCheckInputs = [
+    aioresponses
+    pytest-asyncio
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [
     "pygti.auth"
