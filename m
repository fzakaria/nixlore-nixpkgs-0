From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] formats: use AST-based approach for codegen
Date: Tue, 04 Aug 2026 11:34:16 +0000
Message-ID: <549114.patch.18bcb2238b53@nixpkgs.nixlore.dev>
In-Reply-To: <549114@nixpkgs.nixlore.dev>
References: <549114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549114/commits/18bcb2238b53ac9bdad0f8821f6d288254e0dcb0
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/formats.nix       | 44 +++++++++++++++++++--------------
 pkgs/pkgs-lib/tests/formats.nix | 15 +++--------
 2 files changed, 29 insertions(+), 30 deletions(-)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index e5f941af3770..155715d7657b 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -967,36 +967,44 @@ optionalAttrs allowAliases aliases
               # otherwise removeAttrs will fail.
               value = removeAttrs value [ "_imports" ];
               pythonGen = pkgs.writeText "pythonGen" ''
+                import ast
                 import json
                 import os
 
-                def recursive_repr(value: any) -> str:
+                def gen_ast_node(value: any) -> ast.expr:
                     if type(value) is list:
-                        return '\n'.join([
-                            "[",
-                            *[recursive_repr(x) + "," for x in value],
-                            "]",
-                        ])
-                    elif type(value) is dict and value.get("_type") == "raw":
-                        return value.get("value")
+                        return ast.List(elts=[gen_ast_node(x) for x in value])
                     elif type(value) is dict:
-                        return '\n'.join([
-                            "{",
-                            *[f"'{k.replace('\''', '\\\''')}': {recursive_repr(v)}," for k, v in value.items()],
-                            "}",
-                        ])
+                        if value.get("_type") == "raw":
+                            return ast.parse(value["value"], mode="eval").body
+                        else:
+                            return ast.Dict(
+                                keys=[ast.Constant(k) for k in value],
+                                values=[gen_ast_node(v) for v in value.values()],
+                            )
                     else:
-                        return repr(value)
+                        return ast.Constant(value)
+
+
+                tree = ast.Module(body=[], type_ignores=[])
 
                 with open(os.environ["NIX_ATTRS_JSON_FILE"], "r") as f:
                     attrs = json.load(f)
+
                     if attrs["imports"] is not None:
                         for i in attrs["imports"]:
-                            print(f"import {i}")
-                        print()
+                            tree.body.append(ast.parse(f"import {i}").body[0])
+
+                    for key, val in attrs["value"].items():
+                        tree.body.append(ast.Assign(
+                            targets=[ast.Name(id=key, ctx=ast.Store())],
+                            value=gen_ast_node(val),
+                        ))
+
+                ast.fix_missing_locations(tree)
+
+                print(ast.unparse(tree))
 
-                    for key, value in attrs["value"].items():
-                        print(f"{key} = {recursive_repr(value)}")
               '';
               preferLocalBuild = true;
               __structuredAttrs = true;
diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
index b03b44c99150..707112a56306 100644
--- a/pkgs/pkgs-lib/tests/formats.nix
+++ b/pkgs/pkgs-lib/tests/formats.nix
@@ -1145,21 +1145,12 @@ runBuildTests {
         import re
         import a.b.c
 
-        attrs = {
-            "conditional": 1 if True else 2,
-            "foo": None,
-        }
+        attrs = {"conditional": 1 if True else 2, "foo": None}
         bool = True
         float = 3.141
-        func = re.findall(r"\bf[a-z]*", "which foot or hand fell fastest")
+        func = re.findall("\\bf[a-z]*", "which foot or hand fell fastest")
         int = 10
-        list = [
-            None,
-            1,
-            "str",
-            True,
-            1 if True else 2,
-        ]
+        list = [None, 1, "str", True, 1 if True else 2]
         null = None
         str = "foo"
         str_special = "foo\ntesthello''''"
