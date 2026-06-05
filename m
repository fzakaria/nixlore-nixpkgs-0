From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.azure-mgmt-common: migrate to pyproject
Date: Fri, 05 Jun 2026 07:18:00 +0000
Message-ID: <528248.patch.5d516233872c@nixpkgs.nixlore.dev>
In-Reply-To: <528248@nixpkgs.nixlore.dev>
References: <528248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528248/commits/5d516233872c9b5ace045d5c61d6f0066ab5f037
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-mgmt-common/default.nix           | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-common/default.nix b/pkgs/development/python-modules/azure-mgmt-common/default.nix
index c928a10ae30d..f32c56972656 100644
--- a/pkgs/development/python-modules/azure-mgmt-common/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-common/default.nix
@@ -7,12 +7,13 @@
   azure-mgmt-nspkg,
   requests,
   msrestazure,
+  setuptools,
   isPy3k,
 }:
 
 buildPythonPackage rec {
   version = "0.20.0";
-  format = "setuptools";
+  pyproject = true;
   pname = "azure-mgmt-common";
 
   src = fetchPypi {
@@ -21,7 +22,9 @@ buildPythonPackage rec {
     sha256 = "c63812c13d9f36615c07f874bc602b733bb516f1ed62ab73189b8f71c6bfbfe6";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     azure-common
     azure-mgmt-nspkg
     requests
