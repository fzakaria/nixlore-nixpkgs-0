From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiocomelit: 3.0.0 -> 3.0.2
Date: Wed, 18 Nov 2026 13:58:18 +0000
Message-ID: <589924.patch.c9ab1eb366a8@nixpkgs.nixlore.dev>
In-Reply-To: <589924@nixpkgs.nixlore.dev>
References: <589924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589924/commits/c9ab1eb366a8d42082f5851e28c45e4d3585cb4b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/chemelli74/aiocomelit/blob/v3.0.2/CHANGELOG.md
---
 .../python-modules/aiocomelit/default.nix         | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiocomelit/default.nix b/pkgs/development/python-modules/aiocomelit/default.nix
index f10cfccc5124..8c6c5aafbd12 100644
--- a/pkgs/development/python-modules/aiocomelit/default.nix
+++ b/pkgs/development/python-modules/aiocomelit/default.nix
@@ -7,6 +7,8 @@
   fetchFromGitHub,
   orjson,
   pint,
+  pytest-asyncio,
+  pytest-cov-stub,
   pytestCheckHook,
   setuptools,
   writableTmpDirAsHomeHook,
@@ -14,16 +16,23 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiocomelit";
-  version = "3.0.0";
+  version = "3.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chemelli74";
     repo = "aiocomelit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Kv7ogAH5lT4XhYS595JdOL2JexIdA+6nrsP5wvWbxvA=";
+    hash = "sha256-pjCjlgL/KqCDh/s2ALuf0xU90hsonae1j1E3KqGhnbM=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools>=84.2.1" "setuptools"
+  '';
+
+  pythonRelaxDeps = [ "orjson" ];
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -35,6 +44,8 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     aioresponses
     anyio
+    pytest-asyncio
+    pytest-cov-stub
     pytestCheckHook
     writableTmpDirAsHomeHook
   ];
