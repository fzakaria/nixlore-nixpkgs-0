From: "rad4day" <rad4day@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_python3Packages.molecule-plugins_23.5.3_?= =?utf-8?q?=E2=86=92_25.8.12?=
Date: Tue, 09 Dec 2025 10:38:10 +0000
Message-ID: <469255.c3631523289@nixpkgs.nixlore.dev>
In-Reply-To: <469255@nixpkgs.nixlore.dev>
References: <469255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469255#issuecomment-3631523289
X-GitHub-Login: rad4day
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch should fix the problem, I am currently not able to go deep enough through CONTRIBUTING.md to open a PR, though:

```patch
 diff --git a/pkgs/development/python-modules/molecule/plugins.nix b/pkgs/development/python-modules/molecule/plugins.nix
index 3d98ecd03980..80a0ceeb1de3 100644
--- a/pkgs/development/python-modules/molecule/plugins.nix
+++ b/pkgs/development/python-modules/molecule/plugins.nix
@@ -9,12 +9,13 @@

 buildPythonPackage rec {
   pname = "molecule-plugins";
-  version = "23.5.3";
+  version = "25.8.12";
   format = "pyproject";

   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-orFDfVMtc24/vG23pp7FM+IzSyEV/5JFoLJ3LtlzjSM=";
+    inherit version;
+    pname = "molecule_plugins";
+    hash = "sha256-dfMnY+kCdb/CS8wNJ7m7IqyXNli/kCsuPor44qHDIIM=";
   };

   # reverse the dependency
```
