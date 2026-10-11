From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.cython: fix issue causing aiohttp build to fail
Date: Sun, 11 Oct 2026 19:57:28 +0000
Message-ID: <572937.patch.ebc35d0f0700@nixpkgs.nixlore.dev>
In-Reply-To: <572937@nixpkgs.nixlore.dev>
References: <572937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572937/commits/ebc35d0f070037d97b056c26e63913f6987093b3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cython/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/cython/default.nix b/pkgs/development/python-modules/cython/default.nix
index 59ccec9ff070..706d2a0b82f9 100644
--- a/pkgs/development/python-modules/cython/default.nix
+++ b/pkgs/development/python-modules/cython/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   gdb,
   ncurses,
   numpy,
@@ -25,6 +26,14 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-gIEqq8DAJF197gH1cMuq5JxI4rV/VHS70vg8hywXDqw=";
   };
 
+  patches = [
+    # https://github.com/cython/cython/issues/7942
+    (fetchpatch {
+      url = "https://github.com/cython/cython/pull/7970.patch";
+      hash = "sha256-dsc6Q7ySDt7m8zCJIaIRDvOM0T5HdMSBnv5JH1RwLoE=";
+    })
+  ];
+
   build-system = [
     setuptools
   ];
