From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.azure-datalake-store: migrate to pyproject
Date: Wed, 03 Jun 2026 15:43:00 +0000
Message-ID: <527636.patch.077da835f04a@nixpkgs.nixlore.dev>
In-Reply-To: <527636@nixpkgs.nixlore.dev>
References: <527636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527636/commits/077da835f04a51fd6a4e01eb4b16d9cdf18eb3ec
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-datalake-store/default.nix        | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-datalake-store/default.nix b/pkgs/development/python-modules/azure-datalake-store/default.nix
index daba72dea70d..0f8c88b1828f 100644
--- a/pkgs/development/python-modules/azure-datalake-store/default.nix
+++ b/pkgs/development/python-modules/azure-datalake-store/default.nix
@@ -6,12 +6,13 @@
   fetchPypi,
   msal,
   requests,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "azure-datalake-store";
   version = "1.0.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "azure_datalake_store";
@@ -19,7 +20,9 @@ buildPythonPackage rec {
     hash = "sha256-U2TURFqrFUocfLECFWKcPORs5ceqrxYHGJDAP65ToDU=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     adal
     azure-common
     msal
