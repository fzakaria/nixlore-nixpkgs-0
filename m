From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.azure-mgmt-nspkg: migrate to pyproject
Date: Fri, 05 Jun 2026 12:45:33 +0000
Message-ID: <528389.patch.0654b5595d1d@nixpkgs.nixlore.dev>
In-Reply-To: <528389@nixpkgs.nixlore.dev>
References: <528389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528389/commits/0654b5595d1dca61b192538ba1653f7b3af8855f
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-mgmt-nspkg/default.nix            | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-nspkg/default.nix b/pkgs/development/python-modules/azure-mgmt-nspkg/default.nix
index 6ea9b152364d..868c9f91580a 100644
--- a/pkgs/development/python-modules/azure-mgmt-nspkg/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-nspkg/default.nix
@@ -3,11 +3,12 @@
   buildPythonPackage,
   fetchPypi,
   azure-nspkg,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   version = "3.0.2";
-  format = "setuptools";
+  pyproject = true;
   pname = "azure-mgmt-nspkg";
 
   src = fetchPypi {
@@ -16,7 +17,9 @@ buildPythonPackage rec {
     sha256 = "8b2287f671529505b296005e6de9150b074344c2c7d1c805b3f053d081d58c52";
   };
 
-  propagatedBuildInputs = [ azure-nspkg ];
+  build-system = [ setuptools ];
+
+  dependencies = [ azure-nspkg ];
 
   doCheck = false;
 
