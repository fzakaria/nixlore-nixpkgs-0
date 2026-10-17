From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fumis: skip failing test
Date: Sat, 17 Oct 2026 03:28:21 +0000
Message-ID: <575107.patch.141ecc84d124@nixpkgs.nixlore.dev>
In-Reply-To: <575107@nixpkgs.nixlore.dev>
References: <575107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575107/commits/141ecc84d1245864ff0365ce402ccc1c52dcbe30
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fumis/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/fumis/default.nix b/pkgs/development/python-modules/fumis/default.nix
index df2b4cee5919..ddbb4b6cf589 100644
--- a/pkgs/development/python-modules/fumis/default.nix
+++ b/pkgs/development/python-modules/fumis/default.nix
@@ -4,6 +4,7 @@
   aioresponses,
   awesomeversion,
   buildPythonPackage,
+  click,
   fetchFromGitHub,
   mashumaro,
   orjson,
@@ -57,6 +58,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     aioresponses
+    click
     pytest-asyncio
     pytest-cov-stub
     pytestCheckHook
@@ -64,6 +66,11 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
+  disabledTests = [
+    # https://github.com/frenck/python-fumis/issues/807
+    "test_cli_structure"
+  ];
+
   pythonImportsCheck = [ "fumis" ];
 
   meta = {
