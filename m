From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pyglossary: remove versionCheckProgramArg
Date: Sun, 28 Dec 2025 08:31:10 +0000
Message-ID: <474745.patch.6769aa7af8bf@nixpkgs.nixlore.dev>
In-Reply-To: <474745@nixpkgs.nixlore.dev>
References: <474745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474745/commits/6769aa7af8bfe778566d88fee6b90288d73bdfb3
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per
https://github.com/NixOS/nixpkgs/commit/58fec82686298f1313ea598effd310507855b84f
---
 pkgs/development/python-modules/pyglossary/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyglossary/default.nix b/pkgs/development/python-modules/pyglossary/default.nix
index 933196e8bf24..876507482fc7 100644
--- a/pkgs/development/python-modules/pyglossary/default.nix
+++ b/pkgs/development/python-modules/pyglossary/default.nix
@@ -69,11 +69,6 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     versionCheckHook
   ];
-  env = {
-    # The default --help creates permission errors that may be confusing when
-    # observed in the build log.
-    versionCheckProgramArg = "--version";
-  };
 
   pythonImportsCheck = [
     "pyglossary"
