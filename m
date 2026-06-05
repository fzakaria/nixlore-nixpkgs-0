From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.azure-mgmt-datalake-nspkg: migrate to pyproject
Date: Fri, 05 Jun 2026 07:23:43 +0000
Message-ID: <528255.patch.47d342dffc58@nixpkgs.nixlore.dev>
In-Reply-To: <528255@nixpkgs.nixlore.dev>
References: <528255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528255/commits/47d342dffc58115b10ca015d8ea427c96e28e309
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-mgmt-datalake-nspkg/default.nix   | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-datalake-nspkg/default.nix b/pkgs/development/python-modules/azure-mgmt-datalake-nspkg/default.nix
index 33ea84578d07..74ed5eb2588f 100644
--- a/pkgs/development/python-modules/azure-mgmt-datalake-nspkg/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-datalake-nspkg/default.nix
@@ -3,12 +3,13 @@
   buildPythonPackage,
   fetchPypi,
   azure-mgmt-nspkg,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "azure-mgmt-datalake-nspkg";
   version = "3.0.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -16,7 +17,9 @@ buildPythonPackage rec {
     sha256 = "deb192ba422f8b3ec272ce4e88736796f216f28ea5b03f28331d784b7a3f4880";
   };
 
-  propagatedBuildInputs = [ azure-mgmt-nspkg ];
+  build-system = [ setuptools ];
+
+  dependencies = [ azure-mgmt-nspkg ];
 
   # has no tests
   doCheck = false;
