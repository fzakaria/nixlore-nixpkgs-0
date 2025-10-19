From: "Pui Yong Qing" <puiyongqing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.psycopg2: 2.9.10 -> 2.9.11 release note: https://github.com/psycopg/psycopg2/releases/tag/2.9.11
Date: Sun, 19 Oct 2025 09:56:10 +0000
Message-ID: <453489.patch.a6295b2ef04e@nixpkgs.nixlore.dev>
In-Reply-To: <453489@nixpkgs.nixlore.dev>
References: <453489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453489/commits/a6295b2ef04e79db51b338955784b76c36927860
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/psycopg2/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/psycopg2/default.nix b/pkgs/development/python-modules/psycopg2/default.nix
index cbc3923dd126..d04c9c410792 100644
--- a/pkgs/development/python-modules/psycopg2/default.nix
+++ b/pkgs/development/python-modules/psycopg2/default.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   buildPythonPackage,
-  pythonOlder,
   isPyPy,
   fetchPypi,
   libpq,
@@ -12,16 +11,17 @@
   sphinxHook,
   sphinx-better-theme,
   buildPackages,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "psycopg2";
-  version = "2.9.10";
-  format = "setuptools";
+  version = "2.9.11";
+  pyproject = true;
 
   # Extension modules don't work well with PyPy. Use psycopg2cffi instead.
   # c.f. https://github.com/NixOS/nixpkgs/pull/104151#issuecomment-729750892
-  disabled = pythonOlder "3.6" || isPyPy;
+  disabled = isPyPy;
 
   outputs = [
     "out"
@@ -30,7 +30,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-EuwLQLAnP5UpYjPodQRBM5KY5qVy9wOdpbJg48i2DhE=";
+    hash = "sha256-lk0xyvco4hfGl/936mnCughl+kHsILsA8Jd+Yv3MUuM=";
   };
 
   postPatch = ''
@@ -44,6 +44,7 @@ buildPythonPackage rec {
   nativeBuildInputs = [
     sphinxHook
     sphinx-better-theme
+    setuptools
   ];
 
   buildInputs = [ libpq ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ openssl ];
