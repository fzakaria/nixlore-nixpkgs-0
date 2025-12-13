From: "Elliot Berman" <eberman@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.textual: Use explicit tree-sitter language dependencies
Date: Sat, 13 Dec 2025 16:05:55 +0000
Message-ID: <470472.patch.9712a0910839@nixpkgs.nixlore.dev>
In-Reply-To: <470472@nixpkgs.nixlore.dev>
References: <470472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470472/commits/9712a09108390c23767e5e5806da71e111c976b1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tree-sitter-languages is deprecated and broken on the latest version of
tree-sitter. Thus, textual doesn't support syntax highlighting of any
languages right now. tree-sitter-language-pack is a replacement fork for
tree-sitter-languages, but isn't plug-and-play with textual. Add
dependencies for all the currently Python-packaged tree-sitter
languages, so that at least some languages work with textual.

(cherry picked from commit cd42d815fec8c93286a9db7e52c83ef5b1a48ea0)
---
 .../python-modules/textual/default.nix        | 26 +++++++++++++++----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix
index 7935a74ae0b0..3e072d595d7d 100644
--- a/pkgs/development/python-modules/textual/default.nix
+++ b/pkgs/development/python-modules/textual/default.nix
@@ -15,7 +15,16 @@
 
   # optional-dependencies
   tree-sitter,
-  tree-sitter-languages,
+  tree-sitter-c-sharp,
+  tree-sitter-html,
+  tree-sitter-javascript,
+  tree-sitter-make,
+  tree-sitter-markdown,
+  tree-sitter-python,
+  tree-sitter-rust,
+  tree-sitter-sql,
+  tree-sitter-yaml,
+  tree-sitter-zeek,
 
   # tests
   jinja2,
@@ -24,8 +33,6 @@
   pytestCheckHook,
   syrupy,
   time-machine,
-  tree-sitter-markdown,
-  tree-sitter-python,
 }:
 
 buildPythonPackage rec {
@@ -58,8 +65,17 @@ buildPythonPackage rec {
   optional-dependencies = {
     syntax = [
       tree-sitter
-    ]
-    ++ lib.optionals (!tree-sitter-languages.meta.broken) [ tree-sitter-languages ];
+      tree-sitter-c-sharp
+      tree-sitter-html
+      tree-sitter-javascript
+      tree-sitter-make
+      tree-sitter-markdown
+      tree-sitter-python
+      tree-sitter-rust
+      tree-sitter-sql
+      tree-sitter-yaml
+      tree-sitter-zeek
+    ];
   };
 
   nativeCheckInputs = [
