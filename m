From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.hueble: 2.1.1 -> 2.2.0
Date: Fri, 27 Mar 2026 18:24:16 +0000
Message-ID: <504187.patch.9a40c93398a3@nixpkgs.nixlore.dev>
In-Reply-To: <504187@nixpkgs.nixlore.dev>
References: <504187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504187/commits/9a40c93398a31c0efd731dfe8c410416161a8567
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/flip-dots/HueBLE/compare/v2.1.1...v2.2.0

Changelog: https://github.com/flip-dots/HueBLE/blob/v2.2.0/CHANGELOG.rst
---
 pkgs/development/python-modules/hueble/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/hueble/default.nix b/pkgs/development/python-modules/hueble/default.nix
index c7d168fddc34..883ff3f88446 100644
--- a/pkgs/development/python-modules/hueble/default.nix
+++ b/pkgs/development/python-modules/hueble/default.nix
@@ -5,18 +5,20 @@
   setuptools,
   bleak,
   bleak-retry-connector,
+  pytest-asyncio,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "hueble";
-  version = "2.1.1";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "flip-dots";
     repo = "HueBLE";
     tag = "v${version}";
-    hash = "sha256-CMipY44tfuOQE2P77mH44stevg1IOd0MeF+cS6jkPnw=";
+    hash = "sha256-BokZeQMgOseIlxs4u5BpYmGLKCM5IwSCvV8ic0ZVIeI=";
   };
 
   build-system = [ setuptools ];
@@ -28,8 +30,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "HueBLE" ];
 
-  # upstream has no tests
-  doCheck = false;
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
 
   meta = {
     changelog = "https://github.com/flip-dots/HueBLE/blob/${src.tag}/CHANGELOG.rst";
