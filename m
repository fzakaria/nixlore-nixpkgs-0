From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.groq: 0.19.0 -> 0.30.0
Date: Mon, 21 Jul 2025 15:01:28 +0000
Message-ID: <427171.patch.ce24610a3458@nixpkgs.nixlore.dev>
In-Reply-To: <427171@nixpkgs.nixlore.dev>
References: <427171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427171/commits/ce24610a345815421d92530fda99ead8da0eb682
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/groq/groq-python/releases/tag/v0.30.0
---
 .../python-modules/groq/default.nix           | 23 ++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/groq/default.nix b/pkgs/development/python-modules/groq/default.nix
index 3ec7c21fd9cd..8e77c427b65f 100644
--- a/pkgs/development/python-modules/groq/default.nix
+++ b/pkgs/development/python-modules/groq/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  aiohttp,
   anyio,
   buildPythonPackage,
   dirty-equals,
@@ -7,10 +8,12 @@
   fetchFromGitHub,
   hatch-fancy-pypi-readme,
   hatchling,
+  httpx-aiohttp,
   httpx,
   nest-asyncio,
   pydantic,
   pytest-asyncio,
+  pytest-xdist,
   pytestCheckHook,
   respx,
   sniffio,
@@ -19,16 +22,22 @@
 
 buildPythonPackage rec {
   pname = "groq";
-  version = "0.19.0";
+  version = "0.30.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "groq";
     repo = "groq-python";
     tag = "v${version}";
-    hash = "sha256-+1us/LPQEMeswxxHvydfTCod+RimUD2lKtlAZ3pDZOA=";
+    hash = "sha256-URjfgZC+6YIY7SBfaOmDavQ73YWAqHf9KHunyvniy2E=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "hatchling==1.26.3" \
+      "hatchling>=1.26.3"
+  '';
+
   build-system = [
     hatch-fancy-pypi-readme
     hatchling
@@ -43,13 +52,21 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
+  optional-dependencies = {
+    aiohttp = [
+      aiohttp
+      httpx-aiohttp
+    ];
+  };
+
   nativeCheckInputs = [
     dirty-equals
     nest-asyncio
     pytest-asyncio
+    pytest-xdist
     pytestCheckHook
     respx
-  ];
+  ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   pythonImportsCheck = [ "groq" ];
 
