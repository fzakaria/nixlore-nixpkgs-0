From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keymap-drawer: pin tree-sitter to 0.24.0
Date: Sat, 30 Aug 2025 21:26:12 +0000
Message-ID: <438719.patch.edbd0c3df3ed@nixpkgs.nixlore.dev>
In-Reply-To: <438719@nixpkgs.nixlore.dev>
References: <438719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438719/commits/edbd0c3df3ed0e61a8c3a26a065d6bd041e69c34
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

keymap-drawer currently requires tree-sitter 0.24.0, and does not work
correctly when run with 0.25+. Pin the input to 0.24.0 for now.

See: https://github.com/caksoylar/keymap-drawer/issues/183
and: https://github.com/caksoylar/keymap-drawer/commit/481a40d
---
 .../python-modules/keymap-drawer/default.nix         | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/keymap-drawer/default.nix b/pkgs/development/python-modules/keymap-drawer/default.nix
index 3591f44588fb..e18c319aa2fa 100644
--- a/pkgs/development/python-modules/keymap-drawer/default.nix
+++ b/pkgs/development/python-modules/keymap-drawer/default.nix
@@ -3,6 +3,7 @@
 
   buildPythonPackage,
   fetchFromGitHub,
+  fetchPypi,
   pythonOlder,
 
   nix-update-script,
@@ -46,7 +47,16 @@ buildPythonPackage {
     pydantic-settings
     pyparsing
     pyyaml
-    tree-sitter
+    # keymap-drawer currently requires tree-sitter 0.24.0
+    # See https://github.com/caksoylar/keymap-drawer/issues/183
+    (tree-sitter.overrideAttrs rec {
+      version = "0.24.0";
+      src = fetchPypi {
+        inherit version;
+        inherit (tree-sitter) pname;
+        hash = "sha256-q9la9lyi9Pfso1Y0M5HtZp52Tzd0i1NSlG8A9/x45zQ=";
+      };
+    })
     tree-sitter-grammars.tree-sitter-devicetree
   ];
 
