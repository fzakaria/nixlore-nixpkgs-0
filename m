From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-izone: 1.2.9 -> 1.2.10
Date: Mon, 18 May 2026 18:25:44 +0000
Message-ID: <521662.patch.a27a362ed5d8@nixpkgs.nixlore.dev>
In-Reply-To: <521662@nixpkgs.nixlore.dev>
References: <521662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521662/commits/a27a362ed5d8aad860e12bcf95db12c0697deec6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Swamp-Ig/pizone/compare/v1.2.9...v1.2.10
---
 .../python-modules/python-izone/default.nix       | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/python-izone/default.nix b/pkgs/development/python-modules/python-izone/default.nix
index 1ffeb9b47d5b..fb81ff90b846 100644
--- a/pkgs/development/python-modules/python-izone/default.nix
+++ b/pkgs/development/python-modules/python-izone/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   aiohttp,
   netifaces,
   pytest-aio,
@@ -13,28 +12,18 @@
 
 buildPythonPackage rec {
   pname = "python-izone";
-  version = "1.2.9";
+  version = "1.2.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Swamp-Ig";
     repo = "pizone";
     tag = "v${version}";
-    hash = "sha256-0rj+tKn2pbFe+nczTMGLwIwmc4jCznGGF4/IMjlEvQg=";
+    hash = "sha256-/wErnm3SY5N/Bm1oODQsAVTPAtERcrJqwPt1ipDBuZ0=";
   };
 
-  patches = [
-    # https://github.com/Swamp-Ig/pizone/pull/26
-    (fetchpatch {
-      name = "replace-async-timeout-with-asyncio.timeout.patch";
-      url = "https://github.com/Swamp-Ig/pizone/commit/776a7c5682ecd1b75a0b36dea71c914c25476a77.patch";
-      hash = "sha256-Cl71BErInSPtFNbPaV7E/LEDZPMuFNGKA8i5e+C3BMA=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools_scm[toml] >= 4, <6" "setuptools-scm[toml]" \
       --replace-fail '"setuptools_scm_git_archive",' ""
   '';
 
