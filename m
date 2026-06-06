From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.bencoder: migrate to pyproject
Date: Sat, 06 Jun 2026 09:28:13 +0000
Message-ID: <528731.patch.d2cfbb742d35@nixpkgs.nixlore.dev>
In-Reply-To: <528731@nixpkgs.nixlore.dev>
References: <528731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528731/commits/d2cfbb742d35fcee94b9a475cf73ce393e691aa3
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bencoder/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bencoder/default.nix b/pkgs/development/python-modules/bencoder/default.nix
index 195898ac5562..ea855b26ebfe 100644
--- a/pkgs/development/python-modules/bencoder/default.nix
+++ b/pkgs/development/python-modules/bencoder/default.nix
@@ -2,17 +2,20 @@
   lib,
   fetchPypi,
   buildPythonPackage,
+  setuptools,
 }:
 buildPythonPackage rec {
   pname = "bencoder";
   version = "0.2.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-rENvM/3X51stkFdJHSq+77VjHvsTyBNAPbCtsRq1L8I=";
   };
 
+  build-system = [ setuptools ];
+
   pythonImportsCheck = [ "bencoder" ];
 
   # There are no tests.
