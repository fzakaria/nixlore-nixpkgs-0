From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.atomicwrites: migrate to pyproject
Date: Wed, 03 Jun 2026 14:57:07 +0000
Message-ID: <527603.patch.a888e68eefce@nixpkgs.nixlore.dev>
In-Reply-To: <527603@nixpkgs.nixlore.dev>
References: <527603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527603/commits/a888e68eefce50f96c8e80c4067fb0cdc0ffdb68
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/atomicwrites/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/atomicwrites/default.nix b/pkgs/development/python-modules/atomicwrites/default.nix
index e916a433d26d..be650f0e0375 100644
--- a/pkgs/development/python-modules/atomicwrites/default.nix
+++ b/pkgs/development/python-modules/atomicwrites/default.nix
@@ -3,18 +3,21 @@
   buildPythonPackage,
   fetchPypi,
   pytest,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "atomicwrites";
   version = "1.4.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-gbLJBxpJNnp/dwFw5e7Iy2ZWfPu8jHPSDOXKSo1xzxE=";
   };
 
+  build-system = [ setuptools ];
+
   # Tests depend on pytest but atomicwrites is a dependency of pytest
   doCheck = false;
   nativeCheckInputs = [ pytest ];
