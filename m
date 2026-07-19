From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.altgraph: enable tests
Date: Sun, 19 Jul 2026 00:27:36 +0000
Message-ID: <543367.patch.5f67422ad9bc@nixpkgs.nixlore.dev>
In-Reply-To: <543367@nixpkgs.nixlore.dev>
References: <543367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543367/commits/5f67422ad9bcfe2a99da5ab47c68fac2823c8aa9
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/altgraph/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/altgraph/default.nix b/pkgs/development/python-modules/altgraph/default.nix
index e482ece55499..ec9b0d75f837 100644
--- a/pkgs/development/python-modules/altgraph/default.nix
+++ b/pkgs/development/python-modules/altgraph/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   setuptools,
+  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -20,6 +21,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "altgraph" ];
 
+  nativeCheckInputs = [ pytestCheckHook ];
+
   meta = {
     changelog = "https://github.com/ronaldoussoren/altgraph/tags${finalAttrs.version}";
     description = "Fork of graphlib: a graph (network) package for constructing graphs";
