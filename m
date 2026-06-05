From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.azure-synapse-artifacts: migrate to pyproject
Date: Fri, 05 Jun 2026 13:03:39 +0000
Message-ID: <528410.patch.fbc7b7e6ca08@nixpkgs.nixlore.dev>
In-Reply-To: <528410@nixpkgs.nixlore.dev>
References: <528410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528410/commits/fbc7b7e6ca08b0ea27aa6cc7fbe3df09b63fb0a5
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-synapse-artifacts/default.nix     | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-synapse-artifacts/default.nix b/pkgs/development/python-modules/azure-synapse-artifacts/default.nix
index f85680118c80..0be87b69ae74 100644
--- a/pkgs/development/python-modules/azure-synapse-artifacts/default.nix
+++ b/pkgs/development/python-modules/azure-synapse-artifacts/default.nix
@@ -6,12 +6,13 @@
   buildPythonPackage,
   fetchPypi,
   isodate,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "azure-synapse-artifacts";
   version = "0.22.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "azure_synapse_artifacts";
@@ -19,7 +20,9 @@ buildPythonPackage rec {
     hash = "sha256-3cD7Yic4w+q3RlzkKM+gzUGtAahw+9RTYeTVjRdcYjw=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     azure-common
     azure-core
     azure-mgmt-core
