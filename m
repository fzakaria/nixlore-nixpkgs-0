From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.azure-nspkg: migrate to pyproject
Date: Fri, 05 Jun 2026 12:50:09 +0000
Message-ID: <528398.patch.66c3c8f85e13@nixpkgs.nixlore.dev>
In-Reply-To: <528398@nixpkgs.nixlore.dev>
References: <528398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528398/commits/66c3c8f85e13e53d48887b69c8fd6edef097260b
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/azure-nspkg/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/azure-nspkg/default.nix b/pkgs/development/python-modules/azure-nspkg/default.nix
index e0ef56106320..0344fbcb3125 100644
--- a/pkgs/development/python-modules/azure-nspkg/default.nix
+++ b/pkgs/development/python-modules/azure-nspkg/default.nix
@@ -2,11 +2,12 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   version = "3.0.2";
-  format = "setuptools";
+  pyproject = true;
   pname = "azure-nspkg";
 
   src = fetchPypi {
@@ -15,6 +16,8 @@ buildPythonPackage rec {
     sha256 = "e7d3cea6af63e667d87ba1ca4f8cd7cb4dfca678e4c55fc1cedb320760e39dd0";
   };
 
+  build-system = [ setuptools ];
+
   doCheck = false;
 
   meta = {
