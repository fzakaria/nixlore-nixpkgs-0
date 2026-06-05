From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.azure-mgmt-core: migrate to pyproject
Date: Fri, 05 Jun 2026 07:21:53 +0000
Message-ID: <528252.patch.ef09d3e3c79e@nixpkgs.nixlore.dev>
In-Reply-To: <528252@nixpkgs.nixlore.dev>
References: <528252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528252/commits/ef09d3e3c79e853c289f0797020ab5e5fcef4f6a
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/azure-mgmt-core/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-core/default.nix b/pkgs/development/python-modules/azure-mgmt-core/default.nix
index db00dd7143b8..2dadc7e1c5a4 100644
--- a/pkgs/development/python-modules/azure-mgmt-core/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-core/default.nix
@@ -2,13 +2,14 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   azure-core,
   typing-extensions,
 }:
 
 buildPythonPackage rec {
   version = "1.6.0";
-  format = "setuptools";
+  pyproject = true;
   pname = "azure-mgmt-core";
 
   src = fetchPypi {
@@ -18,7 +19,9 @@ buildPythonPackage rec {
     hash = "sha256-smIyr4V7Ah5h2BPZ9K5TBGUlXLELPd6UWtN0P3pY55w=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     azure-core
     typing-extensions
   ];
