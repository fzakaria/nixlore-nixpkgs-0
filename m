From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pysigma: 1.0.2 -> 1.1.0
Date: Sun, 11 Jan 2026 12:54:33 +0000
Message-ID: <479015.patch.47078a2dc5ae@nixpkgs.nixlore.dev>
In-Reply-To: <479015@nixpkgs.nixlore.dev>
References: <479015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479015/commits/47078a2dc5aebeae01f1e9c6148192cc0f0eeb80
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SigmaHQ/pySigma/compare/v1.0.2...v1.1.0

Changelog: https://github.com/SigmaHQ/pySigma/releases/tag/v1.1.0
---
 pkgs/development/python-modules/pysigma/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pysigma/default.nix b/pkgs/development/python-modules/pysigma/default.nix
index a635a6135f9c..b6a38524766a 100644
--- a/pkgs/development/python-modules/pysigma/default.nix
+++ b/pkgs/development/python-modules/pysigma/default.nix
@@ -16,16 +16,16 @@
   writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pysigma";
-  version = "1.0.2";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SigmaHQ";
     repo = "pySigma";
-    tag = "v${version}";
-    hash = "sha256-s/czHIwQzcDvK6PBEFflYnT0S97qDUoYiH5ZPlnhMGE=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+YyRfEhPRZLIo9T4mpYL5a/37CwWxAcuEOF+coR7erM=";
   };
 
   pythonRelaxDeps = [
@@ -72,8 +72,8 @@ buildPythonPackage rec {
   meta = {
     description = "Library to parse and convert Sigma rules into queries";
     homepage = "https://github.com/SigmaHQ/pySigma";
-    changelog = "https://github.com/SigmaHQ/pySigma/releases/tag/${src.tag}";
+    changelog = "https://github.com/SigmaHQ/pySigma/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.lgpl21Only;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
