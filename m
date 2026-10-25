From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pytest-mock: 3.15.1 -> 3.17.0
Date: Sun, 25 Oct 2026 17:19:26 +0000
Message-ID: <578907.patch.2dc69778512c@nixpkgs.nixlore.dev>
In-Reply-To: <578907@nixpkgs.nixlore.dev>
References: <578907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578907/commits/2dc69778512cc4b5510b9ef975e27134d4bcc39e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytest-dev/pytest-mock/compare/v3.15.1...v3.17.0

Changelog: https://github.com/pytest-dev/pytest-mock/blob/v3.17.0/CHANGELOG.rst
---
 .../python-modules/pytest-mock/default.nix          | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-mock/default.nix b/pkgs/development/python-modules/pytest-mock/default.nix
index f6a89f265a05..00e5835f8b6a 100644
--- a/pkgs/development/python-modules/pytest-mock/default.nix
+++ b/pkgs/development/python-modules/pytest-mock/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   pytest,
   pytest-asyncio,
   pytestCheckHook,
@@ -12,24 +11,16 @@
 
 buildPythonPackage rec {
   pname = "pytest-mock";
-  version = "3.15.1";
+  version = "3.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytest-dev";
     repo = "pytest-mock";
     tag = "v${version}";
-    hash = "sha256-9h5/cssWs4F0LKnFLjWDsEjB2AYczLvnSjiUdsaEcBQ=";
+    hash = "sha256-scJGIydFhvg9R6BPjlWkrpAaYvSuQMj7yQm3gwvRGCQ=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "pytest-9.1-compat.patch";
-      url = "https://github.com/pytest-dev/pytest-mock/commit/1d42981a1577207db5919852f30ef08c97208496.patch";
-      hash = "sha256-9/vQi/VvZRrIUSq1e90MvLB0idkc+tT4R6q1Ut4HKnY=";
-    })
-  ];
-
   build-system = [
     setuptools
     setuptools-scm
