From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyimpfuzzy: migrate to pyproject
Date: Mon, 03 Aug 2026 21:46:38 +0000
Message-ID: <548948.patch.a0963d351dca@nixpkgs.nixlore.dev>
In-Reply-To: <548948@nixpkgs.nixlore.dev>
References: <548948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548948/commits/a0963d351dca162aeb657e1b9a908600b9048741
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyimpfuzzy/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyimpfuzzy/default.nix b/pkgs/development/python-modules/pyimpfuzzy/default.nix
index 9cc07e89c3ae..b47de534accb 100644
--- a/pkgs/development/python-modules/pyimpfuzzy/default.nix
+++ b/pkgs/development/python-modules/pyimpfuzzy/default.nix
@@ -4,20 +4,23 @@
   fetchPypi,
   ssdeep,
   pefile,
+  setuptools,
 }:
 buildPythonPackage rec {
   pname = "pyimpfuzzy";
   version = "0.5";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "da9796df302db4b04a197128637f84988f1882f1e08fdd69bbf9fdc6cfbaf349";
   };
 
+  build-system = [ setuptools ];
+
   buildInputs = [ ssdeep ];
 
-  propagatedBuildInputs = [ pefile ];
+  dependencies = [ pefile ];
 
   # no tests
   doCheck = false;
