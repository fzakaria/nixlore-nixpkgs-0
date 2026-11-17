From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] python3Packages.pycryptodome: 3.23.0 -> 4.3.0
Date: Tue, 17 Nov 2026 09:42:18 +0000
Message-ID: <589427.patch.c21d8703c786@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/c21d8703c7864f0b932e14b3c1a5f02d7e4ef9b3
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Legrandin/pycryptodome/blob/v4.3.0/Changelog.rst
---
 .../python-modules/pycryptodome/default.nix            | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pycryptodome/default.nix b/pkgs/development/python-modules/pycryptodome/default.nix
index d35207c1feee..782b2d88f510 100644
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
 buildPythonPackage rec {
   pname = "pycryptodome";
-  version = "3.23.0";
+  version = "4.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Legrandin";
     repo = "pycryptodome";
     tag = "v${version}";
-    hash = "sha256-x8QkRBwM/H/n7yHGjE8UfBhOzkGr0PBixe9g4EuZLUg=";
+    hash = "sha256-1ThtrGzKeKP+1iVEVRlnEh59+ArVCCtZpujafdxaf7k=";
   };
 
-  postPatch = ''
-    substituteInPlace lib/Crypto/Math/_IntegerGMP.py \
-      --replace-fail 'load_lib("gmp"' 'load_lib("${gmp}/lib/libgmp.so.10"'
-  '';
-
   build-system = [ setuptools ];
 
   nativeCheckInputs = [ test-vectors ];
