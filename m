From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.justbases: 0.15.2 -> 0.15.3
Date: Sat, 03 Oct 2026 00:09:15 +0000
Message-ID: <569625.patch.4a385f032ccb@nixpkgs.nixlore.dev>
In-Reply-To: <569625@nixpkgs.nixlore.dev>
References: <569625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569625/commits/4a385f032ccb0b9bbc2e72086f2d042180ae657c
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mulkieran/justbases/compare/v0.15.2...v0.15.3

Changelog: https://github.com/mulkieran/justbases/blob/v0.15.3/CHANGES.txt
---
 .../python-modules/justbases/default.nix          | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/justbases/default.nix b/pkgs/development/python-modules/justbases/default.nix
index 3a863a5de1e7..b7778ccfa8d6 100644
--- a/pkgs/development/python-modules/justbases/default.nix
+++ b/pkgs/development/python-modules/justbases/default.nix
@@ -2,24 +2,29 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  unittestCheckHook,
+  setuptools,
+  pytestCheckHook,
   hypothesis,
 }:
 
 buildPythonPackage rec {
   pname = "justbases";
-  version = "0.15.2";
-  format = "setuptools";
+  version = "0.15.3";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mulkieran";
     repo = "justbases";
     tag = "v${version}";
-    hash = "sha256-XraUh3beI2JqKPRHYN5W3Tn3gg0GJCwhnhHIOFdzh6U=";
+    hash = "sha256-5BiX6TD528PP+4fxHC73dmnQIZFRJmO+oH3kBs8TqVw=";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   nativeCheckInputs = [
-    unittestCheckHook
+    pytestCheckHook
     hypothesis
   ];
 
