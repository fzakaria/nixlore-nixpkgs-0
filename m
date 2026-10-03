From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.justbytes: 0.15.2 -> 0.15.3
Date: Sat, 03 Oct 2026 00:11:02 +0000
Message-ID: <569626.patch.6bea2954994b@nixpkgs.nixlore.dev>
In-Reply-To: <569626@nixpkgs.nixlore.dev>
References: <569626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569626/commits/6bea2954994bd1bb2f8de7bae5e15dbf95467ed4
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mulkieran/justbytes/compare/v0.15.2...v0.15.3
---
 .../python-modules/justbytes/default.nix      | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/justbytes/default.nix b/pkgs/development/python-modules/justbytes/default.nix
index a62120d180ea..87f4d3ea62ca 100644
--- a/pkgs/development/python-modules/justbytes/default.nix
+++ b/pkgs/development/python-modules/justbytes/default.nix
@@ -2,26 +2,34 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   justbases,
-  unittestCheckHook,
+  pytestCheckHook,
   hypothesis,
 }:
 
 buildPythonPackage rec {
   pname = "justbytes";
-  version = "0.15.2";
-  format = "setuptools";
+  version = "0.15.3";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mulkieran";
     repo = "justbytes";
     tag = "v${version}";
-    hash = "sha256-+jwIK1ZU+j58VoOfZAm7GdFy7KHU28khwzxhYhcws74=";
+    hash = "sha256-Ardkinh5l0ud57MWLc+ii0xPwo1MgXIioYDrr8jC0ds=";
   };
 
-  propagatedBuildInputs = [ justbases ];
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    justbases
+  ];
+
   nativeCheckInputs = [
-    unittestCheckHook
+    pytestCheckHook
     hypothesis
   ];
 
