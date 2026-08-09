From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-backoff: 2.3.1 -> 2.4.0
Date: Sun, 09 Aug 2026 23:47:49 +0000
Message-ID: <550947.patch.8850290aecfc@nixpkgs.nixlore.dev>
In-Reply-To: <550947@nixpkgs.nixlore.dev>
References: <550947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550947/commits/8850290aecfc4b517f3640e0a1d8361392b7e89e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-backoff/backoff/compare/v2.3.1...v2.4.0

Changelog: https://github.com/python-backoff/backoff/blob/v2.4.0/CHANGELOG.md
---
 .../python-modules/python-backoff/default.nix          | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/python-backoff/default.nix b/pkgs/development/python-modules/python-backoff/default.nix
index 810c0e03fe3f..33b601ecdf7d 100644
--- a/pkgs/development/python-modules/python-backoff/default.nix
+++ b/pkgs/development/python-modules/python-backoff/default.nix
@@ -1,5 +1,6 @@
 {
   buildPythonPackage,
+  dirty-equals,
   fetchFromGitHub,
   hatchling,
   lib,
@@ -11,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-backoff";
-  version = "2.3.1";
+  version = "2.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-backoff";
     repo = "backoff";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Os20Gz+uWaEdUPPF9/tT7LNxbmN0W/tuzVZa3H+ZG2A=";
+    hash = "sha256-qrPlszLO5eSYjZi638yH2hUV5zASgzMmiGKsEKGlLEA=";
   };
 
   build-system = [ hatchling ];
@@ -26,16 +27,13 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "backoff" ];
 
   nativeCheckInputs = [
+    dirty-equals
     pytest-asyncio
     pytestCheckHook
     requests
     responses
   ];
 
-  pytestFlags = [
-    "-Wignore::pytest.PytestRemovedIn10Warning"
-  ];
-
   meta = {
     changelog = "https://github.com/python-backoff/backoff/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Python library providing function decorators for configurable backoff and retry";
