From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pyjks: migrate to pyproject
Date: Fri, 07 Aug 2026 21:59:59 +0000
Message-ID: <550321.patch.2e35441358dc@nixpkgs.nixlore.dev>
In-Reply-To: <550321@nixpkgs.nixlore.dev>
References: <550321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550321/commits/2e35441358dc9f8e0cce562632af6657da059b46
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyjks/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyjks/default.nix b/pkgs/development/python-modules/pyjks/default.nix
index 9b63d5a8f619..4162967ae64b 100644
--- a/pkgs/development/python-modules/pyjks/default.nix
+++ b/pkgs/development/python-modules/pyjks/default.nix
@@ -6,20 +6,24 @@
   # pythonPackages
   pyasn1-modules,
   pycryptodomex,
+  setuptools,
   twofish,
 }:
 
 buildPythonPackage rec {
   pname = "pyjks";
   version = "20.0.0";
-  format = "setuptools";
+
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "0378cec15fb11b2ed27ba54dad9fd987d48e6f62f49fcff138f5f7a8b312b044";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     pyasn1-modules
     pycryptodomex
     twofish
