From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tree-sitter-markdown: remove update script override
Date: Mon, 08 Sep 2025 04:51:02 +0000
Message-ID: <441118.patch.cb3e1ee48162@nixpkgs.nixlore.dev>
In-Reply-To: <441118@nixpkgs.nixlore.dev>
References: <441118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441118/commits/cb3e1ee48162dc50032b6a66b5634aa72626336d
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes creating PRs like https://github.com/NixOS/nixpkgs/pull/441010.

This was added in https://github.com/NixOS/nixpkgs/pull/425177 with the
idea of freezing updates and manually bumping the version in the update script,
but turns out python updates don't care about custom update scripts
and that was ignored.

Until there's another issue with this package being ahead of PyPi
releases (eg. with textual), we can use the latest GitHub release for simplicity. The best
would be fetching this from PyPi instead.
---
 .../python-modules/tree-sitter-markdown/default.nix   | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/development/python-modules/tree-sitter-markdown/default.nix b/pkgs/development/python-modules/tree-sitter-markdown/default.nix
index 554324248f4b..2fcc34269bb8 100644
--- a/pkgs/development/python-modules/tree-sitter-markdown/default.nix
+++ b/pkgs/development/python-modules/tree-sitter-markdown/default.nix
@@ -5,12 +5,10 @@
   setuptools,
   tree-sitter,
   pytestCheckHook,
-  nix-update-script,
 }:
 
 buildPythonPackage rec {
   pname = "tree-sitter-markdown";
-  # only update to the latest version on PyPI
   version = "0.5.0";
   pyproject = true;
 
@@ -38,15 +36,6 @@ buildPythonPackage rec {
     tree-sitter
   ];
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      # later versions have incompatible changes, pin it to the latest on PyPI
-      # reverse-dependencies also pull packages from PyPI, see:
-      # https://github.com/Textualize/textual/issues/5868
-      "--version=0.3.2"
-    ];
-  };
-
   meta = {
     description = "Markdown grammar for tree-sitter";
     homepage = "https://github.com/tree-sitter-grammars/tree-sitter-markdown";
