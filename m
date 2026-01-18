From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/43] python3Packages.paddle-bfloat: remove superfluous pythonOlder
Date: Sun, 18 Jan 2026 14:28:08 +0000
Message-ID: <481332.patch.465d0d8295fc@nixpkgs.nixlore.dev>
In-Reply-To: <481332@nixpkgs.nixlore.dev>
References: <481332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481332/commits/465d0d8295fcb0fcc43c363ca4d8dbe3ebb21c8f
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/paddle-bfloat/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/paddle-bfloat/default.nix b/pkgs/development/python-modules/paddle-bfloat/default.nix
index 07b1eaf62686..506330be24f7 100644
--- a/pkgs/development/python-modules/paddle-bfloat/default.nix
+++ b/pkgs/development/python-modules/paddle-bfloat/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pythonOlder,
   pythonAtLeast,
   numpy,
 }:
@@ -27,7 +26,7 @@ buildPythonPackage {
       --replace "Py_TYPE(&NPyBfloat16_Descr) = &PyArrayDescr_Type" "Py_SET_TYPE(&NPyBfloat16_Descr, &PyArrayDescr_Type)"
   '';
 
-  disabled = pythonOlder "3.9" || pythonAtLeast "3.12";
+  disabled = pythonAtLeast "3.12";
 
   propagatedBuildInputs = [ numpy ];
 
