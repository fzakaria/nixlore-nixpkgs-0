From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-subprocess: 1.5.4 -> 1.6.0
Date: Tue, 12 May 2026 19:05:23 +0000
Message-ID: <519516.patch.bc33f9584f03@nixpkgs.nixlore.dev>
In-Reply-To: <519516@nixpkgs.nixlore.dev>
References: <519516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519516/commits/bc33f9584f03f2e8bee360c7b965f7c908fcb73c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aklajnert/pytest-subprocess/compare/1.5.4...1.6.0

Changelog: https://github.com/aklajnert/pytest-subprocess/blob/1.6.0/HISTORY.rst
---
 .../python-modules/pytest-subprocess/default.nix   | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-subprocess/default.nix b/pkgs/development/python-modules/pytest-subprocess/default.nix
index b46373b85b9b..bdb8d2ef8591 100644
--- a/pkgs/development/python-modules/pytest-subprocess/default.nix
+++ b/pkgs/development/python-modules/pytest-subprocess/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   setuptools,
   pytest,
   pytestCheckHook,
@@ -16,25 +15,16 @@
 
 buildPythonPackage rec {
   pname = "pytest-subprocess";
-  version = "1.5.4";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aklajnert";
     repo = "pytest-subprocess";
     tag = version;
-    hash = "sha256-TFTY6enuyzQx0U+qHVde71VHqVa0oEGbSJUwhMAsI7Q=";
+    hash = "sha256-zPKExIrCt8ZwhKGU0l3tyTcDhRIGPSiM8OWy5cpmsuE=";
   };
 
-  patches = [
-    # https://github.com/aklajnert/pytest-subprocess/pull/202
-    (fetchpatch {
-      name = "fix-test_any_matching_program.patch";
-      url = "https://github.com/aklajnert/pytest-subprocess/commit/14c571b9b72a7b7e429189a9455fc715e6f0dbce.patch";
-      hash = "sha256-xDj5KSyv+JXRuMoUKpIr5oDN9y8V14LApRXbzNi9HI8=";
-    })
-  ];
-
   build-system = [ setuptools ];
 
   buildInputs = [ pytest ];
