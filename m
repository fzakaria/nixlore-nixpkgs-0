From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.mkdocs-jupyter: fix build
Date: Tue, 24 Feb 2026 03:15:34 +0000
Message-ID: <493542.patch.76cd20f571c4@nixpkgs.nixlore.dev>
In-Reply-To: <493542@nixpkgs.nixlore.dev>
References: <493542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493542/commits/76cd20f571c42e4f027e3c2ab799c12218814f68
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mkdocs-jupyter/default.nix          | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mkdocs-jupyter/default.nix b/pkgs/development/python-modules/mkdocs-jupyter/default.nix
index b03f7196e234..6d7f0ee85296 100644
--- a/pkgs/development/python-modules/mkdocs-jupyter/default.nix
+++ b/pkgs/development/python-modules/mkdocs-jupyter/default.nix
@@ -11,6 +11,7 @@
   pygments,
   pytestCheckHook,
   pytest-cov-stub,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -24,10 +25,17 @@ buildPythonPackage rec {
     hash = "sha256-DpJy/0lH4OxoPJJCOkv7QqJkd8EDqxpquCd+LcyPev4=";
   };
 
-  pythonRelaxDeps = [ "nbconvert" ];
+  pythonRelaxDeps = [
+    "ipykernel"
+    "nbconvert"
+  ];
 
   build-system = [ hatchling ];
 
+  nativeBuildInputs = [
+    writableTmpDirAsHomeHook
+  ];
+
   dependencies = [
     ipykernel
     jupytext
