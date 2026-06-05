From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.azure-loganalytics: migrate to pyproject
Date: Fri, 05 Jun 2026 04:52:55 +0000
Message-ID: <528224.patch.9f942fc43e3e@nixpkgs.nixlore.dev>
In-Reply-To: <528224@nixpkgs.nixlore.dev>
References: <528224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528224/commits/9f942fc43e3e129fc79bdb9bbc7cc01fca53bdfa
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-loganalytics/default.nix          | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-loganalytics/default.nix b/pkgs/development/python-modules/azure-loganalytics/default.nix
index ca9221e6d94f..69395c426173 100644
--- a/pkgs/development/python-modules/azure-loganalytics/default.nix
+++ b/pkgs/development/python-modules/azure-loganalytics/default.nix
@@ -2,13 +2,14 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   msrest,
   azure-common,
 }:
 
 buildPythonPackage rec {
   version = "0.1.1";
-  format = "setuptools";
+  pyproject = true;
   pname = "azure-loganalytics";
 
   src = fetchPypi {
@@ -17,7 +18,9 @@ buildPythonPackage rec {
     sha256 = "68ffb9a2206e06b9672100a8e6351cc04f75bb81867f30d416c68b55d624d793";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     msrest
     azure-common
   ];
