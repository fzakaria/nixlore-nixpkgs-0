From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] python3Packages.executing: 2.2.0 -> 2.2.1
Date: Tue, 18 Nov 2025 01:10:43 +0000
Message-ID: <462746.patch.5521119ae875@nixpkgs.nixlore.dev>
In-Reply-To: <462746@nixpkgs.nixlore.dev>
References: <462746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462746/commits/5521119ae87548e57650d8ba738e3d2992ebe4cf
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/alexmojaki/executing/compare/v2.2.0...v2.2.1
---
 .../python-modules/executing/default.nix       | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/executing/default.nix b/pkgs/development/python-modules/executing/default.nix
index edf61a807868..9aa684389e96 100644
--- a/pkgs/development/python-modules/executing/default.nix
+++ b/pkgs/development/python-modules/executing/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   pythonAtLeast,
   pythonOlder,
 
@@ -19,26 +18,16 @@
 
 buildPythonPackage rec {
   pname = "executing";
-  version = "2.2.0";
+  version = "2.2.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "alexmojaki";
     repo = "executing";
     rev = "v${version}";
-    hash = "sha256-2BT4VTZBAJx8Gk4qTTyhSoBMjJvKzmL4PO8IfTpN+2g=";
+    hash = "sha256-UlXuXBW9TmJ0xG/0yMdx8EDQDSzVgtsgFJIj/O7pmio=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "pytest-8.4.1-compat.patch";
-      url = "https://github.com/alexmojaki/executing/commit/fae0dd2f4bd0e74b8a928e19407fd4167f4b2295.patch";
-      hash = "sha256-ccYBeP4yXf3U4sRyeGUYhLz7QHbXFiMviQ1n+AIVMdo=";
-    })
-  ];
-
   build-system = [
     setuptools
     setuptools-scm
@@ -59,9 +48,6 @@ buildPythonPackage rec {
     # if the test runs fast enough. That makes the test flaky when
     # running on slow systems or cross- / emulated building
     "test_many_source_for_filename_calls"
-
-    # https://github.com/alexmojaki/executing/issues/91
-    "test_exception_catching"
   ];
 
   pythonImportsCheck = [ "executing" ];
