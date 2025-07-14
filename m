From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tree-sitter-markdown: disable automatic updates
Date: Mon, 14 Jul 2025 18:35:46 +0000
Message-ID: <425177.patch.a00f7aa126df@nixpkgs.nixlore.dev>
In-Reply-To: <425177@nixpkgs.nixlore.dev>
References: <425177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425177/commits/a00f7aa126df2d766abaa1617d71c90813f54054
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tree-sitter-markdown/default.nix    | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/tree-sitter-markdown/default.nix b/pkgs/development/python-modules/tree-sitter-markdown/default.nix
index 8f9584b13475..70511b603127 100644
--- a/pkgs/development/python-modules/tree-sitter-markdown/default.nix
+++ b/pkgs/development/python-modules/tree-sitter-markdown/default.nix
@@ -5,6 +5,7 @@
   setuptools,
   tree-sitter,
   pytestCheckHook,
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -37,6 +38,15 @@ buildPythonPackage rec {
     tree-sitter
   ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      # later versions have incompatible changes, pin it to the latest on PyPI
+      # reverse-dependencies also pull packages from PyPI, see:
+      # https://github.com/Textualize/textual/issues/5868
+      "--version=0.3.2"
+    ];
+  };
+
   meta = {
     description = "Markdown grammar for tree-sitter";
     homepage = "https://github.com/tree-sitter-grammars/tree-sitter-markdown";
