From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uproot: 5.7.6 -> 5.7.7
Date: Wed, 07 Oct 2026 12:13:30 +0000
Message-ID: <571294.patch.6e23f821163c@nixpkgs.nixlore.dev>
In-Reply-To: <571294@nixpkgs.nixlore.dev>
References: <571294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571294/commits/6e23f821163c08e0138c1cf0f4323fc438813e7b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scikit-hep/uproot5/compare/v5.7.6...v5.7.7

Changelog: https://github.com/scikit-hep/uproot5/releases/tag/v5.7.7
---
 pkgs/development/python-modules/uproot/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uproot/default.nix b/pkgs/development/python-modules/uproot/default.nix
index ecf9ff1f1ffc..eecf88d86f7f 100644
--- a/pkgs/development/python-modules/uproot/default.nix
+++ b/pkgs/development/python-modules/uproot/default.nix
@@ -27,7 +27,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "uproot";
-  version = "5.7.6";
+  version = "5.7.7";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -35,9 +35,18 @@ buildPythonPackage (finalAttrs: {
     owner = "scikit-hep";
     repo = "uproot5";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9dUquO9B1WHPy8fjbaZVpdhY/2EtK+lxYp08tXuV3xY=";
+    hash = "sha256-uEFX5VRG6baA0NPubjTQLJo3zxOrc+rISiQUAKRDbjw=";
   };
 
+  # shutil.copy preserves the read-only permissions of the test files from the nix store,
+  # which then cannot be opened in update mode.
+  postPatch = ''
+    substituteInPlace tests/test_1687_rntuple_update.py tests/test_1690_ttree_inplace.py \
+      --replace-fail \
+        "shutil.copy(" \
+        "shutil.copyfile("
+  '';
+
   build-system = [
     hatch-vcs
     hatchling
