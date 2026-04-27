From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rapidfuzz: 3.14.3 -> 3.14.5
Date: Mon, 27 Apr 2026 14:38:29 +0000
Message-ID: <514055.patch.0c28304e2685@nixpkgs.nixlore.dev>
In-Reply-To: <514055@nixpkgs.nixlore.dev>
References: <514055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514055/commits/0c28304e2685e4e2726d0e46b6c9258810e1c39d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/maxbachmann/RapidFuzz/compare/v3.14.3...v3.14.5

Changelog: https://github.com/maxbachmann/RapidFuzz/blob/v3.14.5/CHANGELOG.rst
---
 .../python-modules/rapidfuzz/default.nix      | 22 +++----------------
 1 file changed, 3 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/rapidfuzz/default.nix b/pkgs/development/python-modules/rapidfuzz/default.nix
index d7aa61ab488e..64d39f70ac98 100644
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
@@ -19,34 +18,19 @@
 
 buildPythonPackage rec {
   pname = "rapidfuzz";
-  version = "3.14.3";
+  version = "3.14.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "maxbachmann";
     repo = "RapidFuzz";
     tag = "v${version}";
-    hash = "sha256-DOXeZaD21Qsum4brBlMSFcBAUbNEOgCXc6AqEboP1e4=";
+    hash = "sha256-wF7eeSD6GQfN0EOwDvrgjMqN5u2wxXFlktQS7nIKgkU=";
   };
 
-  patches = [
-    # https://github.com/rapidfuzz/RapidFuzz/pull/463
-    (fetchpatch {
-      name = "support-taskflow-3.11.0.patch";
-      url = "https://github.com/rapidfuzz/RapidFuzz/commit/0ef2a4980c41b852283e6db7a747a1632307c75e.patch";
-      hash = "sha256-xb+J3PXwD51lZqIJcTzPJWrT/oqrIXxh1cLp91DhIPg=";
-    })
-    # https://github.com/rapidfuzz/RapidFuzz/pull/470
-    (fetchpatch {
-      name = "support-taskflow-4.0.0.patch";
-      url = "https://github.com/rapidfuzz/RapidFuzz/commit/4b794e6168d98fff4c518a64c4d809238b17d8fe.patch";
-      hash = "sha256-F4gwV4ewcHfR7ptcEVAvbiNFIvXqFCIM/Qk8giv4jAc=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "Cython >=3.1.6, <3.2.0" "Cython >=3.1.6"
+      --replace-fail "Cython >=3.1.6, <3.3.0" "Cython >=3.1.6"
   '';
 
   build-system = [
