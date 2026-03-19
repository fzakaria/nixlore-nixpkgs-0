From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dask-gateway: fix build
Date: Thu, 19 Mar 2026 21:35:43 +0000
Message-ID: <501429.patch.9e8d8485af99@nixpkgs.nixlore.dev>
In-Reply-To: <501429@nixpkgs.nixlore.dev>
References: <501429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501429/commits/9e8d8485af99545530a47a9204f1f008b9c41472
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dask-gateway/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dask-gateway/default.nix b/pkgs/development/python-modules/dask-gateway/default.nix
index 58b6125df811..10f31affc2c4 100644
--- a/pkgs/development/python-modules/dask-gateway/default.nix
+++ b/pkgs/development/python-modules/dask-gateway/default.nix
@@ -5,7 +5,7 @@
   aiohttp,
   dask,
   distributed,
-  setuptools,
+  hatchling,
 }:
 
 buildPythonPackage rec {
@@ -23,9 +23,9 @@ buildPythonPackage rec {
 
   sourceRoot = "${src.name}/dask-gateway";
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ hatchling ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     aiohttp
     dask
     distributed
