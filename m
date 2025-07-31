From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python3Packages.wn: use writableTmpDirAsHomeHook and drop pytest-benchmark
Date: Thu, 31 Jul 2025 12:36:36 +0000
Message-ID: <429835.patch.d422e09510a5@nixpkgs.nixlore.dev>
In-Reply-To: <429835@nixpkgs.nixlore.dev>
References: <429835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429835/commits/d422e09510a53c812590d524dea72aaac82bc6d2
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No point pulling in pytest-benchmark just to not use it
---
 pkgs/development/python-modules/wn/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/wn/default.nix b/pkgs/development/python-modules/wn/default.nix
index fb4ed5d5e51f..31d1138fa7aa 100644
--- a/pkgs/development/python-modules/wn/default.nix
+++ b/pkgs/development/python-modules/wn/default.nix
@@ -2,13 +2,14 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pytestCheckHook,
-  pytest-benchmark,
   pythonOlder,
   hatchling,
   httpx,
   tomli,
   starlette,
+
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -37,16 +38,13 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    writableTmpDirAsHomeHook
     pytestCheckHook
-    pytest-benchmark
   ]
   ++ optional-dependencies.web;
 
-  pytestFlags = [ "--benchmark-disable" ];
-
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
+  # probably not worth spending time on plus require additional dependencies
+  disabledTestPaths = [ "bench/" ];
 
   pythonImportsCheck = [ "wn" ];
 
