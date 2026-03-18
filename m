From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_keymap-drawer:_0.22.1_=E2=86=92_0.23.0?=
Date: Wed, 18 Mar 2026 18:05:35 +0000
Message-ID: <501083.patch.6ce04193e59b@nixpkgs.nixlore.dev>
In-Reply-To: <501083@nixpkgs.nixlore.dev>
References: <501083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501083/commits/6ce04193e59b8af9a2808c713aea29fa95fa2705
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/caksoylar/keymap-drawer/releases/tag/v0.23.0
---
 pkgs/by-name/ke/keymap-drawer/package.nix     | 26 +------------------
 .../python-modules/keymap-drawer/default.nix  |  9 ++-----
 2 files changed, 3 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/ke/keymap-drawer/package.nix b/pkgs/by-name/ke/keymap-drawer/package.nix
index 4847dbc713e0..2b77b42af1f5 100644
--- a/pkgs/by-name/ke/keymap-drawer/package.nix
+++ b/pkgs/by-name/ke/keymap-drawer/package.nix
@@ -1,28 +1,4 @@
 {
   python3,
-  fetchFromGitHub,
 }:
-
-let
-  python = python3.override {
-    packageOverrides = self: super: {
-      tree-sitter = super.tree-sitter.overrideAttrs {
-        version = "0.24.0";
-        src = fetchFromGitHub {
-          owner = "tree-sitter";
-          repo = "py-tree-sitter";
-          tag = "v0.24.0";
-          hash = "sha256-ZDt/8suteaAjGdk71l8eej7jDkkVpVDBIZS63SA8tsU=";
-          fetchSubmodules = true;
-        };
-        # keymap-drawer only requires tree-sitter-devicetree grammer, and
-        # the tests fail with numereous TREE_SITTER_LANGUAGE_VERSION
-        # related failures related to other grammers. Hence we disable the
-        # tests altogether, hoping that in the future this python3.override
-        # won't be needed at all.
-        doInstallCheck = false;
-      };
-    };
-  };
-in
-python.pkgs.toPythonApplication python.pkgs.keymap-drawer
+python3.pkgs.toPythonApplication python3.pkgs.keymap-drawer
diff --git a/pkgs/development/python-modules/keymap-drawer/default.nix b/pkgs/development/python-modules/keymap-drawer/default.nix
index b2deb98d9944..d0e8e97abe3a 100644
--- a/pkgs/development/python-modules/keymap-drawer/default.nix
+++ b/pkgs/development/python-modules/keymap-drawer/default.nix
@@ -19,7 +19,7 @@
   versionCheckHook,
 }:
 buildPythonPackage (finalAttrs: {
-  version = "0.22.1";
+  version = "0.23.0";
   pname = "keymap-drawer";
   pyproject = true;
   disabled = pythonOlder "3.12";
@@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
     owner = "caksoylar";
     repo = "keymap-drawer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-X3O5yspEdey03YQ6JsYN/DE9NUiq148u1W6LQpUQ3ns=";
+    hash = "sha256-yrZidTATnOPacAfdk0gFIgH/3MaZqVOjmzkWNnMa01s=";
   };
 
   build-system = [ poetry-core ];
@@ -68,10 +68,5 @@ buildPythonPackage (finalAttrs: {
       MattSturgeon
     ];
     mainProgram = "keymap";
-    # keymap-drawer currently requires tree-sitter 0.24.0
-    # See https://github.com/caksoylar/keymap-drawer/issues/183
-    # top-level package `keymap-drawer` is not broken due to this
-    # incompatibility, thanks to a Python override
-    broken = lib.versionAtLeast tree-sitter.version "0.25.0";
   };
 })
