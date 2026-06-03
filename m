From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.azure-containerregistry: migrate to pyproject
Date: Wed, 03 Jun 2026 15:41:09 +0000
Message-ID: <527633.patch.53909bb27146@nixpkgs.nixlore.dev>
In-Reply-To: <527633@nixpkgs.nixlore.dev>
References: <527633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527633/commits/53909bb27146a50eb86dac36877b34c4b3b53ba4
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-containerregistry/default.nix     | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-containerregistry/default.nix b/pkgs/development/python-modules/azure-containerregistry/default.nix
index e33ba8e4a185..ee55b30867da 100644
--- a/pkgs/development/python-modules/azure-containerregistry/default.nix
+++ b/pkgs/development/python-modules/azure-containerregistry/default.nix
@@ -6,12 +6,13 @@
   msrest,
   msrestazure,
   isodate,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "azure-containerregistry";
   version = "1.2.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -19,7 +20,9 @@ buildPythonPackage rec {
     extension = "zip";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     azure-core
     msrest
     msrestazure
