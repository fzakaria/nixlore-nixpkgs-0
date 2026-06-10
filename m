From: "Willy Hille" <willy.hille@intenta.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.molecule-plugins: 23.5.3 -> 25.8.12, fetch from github
Date: Wed, 10 Jun 2026 08:52:03 +0000
Message-ID: <530266.patch.a18a66e818b3@nixpkgs.nixlore.dev>
In-Reply-To: <530266@nixpkgs.nixlore.dev>
References: <530266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530266/commits/a18a66e818b336e3779d5f0642edd840583db8de
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetchPypi fails for the new version, which smells like #501578

(cherry picked from commit 2f6ab4f908247309d12322ddb56f9f9faa6e20b0)
---
 pkgs/development/python-modules/molecule/plugins.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/molecule/plugins.nix b/pkgs/development/python-modules/molecule/plugins.nix
index ec41c0710069..6716c01a6091 100644
--- a/pkgs/development/python-modules/molecule/plugins.nix
+++ b/pkgs/development/python-modules/molecule/plugins.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools-scm,
   python-vagrant,
   docker,
@@ -9,12 +9,14 @@
 
 buildPythonPackage rec {
   pname = "molecule-plugins";
-  version = "23.5.3";
+  version = "25.8.12";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-orFDfVMtc24/vG23pp7FM+IzSyEV/5JFoLJ3LtlzjSM=";
+  src = fetchFromGitHub {
+    owner = "ansible-community";
+    repo = "molecule-plugins";
+    tag = "v${version}";
+    hash = "sha256-wTvJ+cjZMTOyaqqDZsA1wsKCpu2FEi69IBlSTxNs3/M=";
   };
 
   # reverse the dependency
