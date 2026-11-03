From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "python3Packages.cython: fix issue causing aiohttp build to fail"
Date: Tue, 03 Nov 2026 14:23:34 +0000
Message-ID: <582702.patch.bf97e4a5d02f@nixpkgs.nixlore.dev>
In-Reply-To: <582702@nixpkgs.nixlore.dev>
References: <582702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582702/commits/bf97e4a5d02f5c479808773df627ccc752af30f0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ebc35d0f070037d97b056c26e63913f6987093b3 because the
patch was included upstream in version 3.3.1.
---
 pkgs/development/python-modules/cython/default.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/development/python-modules/cython/default.nix b/pkgs/development/python-modules/cython/default.nix
index af11d0396bb0..41e5c0b8606e 100644
--- a/pkgs/development/python-modules/cython/default.nix
+++ b/pkgs/development/python-modules/cython/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   gdb,
   ncurses,
   numpy,
@@ -26,14 +25,6 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-NuSEJSGfa287DLJZs5wxfe7oh/Pii5rMF1F1wWle0Ck=";
   };
 
-  patches = [
-    # https://github.com/cython/cython/issues/7942
-    (fetchpatch {
-      url = "https://github.com/cython/cython/pull/7970.patch";
-      hash = "sha256-dsc6Q7ySDt7m8zCJIaIRDvOM0T5HdMSBnv5JH1RwLoE=";
-    })
-  ];
-
   build-system = [
     setuptools
   ];
