From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.epc: migrate to pyproject
Date: Mon, 20 Jul 2026 22:04:39 +0000
Message-ID: <543991.patch.d78813e2ded0@nixpkgs.nixlore.dev>
In-Reply-To: <543991@nixpkgs.nixlore.dev>
References: <543991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543991/commits/d78813e2ded028f2a267f5e31a76bc1de5c74061
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/epc/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/epc/default.nix b/pkgs/development/python-modules/epc/default.nix
index 735c8aa1ecc6..a7318528cfc7 100644
--- a/pkgs/development/python-modules/epc/default.nix
+++ b/pkgs/development/python-modules/epc/default.nix
@@ -3,19 +3,22 @@
   buildPythonPackage,
   fetchPypi,
   sexpdata,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "epc";
   version = "0.0.5";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "a14d2ea74817955a20eb00812e3a4630a132897eb4d976420240f1152c0d7d25";
   };
 
-  propagatedBuildInputs = [ sexpdata ];
+  build-system = [ setuptools ];
+
+  dependencies = [ sexpdata ];
   doCheck = false;
 
   meta = {
