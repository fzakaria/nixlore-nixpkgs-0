From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.altgraph: use finalAttrs
Date: Sun, 19 Jul 2026 00:27:35 +0000
Message-ID: <543367.patch.b969ae463d4f@nixpkgs.nixlore.dev>
In-Reply-To: <543367@nixpkgs.nixlore.dev>
References: <543367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543367/commits/b969ae463d4ff242ff36a23617dfc5e320bb41e0
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/altgraph/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/altgraph/default.nix b/pkgs/development/python-modules/altgraph/default.nix
index b0f0070f4a92..e482ece55499 100644
--- a/pkgs/development/python-modules/altgraph/default.nix
+++ b/pkgs/development/python-modules/altgraph/default.nix
@@ -5,14 +5,14 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "altgraph";
   version = "0.17.5";
 
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-yHs5XdEvq96cmVc6l0nWfajSnvneASXH9TZpm0qbyec=";
   };
 
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "altgraph" ];
 
   meta = {
-    changelog = "https://github.com/ronaldoussoren/altgraph/tags${version}";
+    changelog = "https://github.com/ronaldoussoren/altgraph/tags${finalAttrs.version}";
     description = "Fork of graphlib: a graph (network) package for constructing graphs";
     longDescription = ''
       altgraph is a fork of graphlib: a graph (network) package for constructing graphs,
@@ -33,4 +33,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ septem9er ];
   };
-}
+})
