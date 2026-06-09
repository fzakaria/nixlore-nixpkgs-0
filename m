From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python3Packages.pyxdg: fix for python 3.14
Date: Tue, 09 Jun 2026 11:58:43 +0000
Message-ID: <529901.patch.c8be42be7a75@nixpkgs.nixlore.dev>
In-Reply-To: <529901@nixpkgs.nixlore.dev>
References: <529901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529901/commits/c8be42be7a75112cbfb953bdeb72e99421928c81
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyxdg/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/pyxdg/default.nix b/pkgs/development/python-modules/pyxdg/default.nix
index 5923f1480440..6710dd4f2dbe 100644
--- a/pkgs/development/python-modules/pyxdg/default.nix
+++ b/pkgs/development/python-modules/pyxdg/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitLab,
+  fetchpatch2,
   pytestCheckHook,
   setuptools,
 }:
@@ -21,6 +22,14 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-TrFQzfkXabmfpGYwhxD1UVY1F645KycfSPPrMJFAe+0=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "python314-ast.diff";
+      url = "https://gitlab.freedesktop.org/xdg/pyxdg/-/commit/9291d419017263c922869d79ac1fe8d423e5f929.diff";
+      sha256 = "sha256-sFChDLwBvJWkZES7mZszVChmwCuc9+oAi9fMUcwF298=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace test/test_basedirectory.py \
       --replace-fail "from imp import reload" "from importlib import reload"
