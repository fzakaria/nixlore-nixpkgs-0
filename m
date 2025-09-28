From: "Stefano Mazzucco" <stefano@curso.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] docutils: fix source not fetchable from the UK
Date: Sun, 28 Sep 2025 08:17:02 +0000
Message-ID: <446852.patch.7e4db58b8d23@nixpkgs.nixlore.dev>
In-Reply-To: <446852@nixpkgs.nixlore.dev>
References: <446852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446852/commits/7e4db58b8d23dc7b6392eccd84cf8be791940492
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetchFromRepoOrCz silently fails when building packages from the UK.

Attempting to download anything from the mirror whilst your IP is in the UK
will redirect the request to

https://repo.or.cz/uk-blocked.html

which is a notice saying that access from the UK is forbidded due to the
Online Safety Act.

This commit updates the source of docutils so it can be downloaded from PyPI
instead.

See 444342
---
 pkgs/development/python-modules/docutils/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/docutils/default.nix b/pkgs/development/python-modules/docutils/default.nix
index 2789c78eca25..dcad1fd2e75a 100644
--- a/pkgs/development/python-modules/docutils/default.nix
+++ b/pkgs/development/python-modules/docutils/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchFromRepoOrCz,
+  fetchPypi,
   buildPythonPackage,
   flit-core,
   pillow,
@@ -19,10 +19,10 @@ let
 
     disabled = pythonOlder "3.7";
 
-    src = fetchFromRepoOrCz {
-      repo = "docutils";
-      rev = "docutils-${version}";
-      hash = "sha256-Q+9yW+BYUEvPYV504368JsAoKKoaTZTeKh4tVeiNv5Y=";
+    src = fetchPypi {
+      inherit version pname;
+      format = "setuptools";
+      hash = "sha256-OmsYcy7fGC2qPNEndbuzOM9WkUaPke7rEJ3v9uv6mG8=";
     };
 
     build-system = [ flit-core ];
