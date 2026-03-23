From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.diofant: fix build
Date: Mon, 23 Mar 2026 07:52:07 +0000
Message-ID: <502465.patch.21ab0d33fd53@nixpkgs.nixlore.dev>
In-Reply-To: <502465@nixpkgs.nixlore.dev>
References: <502465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502465/commits/21ab0d33fd53a2ef42504c3513a3c1afa93fe20f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/diofant/default.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/development/python-modules/diofant/default.nix b/pkgs/development/python-modules/diofant/default.nix
index fe21de1b240a..41d176a7b929 100644
--- a/pkgs/development/python-modules/diofant/default.nix
+++ b/pkgs/development/python-modules/diofant/default.nix
@@ -3,14 +3,12 @@
   buildPythonPackage,
   cython,
   fetchFromGitHub,
-  fetchpatch,
   gmpy2,
   hypothesis,
   mpmath,
   numpy,
   pexpect,
   pytest-cov-stub,
-  pytest-timeout,
   pytest-xdist,
   pytestCheckHook,
   scipy,
@@ -29,14 +27,6 @@ buildPythonPackage rec {
     hash = "sha256-uQvAYSURDhuAKcX0WVMk4y2ZXiiq0lPZct/7A5n5t34=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "remove-pip-from-build-dependencies.patch";
-      url = "https://github.com/diofant/diofant/commit/117e441808faa7c785ccb81bf211772d60ebdec3.patch";
-      hash = "sha256-MYk1Ku4F3hAv7+jJQLWhXd8qyKRX+QYuBzPfYWT0VbU=";
-    })
-  ];
-
   build-system = [ setuptools-scm ];
 
   dependencies = [ mpmath ];
