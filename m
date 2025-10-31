From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/64] python3Packages.py-melissa-climate: 2.1.4 -> 3.0.2
Date: Fri, 31 Oct 2025 22:50:22 +0000
Message-ID: <457380.patch.b503f7297398@nixpkgs.nixlore.dev>
In-Reply-To: <457380@nixpkgs.nixlore.dev>
References: <457380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457380/commits/b503f729739814c608c25ac6e7a7cf70f6e834ce
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kennedyshead/py-melissa-climate/compare/2.1.4...v3.0.2

Changelog: https://github.com/kennedyshead/py-melissa-climate/releases/tag/v3.0.0
           https://github.com/kennedyshead/py-melissa-climate/releases/tag/v3.0.1
           https://github.com/kennedyshead/py-melissa-climate/releases/tag/v3.0.2
---
 .../py-melissa-climate/default.nix            | 27 +++++--------------
 1 file changed, 6 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/py-melissa-climate/default.nix b/pkgs/development/python-modules/py-melissa-climate/default.nix
index dc66538400e2..f1167d2b04a4 100644
--- a/pkgs/development/python-modules/py-melissa-climate/default.nix
+++ b/pkgs/development/python-modules/py-melissa-climate/default.nix
@@ -4,52 +4,37 @@
   fetchFromGitHub,
   setuptools,
   aiohttp,
-  requests,
-  requests-futures,
+  pytest-asyncio,
   pytestCheckHook,
-  mock,
 }:
 
 buildPythonPackage rec {
   pname = "py-melissa-climate";
-  version = "2.1.4";
+  version = "3.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kennedyshead";
     repo = "py-melissa-climate";
-    tag = version;
-    hash = "sha256-zYr+nKdO+lCLLYGSvY16MUs8TxbWcyaoQk9cwNQ704Y=";
+    tag = "v${version}";
+    hash = "sha256-VSKSa7K2fF6NMLN39HzkqK7/9vGHmmmPFw6mIiJNZ84=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail "setup_requires=['setuptools-markdown']," ""
-  '';
-
   build-system = [ setuptools ];
 
   dependencies = [
     aiohttp
-    requests
-    requests-futures
   ];
 
   nativeCheckInputs = [
-    mock
+    pytest-asyncio
     pytestCheckHook
   ];
 
-  disabledTests = [
-    # Disable failing tests due to upstream bugs
-    "test_have_connection"
-    "test_send"
-    "test_send_ok"
-  ];
-
   pythonImportsCheck = [ "melissa" ];
 
   meta = {
+    changelog = "https://github.com/kennedyshead/py-melissa-climate/releases/tag/${src.tag}";
     description = "API wrapper for Melissa Climate";
     homepage = "https://github.com/kennedyshead/py-melissa-climate";
     license = lib.licenses.mit;
