From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.bandcamp-api: migrate to pyproject
Date: Sat, 06 Jun 2026 03:08:28 +0000
Message-ID: <528646.patch.5ee83fcc858d@nixpkgs.nixlore.dev>
In-Reply-To: <528646@nixpkgs.nixlore.dev>
References: <528646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528646/commits/5ee83fcc858dc84accc47edc772674316526fb67
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bandcamp-api/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bandcamp-api/default.nix b/pkgs/development/python-modules/bandcamp-api/default.nix
index c1feeae7ffe1..f0c0140bd68a 100644
--- a/pkgs/development/python-modules/bandcamp-api/default.nix
+++ b/pkgs/development/python-modules/bandcamp-api/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   beautifulsoup4,
   demjson3,
   html5lib,
@@ -13,7 +14,7 @@ buildPythonPackage rec {
   pname = "bandcamp-api";
   version = "0.2.3";
 
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "bandcamp_api";
@@ -21,7 +22,9 @@ buildPythonPackage rec {
     hash = "sha256-7/WXMo7fCDMHATp4hEB8b7fNJWisUv06hbP+O878Phs=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     beautifulsoup4
     demjson3
     html5lib
