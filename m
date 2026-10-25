From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.reconplogger: allow later testfixtures releases
Date: Sun, 25 Oct 2026 11:40:19 +0000
Message-ID: <578758.patch.85513e7e9dfb@nixpkgs.nixlore.dev>
In-Reply-To: <578758@nixpkgs.nixlore.dev>
References: <578758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578758/commits/85513e7e9dfb3fd8b8d94442c403fea501833ea9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/reconplogger/default.nix            | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/reconplogger/default.nix b/pkgs/development/python-modules/reconplogger/default.nix
index aa6b53368567..605dcebe1e56 100644
--- a/pkgs/development/python-modules/reconplogger/default.nix
+++ b/pkgs/development/python-modules/reconplogger/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   flask,
   logmatic-python,
   pytestCheckHook,
@@ -23,6 +24,15 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-/+nPLji8iGTBpWTCR83JRfxMltMYjP62KrB+HRTQQE8=";
   };
 
+  patches = [
+    # Support for later testfixtures releases, https://github.com/omni-us/reconplogger/pull/22
+    (fetchpatch2 {
+      name = "testfixtures-12.patch";
+      url = "https://github.com/omni-us/reconplogger/commit/0ad58ef25cc4dcc6b65fc90b01f1fef68d24fa91.patch";
+      hash = "sha256-g6Pfjx9Iyf6pz+V7oCoIJBDqIH3LJ24EHDyAMjrYtYk=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
