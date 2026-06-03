From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.asn1ate: migrate to pyproject
Date: Wed, 03 Jun 2026 13:19:57 +0000
Message-ID: <527557.patch.bdc07273b32e@nixpkgs.nixlore.dev>
In-Reply-To: <527557@nixpkgs.nixlore.dev>
References: <527557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527557/commits/bdc07273b32eae758eb8c998d1d03c48fca21291
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asn1ate/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asn1ate/default.nix b/pkgs/development/python-modules/asn1ate/default.nix
index 8e74fcadb128..bd94be15529a 100644
--- a/pkgs/development/python-modules/asn1ate/default.nix
+++ b/pkgs/development/python-modules/asn1ate/default.nix
@@ -3,12 +3,13 @@
   buildPythonPackage,
   fetchFromGitHub,
   pyparsing,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "asn1ate";
-  format = "setuptools";
   version = "0.6";
+  pyproject = true;
 
   src = fetchFromGitHub {
     hash = "sha256-hdQJtgNGakuiQrEJwSqOy19R7EkEM6ceyE1jrx/ZEN0=";
@@ -17,7 +18,11 @@ buildPythonPackage rec {
     repo = "asn1ate";
   };
 
-  propagatedBuildInputs = [ pyparsing ];
+  build-system = [ setuptools ];
+
+  dependencies = [ pyparsing ];
+
+  pythonImportsCheck = [ "asn1ate" ];
 
   meta = {
     description = "Python library for translating ASN.1 into other forms";
