From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.mdformat-beautysh: 0.1.1 -> 1.0.0
Date: Wed, 05 Nov 2025 19:57:12 +0000
Message-ID: <458919.patch.8e88d6a868ae@nixpkgs.nixlore.dev>
In-Reply-To: <458919@nixpkgs.nixlore.dev>
References: <458919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458919/commits/8e88d6a868aeb591bae3575aeeb0b7240e687e0e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hukkin/mdformat-beautysh/compare/0.1.1...1.0.0

Changelog: https://github.com/hukkin/mdformat-beautysh/releases/tag/1.0.0
---
 .../python-modules/mdformat-beautysh/default.nix     | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/mdformat-beautysh/default.nix b/pkgs/development/python-modules/mdformat-beautysh/default.nix
index 2b5d8fd23fab..015b26f27b87 100644
--- a/pkgs/development/python-modules/mdformat-beautysh/default.nix
+++ b/pkgs/development/python-modules/mdformat-beautysh/default.nix
@@ -8,26 +8,23 @@
   mdit-py-plugins,
   poetry-core,
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "mdformat-beautysh";
-  version = "0.1.1";
+  version = "1.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "hukkin";
     repo = "mdformat-beautysh";
     tag = version;
-    hash = "sha256-mH9PN6QsPmnIzh/0vxa+5mYLzANUHRruXC0ql4h8myw=";
+    hash = "sha256-Wzwy2FSknohmgrZ/ACliBDD2lOaQKKHyacAL57Ci3SU=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     beautysh
     mdformat
     mdformat-gfm
@@ -41,6 +38,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Mdformat plugin to beautify Bash scripts";
     homepage = "https://github.com/hukkin/mdformat-beautysh";
+    changelog = "https://github.com/hukkin/mdformat-beautysh/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ aldoborrero ];
   };
