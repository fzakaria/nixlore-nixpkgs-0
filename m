From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.rapidfuzz: 3.14.5 -> 3.14.6
Date: Sun, 25 Oct 2026 17:13:53 +0000
Message-ID: <578903.patch.8b92bae29b86@nixpkgs.nixlore.dev>
In-Reply-To: <578903@nixpkgs.nixlore.dev>
References: <578903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578903/commits/8b92bae29b86b8ca4583d38cc1280bca930e6d35
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/maxbachmann/RapidFuzz/compare/v3.14.5...v3.14.6

Changelog: https://github.com/maxbachmann/RapidFuzz/blob/v3.14.6/CHANGELOG.rst
---
 .../python-modules/rapidfuzz/default.nix       | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/rapidfuzz/default.nix b/pkgs/development/python-modules/rapidfuzz/default.nix
index 70dd56e9c192..741e398e5a33 100644
--- a/pkgs/development/python-modules/rapidfuzz/default.nix
+++ b/pkgs/development/python-modules/rapidfuzz/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   clang-tools,
   cmake,
   cython,
@@ -19,28 +18,23 @@
 
 buildPythonPackage rec {
   pname = "rapidfuzz";
-  version = "3.14.5";
+  version = "3.14.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "maxbachmann";
     repo = "RapidFuzz";
     tag = "v${version}";
-    hash = "sha256-wF7eeSD6GQfN0EOwDvrgjMqN5u2wxXFlktQS7nIKgkU=";
+    hash = "sha256-yE0YH7WVjULPoxAp5keYIy5/kzdDxpWyHFSMObtCiXA=";
   };
 
-  patches = [
-    (fetchpatch {
-      # https://github.com/rapidfuzz/RapidFuzz/pull/486
-      name = "support-taskflow-4.1.0.patch";
-      url = "https://github.com/rapidfuzz/RapidFuzz/commit/76fa54bf8c3f2d24879ca1966ea98bbba7b3c9d6.patch";
-      hash = "sha256-hJZtYNLSqK5NgcBAcvrf9NPh3Z0+pSlyy0W+uJ96kBQ=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "Cython >=3.1.6, <3.3.0" "Cython >=3.1.6"
+
+    # https://github.com/rapidfuzz/RapidFuzz/commit/377d0c0ace35bbb4683180ebf110414dfff11abb
+    substituteInPlace tests/distance/test_init.py \
+      --replace-fail 'str_len = 2**32' 'str_len = 2**32 - 1'
   '';
 
   build-system = [
