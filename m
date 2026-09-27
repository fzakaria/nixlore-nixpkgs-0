From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.cleanit: 0.4.9 -> 0.5.1
Date: Sun, 27 Sep 2026 10:19:53 +0000
Message-ID: <567423.patch.6e77c80a4fe9@nixpkgs.nixlore.dev>
In-Reply-To: <567423@nixpkgs.nixlore.dev>
References: <567423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567423/commits/6e77c80a4fe989a8bbbeb4e2e09fa34cc6653bfd
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ratoaq2/cleanit/releases/tag/0.5.1
---
 .../python-modules/cleanit/default.nix         | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/cleanit/default.nix b/pkgs/development/python-modules/cleanit/default.nix
index cd7845b5750c..a55423cbe152 100644
--- a/pkgs/development/python-modules/cleanit/default.nix
+++ b/pkgs/development/python-modules/cleanit/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 
   # build dependencies
-  poetry-core,
+  hatchling,
 
   # dependencies
   appdirs,
@@ -19,19 +19,19 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cleanit";
-  version = "0.4.9";
+  version = "0.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ratoaq2";
     repo = "cleanit";
-    tag = version;
-    hash = "sha256-5fzBcOr6PGp847S7qLsXgYKxPcGW4mM5B5QNBSvH7BM=";
+    tag = finalAttrs.version;
+    hash = "sha256-3jhiEUgugCYTykr0nwyyM+S9puqIZYuaPZ9H9BF3vFg=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [
     appdirs
@@ -43,8 +43,6 @@ buildPythonPackage rec {
     pyyaml
   ];
 
-  pythonRelaxDeps = [ "chardet" ];
-
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "cleanit" ];
@@ -52,9 +50,9 @@ buildPythonPackage rec {
   meta = {
     description = "Command line tool that helps you to keep your subtitles clean";
     homepage = "https://github.com/ratoaq2/cleanit";
-    changelog = "https://github.com/ratoaq2/cleanit/releases/tag/${src.tag}";
+    changelog = "https://github.com/ratoaq2/cleanit/blob/${finalAttrs.src.rev}/HISTORY.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ eljamm ];
     mainProgram = "cleanit";
   };
-}
+})
