From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cypari: 2.5.6 -> 2.5.7
Date: Wed, 21 Oct 2026 03:49:32 +0000
Message-ID: <576667.patch.2b65cfceaecf@nixpkgs.nixlore.dev>
In-Reply-To: <576667@nixpkgs.nixlore.dev>
References: <576667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576667/commits/2b65cfceaecf2418a27b5b30314e75602ab4c85d
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cypari/default.nix           | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/cypari/default.nix b/pkgs/development/python-modules/cypari/default.nix
index 9e04fcceb87e..04eaeade3a74 100644
--- a/pkgs/development/python-modules/cypari/default.nix
+++ b/pkgs/development/python-modules/cypari/default.nix
@@ -5,7 +5,6 @@
   buildPythonPackage,
   nix-update-script,
   fetchurl,
-  fetchpatch,
 
   # build-time dependencies
   setuptools,
@@ -33,23 +32,21 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cypari";
-  version = "2.5.6";
+  version = "2.5.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "3-manifolds";
     repo = "CyPari";
     tag = "${finalAttrs.version}_as_released";
-    hash = "sha256-pzxnrWkoPW7fpxLbUQ+drIrdrjqaAiNnDfe9ky2IxaA=";
+    hash = "sha256-t8nuov7BZNSEd5ReIKsArtLvwh7BWs7rfaTswdypKgg=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "fix-build-with-cython-3_1.patch";
-      url = "https://github.com/3-manifolds/CyPari/compare/17bf39dc4508f2e46de75b95c65982c627652b60...d6cb914d2bdc74a51cc2a9136204ebf47b3e7369.diff";
-      hash = "sha256-c8sq80mYSMMvgFh7RXYwKcqwI7iVRQsm/8yaIL0+PHQ=";
-    })
-  ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'requires = ["setuptools", "wheel", "cython==3.2.3"]' \
+                     'requires = ["setuptools", "wheel", "cython"]'
+  '';
 
   preBuild = ''
     mkdir libcache
