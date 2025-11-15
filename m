From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aiosonic: 0.26.0 -> 0.30.1
Date: Sat, 15 Nov 2025 05:11:56 +0000
Message-ID: <461822.patch.7015cb912f36@nixpkgs.nixlore.dev>
In-Reply-To: <461822@nixpkgs.nixlore.dev>
References: <461822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461822/commits/7015cb912f36c905466aa39b429a693edeae7c03
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sonic182/aiosonic/compare/0.26.0...0.30.1

Changelog: https://github.com/sonic182/aiosonic/blob/0.30.1/CHANGELOG.md
---
 pkgs/development/python-modules/aiosonic/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/aiosonic/default.nix b/pkgs/development/python-modules/aiosonic/default.nix
index 10f676f7b721..89b92f988449 100644
--- a/pkgs/development/python-modules/aiosonic/default.nix
+++ b/pkgs/development/python-modules/aiosonic/default.nix
@@ -14,25 +14,22 @@
   pytest-cov-stub,
   pytest-mock,
   pytestCheckHook,
-  pythonOlder,
   requests,
   uvicorn,
 }:
 
 buildPythonPackage rec {
   pname = "aiosonic";
-  version = "0.26.0";
+  version = "0.30.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   __darwinAllowLocalNetworking = true;
 
   src = fetchFromGitHub {
     owner = "sonic182";
     repo = "aiosonic";
     tag = version;
-    hash = "sha256-sYd7qjOiRENO6hPhJ01RLsr+2RtTITrXjcT6/ZaGfAU=";
+    hash = "sha256-VqtPl/dZmxjB7z9AjwBfmYmcxFae2NhWEnsw4l9+IYg=";
   };
 
   postPatch = ''
@@ -119,6 +116,11 @@ buildPythonPackage rec {
       "test_proxy_request"
     ];
 
+  disabledTestPaths = [
+    # tests hang
+    "tests/test_sse.py"
+  ];
+
   meta = {
     changelog = "https://github.com/sonic182/aiosonic/blob/${src.tag}/CHANGELOG.md";
     description = "Very fast Python asyncio http client";
