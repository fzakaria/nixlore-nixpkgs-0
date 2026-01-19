From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/47] python3Packages.aioitertools: remove superfluous pythonOlder
Date: Mon, 19 Jan 2026 15:53:08 +0000
Message-ID: <481668.patch.86bea32e74c0@nixpkgs.nixlore.dev>
In-Reply-To: <481668@nixpkgs.nixlore.dev>
References: <481668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481668/commits/86bea32e74c0c43c92f56bc0464bba7042bfc270
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioitertools/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/aioitertools/default.nix b/pkgs/development/python-modules/aioitertools/default.nix
index 175a715b8c8e..df08341f81bf 100644
--- a/pkgs/development/python-modules/aioitertools/default.nix
+++ b/pkgs/development/python-modules/aioitertools/default.nix
@@ -2,14 +2,10 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pythonOlder,
 
   # native
   flit-core,
 
-  # propagates
-  typing-extensions,
-
   # tests
   unittestCheckHook,
 }:
@@ -26,8 +22,6 @@ buildPythonPackage rec {
 
   build-system = [ flit-core ];
 
-  dependencies = lib.optionals (pythonOlder "3.10") [ typing-extensions ];
-
   nativeCheckInputs = [ unittestCheckHook ];
 
   pythonImportsCheck = [ "aioitertools" ];
