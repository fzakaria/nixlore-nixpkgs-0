From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pycryptodome: 3.24.1 -> 4.6.0
Date: Wed, 25 Nov 2026 18:50:55 +0000
Message-ID: <593227.patch.07689d43a524@nixpkgs.nixlore.dev>
In-Reply-To: <593227@nixpkgs.nixlore.dev>
References: <593227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593227/commits/07689d43a524eb26bbf7ca1cdeaab36bc10b8777
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Legrandin/pycryptodome/compare/v3.24.1...v4.6.0

Changelog: https://github.com/Legrandin/pycryptodome/blob/v4.6.0/Changelog.rst
(cherry picked from commit 4f60e202ca9bb99376ff70ce064753fa78621e5b)
---
 .../python-modules/pycryptodome/default.nix            | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pycryptodome/default.nix b/pkgs/development/python-modules/pycryptodome/default.nix
index 687ea7ba0b5d..d84ef5377b03 100644
--- a/pkgs/development/python-modules/pycryptodome/default.nix
+++ b/pkgs/development/python-modules/pycryptodome/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   callPackage,
   fetchFromGitHub,
-  gmp,
   setuptools,
 }:
 
@@ -12,21 +11,16 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "pycryptodome";
-  version = "3.24.1";
+  version = "4.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Legrandin";
     repo = "pycryptodome";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZJ71vVqSeDg6TL8UTKjTQ+2RM8kb4aIgAev7CEqEWEI=";
+    hash = "sha256-JZgNPikN4Wl4ky44zQt66zAVk1udA4B+HwPGbQKRdik=";
   };
 
-  postPatch = ''
-    substituteInPlace lib/Crypto/Math/_IntegerGMP.py \
-      --replace-fail 'load_lib("gmp"' 'load_lib("${gmp}/lib/libgmp.so.10"'
-  '';
-
   build-system = [ setuptools ];
 
   nativeCheckInputs = [ test-vectors ];
