From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.slh-dsa: use mypy optimized build
Date: Thu, 19 Mar 2026 21:58:31 +0000
Message-ID: <501442.patch.dc24f77216d9@nixpkgs.nixlore.dev>
In-Reply-To: <501442@nixpkgs.nixlore.dev>
References: <501442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501442/commits/dc24f77216d97d19305053521a49ea2399eed41f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/slh-dsa/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/slh-dsa/default.nix b/pkgs/development/python-modules/slh-dsa/default.nix
index 37fdd6ff9bf5..8e28fe5f7f28 100644
--- a/pkgs/development/python-modules/slh-dsa/default.nix
+++ b/pkgs/development/python-modules/slh-dsa/default.nix
@@ -3,6 +3,9 @@
   buildPythonPackage,
   fetchPypi,
   setuptools,
+  mypy,
+  pytestCheckHook,
+  pytest-xdist,
 }:
 
 buildPythonPackage rec {
@@ -16,12 +19,17 @@ buildPythonPackage rec {
     hash = "sha256-p4eWMVayOFiEjFtlnsmmtH6HMfcIeYIpgdfjuB4mmAY=";
   };
 
+  env.SLHDSA_BUILD_OPTIMIZED = "1";
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail '"mypy>=1.10.1",' ""
   '';
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+    mypy
+  ];
 
   pythonImportsCheck = [ "slhdsa" ];
 
