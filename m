From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cucumber-tag-expressions: 7.0.0 -> 8.1.0
Date: Sun, 25 Jan 2026 15:55:52 +0000
Message-ID: <483674.patch.0f9989d81486@nixpkgs.nixlore.dev>
In-Reply-To: <483674@nixpkgs.nixlore.dev>
References: <483674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483674/commits/0f9989d81486ebcd64e853c619d4ddcd15d91ed4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cucumber/tag-expressions/compare/v7.0.0...v8.1.0

Changelog: https://github.com/cucumber/tag-expressions/blob/v8.1.0/CHANGELOG.md
---
 .../cucumber-tag-expressions/default.nix              | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/cucumber-tag-expressions/default.nix b/pkgs/development/python-modules/cucumber-tag-expressions/default.nix
index c470b58b890b..dc11e4570d3f 100644
--- a/pkgs/development/python-modules/cucumber-tag-expressions/default.nix
+++ b/pkgs/development/python-modules/cucumber-tag-expressions/default.nix
@@ -5,27 +5,25 @@
   pytestCheckHook,
   pytest-html,
   pyyaml,
-  setuptools,
-  setuptools-scm,
+  uv-build,
 }:
 
 buildPythonPackage rec {
   pname = "cucumber-tag-expressions";
-  version = "7.0.0";
+  version = "8.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cucumber";
     repo = "tag-expressions";
     tag = "v${version}";
-    hash = "sha256-U8x7c4NeP9GdwormQD79RWcAA2B39Yvrf/Zk0xTUtNA=";
+    hash = "sha256-3uePEu+4StDP2IV3u/AUZLxxbVVegW7ZSUllWnXU8w0=";
   };
 
   sourceRoot = "${src.name}/python";
 
   build-system = [
-    setuptools
-    setuptools-scm
+    uv-build
   ];
 
   nativeCheckInputs = [
@@ -35,6 +33,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
+    changelog = "https://github.com/cucumber/tag-expressions/blob/${src.tag}/CHANGELOG.md";
     homepage = "https://github.com/cucumber/tag-expressions";
     description = "Provides tag-expression parser for cucumber/behave";
     license = lib.licenses.mit;
