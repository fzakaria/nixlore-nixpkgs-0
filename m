From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyi2cflash: migrate to pyproject
Date: Mon, 03 Aug 2026 21:39:10 +0000
Message-ID: <548945.patch.1528870739ab@nixpkgs.nixlore.dev>
In-Reply-To: <548945@nixpkgs.nixlore.dev>
References: <548945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548945/commits/1528870739ab73383d823db4006016b97acd2c76
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyi2cflash/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyi2cflash/default.nix b/pkgs/development/python-modules/pyi2cflash/default.nix
index 90b727ecd197..e2172dcdea43 100644
--- a/pkgs/development/python-modules/pyi2cflash/default.nix
+++ b/pkgs/development/python-modules/pyi2cflash/default.nix
@@ -3,19 +3,23 @@
   buildPythonPackage,
   fetchPypi,
   pyftdi,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pyi2cflash";
   version = "0.2.2";
-  format = "setuptools";
+
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "1nkazgf7pajz7jym5rfy2df71lyfp4skxqbrg5ch0h4dwjdwllx1";
   };
 
-  propagatedBuildInputs = [ pyftdi ];
+  build-system = [ setuptools ];
+
+  dependencies = [ pyftdi ];
 
   # tests are not shipped with the PyPI source
   doCheck = false;
