From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.voluptuous-stubs: migrate to pyproject
Date: Mon, 25 May 2026 22:03:40 +0000
Message-ID: <524216.patch.1bfa2844d752@nixpkgs.nixlore.dev>
In-Reply-To: <524216@nixpkgs.nixlore.dev>
References: <524216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524216/commits/1bfa2844d7523f3a909444a09ed82c30f269b900
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9994343799ff506d46574a17e1c1282ff4705c6a)
---
 pkgs/development/python-modules/voluptuous-stubs/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/voluptuous-stubs/default.nix b/pkgs/development/python-modules/voluptuous-stubs/default.nix
index 27a2f5e2195a..15f55e7da18e 100644
--- a/pkgs/development/python-modules/voluptuous-stubs/default.nix
+++ b/pkgs/development/python-modules/voluptuous-stubs/default.nix
@@ -3,18 +3,21 @@
   buildPythonPackage,
   fetchPypi,
   mypy,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "voluptuous-stubs";
   version = "0.1.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-cPscCIJC8g4RAjJStWSM13+DH2ks2RDI+XE8wTXPjMg=";
   };
 
+  build-system = [ setuptools ];
+
   nativeBuildInputs = [ mypy ];
 
   pythonImportsCheck = [ "voluptuous-stubs" ];
