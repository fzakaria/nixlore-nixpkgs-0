From: "Lein Matsumaru" <applePrincess@applePrincess.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.simplesqlite: relax typepy
Date: Sun, 17 May 2026 06:11:03 +0000
Message-ID: <521166.patch.71f1f20f86f4@nixpkgs.nixlore.dev>
In-Reply-To: <521166@nixpkgs.nixlore.dev>
References: <521166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521166/commits/71f1f20f86f46e4bf84d48ae7427acfe467a7cf9
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/simplesqlite/default.nix            | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/simplesqlite/default.nix b/pkgs/development/python-modules/simplesqlite/default.nix
index 49a11e1a7b64..c23b73a06fcb 100644
--- a/pkgs/development/python-modules/simplesqlite/default.nix
+++ b/pkgs/development/python-modules/simplesqlite/default.nix
@@ -10,6 +10,7 @@
   tabledata,
   typepy,
   pytestCheckHook,
+  pythonRelaxDepsHook,
 }:
 
 buildPythonPackage rec {
@@ -24,7 +25,10 @@ buildPythonPackage rec {
     hash = "sha256-PObyZmmECxp6keRymYFGi4Uf07yNHu6rUIqSrRx2bPE=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  nativeBuildInputs = [
+    setuptools
+    pythonRelaxDepsHook
+  ];
 
   propagatedBuildInputs = [
     dataproperty
@@ -38,6 +42,10 @@ buildPythonPackage rec {
   nativeCheckInputs = [ pytestCheckHook ];
   pythonImportsCheck = [ "simplesqlite" ];
 
+  pythonRelaxDeps = [
+    "typepy"
+  ];
+
   meta = {
     description = "Python library to simplify SQLite database operations";
     homepage = "https://github.com/thombashi/simplesqlite";
