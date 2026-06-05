From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.argparse-addons: migrate to pyproject
Date: Fri, 05 Jun 2026 04:48:07 +0000
Message-ID: <528217.patch.ba8c8bd73483@nixpkgs.nixlore.dev>
In-Reply-To: <528217@nixpkgs.nixlore.dev>
References: <528217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528217/commits/ba8c8bd73483ac555c2eba96e41d80fb573e765f
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/argparse-addons/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/argparse-addons/default.nix b/pkgs/development/python-modules/argparse-addons/default.nix
index c016f730db20..75154cee0b4b 100644
--- a/pkgs/development/python-modules/argparse-addons/default.nix
+++ b/pkgs/development/python-modules/argparse-addons/default.nix
@@ -2,12 +2,13 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "argparse-addons";
   version = "0.12.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "argparse_addons";
@@ -15,6 +16,8 @@ buildPythonPackage rec {
     hash = "sha256-YyKg3NcGiH52MI0jE21bhtoOq3WigtxklnAdEhC0YK8=";
   };
 
+  build-system = [ setuptools ];
+
   pythonImportsCheck = [ "argparse_addons" ];
 
   meta = {
