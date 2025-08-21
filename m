From: "Liam Murphy" <liampm32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] charset-normalizer: fix build with pypy
Date: Thu, 21 Aug 2025 22:49:43 +0000
Message-ID: <435696.patch.759bde0737f8@nixpkgs.nixlore.dev>
In-Reply-To: <435696@nixpkgs.nixlore.dev>
References: <435696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435696/commits/759bde0737f829ba6ddab4ec245761179827fcd0
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mypyc cannot be run with pypy, so disable it when pypy is in use.
---
 .../python-modules/charset-normalizer/default.nix          | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/charset-normalizer/default.nix b/pkgs/development/python-modules/charset-normalizer/default.nix
index 61cfd11b077f..e110b8d41cb2 100644
--- a/pkgs/development/python-modules/charset-normalizer/default.nix
+++ b/pkgs/development/python-modules/charset-normalizer/default.nix
@@ -3,6 +3,7 @@
   aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
+  isPyPy,
   mypy,
   pytestCheckHook,
   requests,
@@ -23,12 +24,12 @@ buildPythonPackage rec {
   };
 
   build-system = [
-    mypy
     setuptools
     setuptools-scm
-  ];
+  ]
+  ++ lib.optionals (!isPyPy) [ mypy ];
 
-  env.CHARSET_NORMALIZER_USE_MYPYC = "1";
+  env.CHARSET_NORMALIZER_USE_MYPYC = !isPyPy;
 
   nativeCheckInputs = [ pytestCheckHook ];
 
