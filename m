From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dask-gateway-server: fix build
Date: Thu, 26 Mar 2026 10:24:15 +0000
Message-ID: <503699.patch.dcedb849665a@nixpkgs.nixlore.dev>
In-Reply-To: <503699@nixpkgs.nixlore.dev>
References: <503699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503699/commits/dcedb849665a65223ae696ba217501b3243e8816
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dask-gateway-server/default.nix         | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dask-gateway-server/default.nix b/pkgs/development/python-modules/dask-gateway-server/default.nix
index 855cb0685cc7..3e6954afa2af 100644
--- a/pkgs/development/python-modules/dask-gateway-server/default.nix
+++ b/pkgs/development/python-modules/dask-gateway-server/default.nix
@@ -7,6 +7,7 @@
   fetchFromGitHub,
   go,
   pykerberos,
+  hatchling,
   skein,
   sqlalchemy,
   traitlets,
@@ -15,7 +16,7 @@
 buildPythonPackage rec {
   pname = "dask-gateway-server";
   version = "2025.4.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dask";
@@ -28,7 +29,9 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ go ];
 
-  propagatedBuildInputs = [
+  build-system = [ hatchling ];
+
+  dependencies = [
     aiohttp
     colorlog
     cryptography
