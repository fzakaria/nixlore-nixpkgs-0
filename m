From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.groestlcoin-hash: migrate to pyproject
Date: Fri, 31 Jul 2026 14:14:47 +0000
Message-ID: <547768.patch.9e186e775dea@nixpkgs.nixlore.dev>
In-Reply-To: <547768@nixpkgs.nixlore.dev>
References: <547768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547768/commits/9e186e775deaddf86397b87e15295e66625eafd2
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/groestlcoin-hash/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/groestlcoin-hash/default.nix b/pkgs/development/python-modules/groestlcoin-hash/default.nix
index 76cde83ddfd8..2d386c6f7c6d 100644
--- a/pkgs/development/python-modules/groestlcoin-hash/default.nix
+++ b/pkgs/development/python-modules/groestlcoin-hash/default.nix
@@ -2,12 +2,13 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "groestlcoin-hash";
   version = "1.0.3";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "groestlcoin_hash";
@@ -15,6 +16,8 @@ buildPythonPackage rec {
     sha256 = "31a8f6fa4c19db5258c3c73c071b71702102c815ba862b6015d9e4b75ece231e";
   };
 
+  build-system = [ setuptools ];
+
   pythonImportsCheck = [ "groestlcoin_hash" ];
 
   meta = {
