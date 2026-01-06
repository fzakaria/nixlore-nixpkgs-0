From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.blosc2: 3.11.1 -> 3.12.2
Date: Tue, 06 Jan 2026 02:02:12 +0000
Message-ID: <477340.patch.a3c47473024e@nixpkgs.nixlore.dev>
In-Reply-To: <477340@nixpkgs.nixlore.dev>
References: <477340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477340/commits/a3c47473024e5ad91f73dba400feadedc7ba4975
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes disabled tests on Python 3.14

CHANGELOG: https://github.com/Blosc/python-blosc2/releases/tag/v3.12.2
DIFF: https://github.com/Blosc/python-blosc2/compare/v3.11.1...v3.12.2
---
 pkgs/development/python-modules/blosc2/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/blosc2/default.nix b/pkgs/development/python-modules/blosc2/default.nix
index 96acacf62d25..8e835b2e1a37 100644
--- a/pkgs/development/python-modules/blosc2/default.nix
+++ b/pkgs/development/python-modules/blosc2/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
 
   # build-system
   cmake,
@@ -32,14 +33,14 @@
 
 buildPythonPackage rec {
   pname = "blosc2";
-  version = "3.11.1";
+  version = "3.12.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Blosc";
     repo = "python-blosc2";
     tag = "v${version}";
-    hash = "sha256-n+DSBzb3XXzMEqx8ApFLymU1/IPZTcEFgRarvmYkZVY=";
+    hash = "sha256-t2tf8s2WwG4vEQbh8HACMtUjVrwmGby1yKd+IlL39PY=";
   };
 
   nativeBuildInputs = [
@@ -78,6 +79,10 @@ buildPythonPackage rec {
   disabledTests = [
     # attempts external network requests
     "test_with_remote"
+  ]
+  ++ lib.optionals (pythonAtLeast "3.14") [
+    # https://github.com/Blosc/python-blosc2/issues/551
+    "test_expand_dims"
   ];
 
   passthru.c-blosc2 = c-blosc2;
