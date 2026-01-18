From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] python3Packages.roman-numerals: 3.1.0 -> 4.1.0
Date: Sun, 18 Jan 2026 01:18:03 +0000
Message-ID: <481193.patch.46dc97fc2b58@nixpkgs.nixlore.dev>
In-Reply-To: <481193@nixpkgs.nixlore.dev>
References: <481193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481193/commits/46dc97fc2b583e765f19340e78bc87a5861bed00
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/AA-Turner/roman-numerals/blob/4.1.0/CHANGES.rst
---
 .../python-modules/roman-numerals/default.nix | 20 +++----------------
 1 file changed, 3 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/roman-numerals/default.nix b/pkgs/development/python-modules/roman-numerals/default.nix
index 0f93f3cc16b9..ba261d9ca6fc 100644
--- a/pkgs/development/python-modules/roman-numerals/default.nix
+++ b/pkgs/development/python-modules/roman-numerals/default.nix
@@ -2,37 +2,23 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   flit-core,
   pytestCheckHook,
-  sphinx,
 }:
 
 buildPythonPackage rec {
   pname = "roman-numerals";
-  version = "3.1.0";
+  version = "4.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AA-Turner";
     repo = "roman-numerals";
     tag = "v${version}";
-    hash = "sha256-YLF09jYwXq48iMvmqbj/cocYJPp7RsCXzbN0DV9gpis=";
+    hash = "sha256-v+aPIcsggjRJ3l6Xfw97b3zcqpyWNY4XWy2+5aWyitY=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/AA-Turner/roman-numerals/commit/cc8ec3aca53c9246965500f8fc14aee636fd5307.patch";
-      hash = "sha256-zSnJ3DP0hdwhKkFzPWZGJNn1OzwLBF3W8Q6KzwX4Ap4=";
-    })
-  ];
-
-  postPatch = ''
-    ls -lah
-    cp LICENCE.rst python/
-
-    cd python
-  '';
+  sourceRoot = "${src.name}/python";
 
   build-system = [ flit-core ];
 
