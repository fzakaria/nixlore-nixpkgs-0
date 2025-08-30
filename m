From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.yq: convert to pyproject, cleanup maintainers
Date: Sat, 30 Aug 2025 00:48:08 +0000
Message-ID: <438452.patch.bfc220ababdc@nixpkgs.nixlore.dev>
In-Reply-To: <438452@nixpkgs.nixlore.dev>
References: <438452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438452/commits/bfc220ababdc9731ae964f94f9264f785c6fa89e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yq/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/yq/default.nix b/pkgs/development/python-modules/yq/default.nix
index e638a4d25897..8590db58b453 100644
--- a/pkgs/development/python-modules/yq/default.nix
+++ b/pkgs/development/python-modules/yq/default.nix
@@ -6,6 +6,7 @@
   jq,
   pytestCheckHook,
   pyyaml,
+  setuptools,
   setuptools-scm,
   replaceVars,
   tomlkit,
@@ -15,7 +16,7 @@
 buildPythonPackage rec {
   pname = "yq";
   version = "3.4.3";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -28,9 +29,12 @@ buildPythonPackage rec {
     })
   ];
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     argcomplete
     pyyaml
     tomlkit
@@ -48,7 +52,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/kislyuk/yq";
     license = licenses.asl20;
     maintainers = with maintainers; [
-      womfoo
       SuperSandro2000
     ];
     mainProgram = "yq";
