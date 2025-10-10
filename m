From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] keymap-drawer: Make tree-sitter override much more robust
Date: Fri, 10 Oct 2025 08:02:32 +0000
Message-ID: <450602.patch.447150af5019@nixpkgs.nixlore.dev>
In-Reply-To: <450602@nixpkgs.nixlore.dev>
References: <450602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450602/commits/447150af501995933b41690d9d17ca36460051ba
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keymap-drawer/package.nix     | 28 +++++++++++++++++--
 .../python-modules/keymap-drawer/default.nix  | 17 ++++-------
 2 files changed, 32 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ke/keymap-drawer/package.nix b/pkgs/by-name/ke/keymap-drawer/package.nix
index 201141b2f7c4..4847dbc713e0 100644
--- a/pkgs/by-name/ke/keymap-drawer/package.nix
+++ b/pkgs/by-name/ke/keymap-drawer/package.nix
@@ -1,4 +1,28 @@
 {
-  python3Packages,
+  python3,
+  fetchFromGitHub,
 }:
-python3Packages.toPythonApplication python3Packages.keymap-drawer
+
+let
+  python = python3.override {
+    packageOverrides = self: super: {
+      tree-sitter = super.tree-sitter.overrideAttrs {
+        version = "0.24.0";
+        src = fetchFromGitHub {
+          owner = "tree-sitter";
+          repo = "py-tree-sitter";
+          tag = "v0.24.0";
+          hash = "sha256-ZDt/8suteaAjGdk71l8eej7jDkkVpVDBIZS63SA8tsU=";
+          fetchSubmodules = true;
+        };
+        # keymap-drawer only requires tree-sitter-devicetree grammer, and
+        # the tests fail with numereous TREE_SITTER_LANGUAGE_VERSION
+        # related failures related to other grammers. Hence we disable the
+        # tests altogether, hoping that in the future this python3.override
+        # won't be needed at all.
+        doInstallCheck = false;
+      };
+    };
+  };
+in
+python.pkgs.toPythonApplication python.pkgs.keymap-drawer
diff --git a/pkgs/development/python-modules/keymap-drawer/default.nix b/pkgs/development/python-modules/keymap-drawer/default.nix
index e18c319aa2fa..fb6083a90802 100644
--- a/pkgs/development/python-modules/keymap-drawer/default.nix
+++ b/pkgs/development/python-modules/keymap-drawer/default.nix
@@ -3,7 +3,6 @@
 
   buildPythonPackage,
   fetchFromGitHub,
-  fetchPypi,
   pythonOlder,
 
   nix-update-script,
@@ -47,16 +46,7 @@ buildPythonPackage {
     pydantic-settings
     pyparsing
     pyyaml
-    # keymap-drawer currently requires tree-sitter 0.24.0
-    # See https://github.com/caksoylar/keymap-drawer/issues/183
-    (tree-sitter.overrideAttrs rec {
-      version = "0.24.0";
-      src = fetchPypi {
-        inherit version;
-        inherit (tree-sitter) pname;
-        hash = "sha256-q9la9lyi9Pfso1Y0M5HtZp52Tzd0i1NSlG8A9/x45zQ=";
-      };
-    })
+    tree-sitter
     tree-sitter-grammars.tree-sitter-devicetree
   ];
 
@@ -80,5 +70,10 @@ buildPythonPackage {
       MattSturgeon
     ];
     mainProgram = "keymap";
+    # keymap-drawer currently requires tree-sitter 0.24.0
+    # See https://github.com/caksoylar/keymap-drawer/issues/183
+    # top-level package `keymap-drawer` is not broken due to this
+    # incompatibility, thanks to a Python override
+    broken = lib.versionAtLeast tree-sitter.version "0.25.0";
   };
 }
