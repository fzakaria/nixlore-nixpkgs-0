From: "sodiboo" <git@sodi.boo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] write more thorough documentation on `pkgs.formats.kdl`
Date: Sun, 20 Jul 2025 05:22:02 +0000
Message-ID: <426828.patch.ad7ad9c7f0b1@nixpkgs.nixlore.dev>
In-Reply-To: <426828@nixpkgs.nixlore.dev>
References: <426828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426828/commits/ad7ad9c7f0b172ebfc449af64758c73d7e7fd39a
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/settings-options.section.md   | 175 ++++++++++++++----
 1 file changed, 143 insertions(+), 32 deletions(-)

diff --git a/nixos/doc/manual/development/settings-options.section.md b/nixos/doc/manual/development/settings-options.section.md
index 43bcc36a4b43..7aa4fe758c87 100644
--- a/nixos/doc/manual/development/settings-options.section.md
+++ b/nixos/doc/manual/development/settings-options.section.md
@@ -370,63 +370,174 @@ have a predefined type and string generator already declared under
     and returning a set with [KDL](https://kdl.dev/)-specific attributes `type`,
     `lib` and `generate` as specified [below](#pkgs-formats-result).
 
-    `generate` produces a KDL file given a list of KDL `node`s.
+    The `version` argument is used by the generator to choose which syntax revision to use.
+    As the data model between both KDL specs are identical, the Nix library interface is identical for both.
 
-    `lib` is a set containing the functions `node` and `typed`, which are helper
-    functions intended to facilitate generating the required structure for pkgs.formats.kdl
-    in an ergonomic way.
+    KDL is different from most of the other formats, because it does not primarily compose with attrsets.
+    Nevertheless, it can be represented in Nix.
 
-    Their signatures are as follows:
+    The main type of the KDL format is the [KDL document](https://kdl.dev/spec/#name-document),
+    which is fundamentally a list of [KDL nodes](https://kdl.dev/spec/#name-node).
 
-    `node`:
+    The Nix representation of a KDL node is an attrset with the following elements:
 
-    ```nix
-    name: type: arguments: properties: children: { inherit name type arguments properties children; };
-    ```
+    - `name` is the name of the node. It is a string. (required)
+    - `type` is the [Type Annotation](https://kdl.dev/spec/#name-type-annotation) of the node. It is a string or `null`. (default: `null`)
+    - `arguments` is the [Arguments](https://kdl.dev/spec/#name-argument) of the node. It is a list of KDL values. (default: `[]`)
+    - `properties` is the [Properties](https://kdl.dev/spec/#name-property) of the node. It is an attrset of KDL values. (default: `{}`)
+    - `children` is the [Children block](https://kdl.dev/spec/#name-children-block) of the node. It is a KDL document. (default: `[]`)
+
+    A KDL value (the element of `arguments` and `properties`) comes in one of two forms. Either, it can be a scalar value on its own:
 
-    `typed`:
+    - `null`
+    - a boolean
+    - an integer
+    - a floating pointer number
+    - a string
+    - a path (coerced to a string in the KDL document)
+
+    Or, a KDL value can have a type. In this case, it is represented as an attrset with the names `type` and `value`,
+    where `type` is identical to the type of a node, and `value` is obligatory.
+
+    And lastly, a KDL document is just a list of KDL nodes. As such, you can specify a KDL document like so:
 
     ```nix
-    type: value: { inherit type value; };
+    [
+      {
+        name = "hello";
+        arguments = ["world"];
+        children = [
+          {
+            name = "foo";
+            properties = {
+              x = 5.0;
+              y = {
+                type = "i16";
+                value = 4;
+              };
+            };
+          }
+        ];
+      }
+    ]
     ```
 
-    This allows writing the KDL node
+    And this is equivalent to the following KDL file:
 
     ```kdl
-    name "arg1" (special-type)"arg2" prop=1 {
-      child
+    hello "world" {
+      foo x=5.0 y=(i16)4
+    }
+    ```
+
+    Additionally, the `lib` provided by this format has two helper functions, to make the above a bit more ergonomic:
+    ```nix
+    {
+      node = name: type: arguments: properties: children: { inherit name type arguments properties children; };
+      typed = type: value: { inherit type value; };
     }
     ```
 
-    as
+    Using these, you can write the same document like so:
 
     ```nix
-    (node "name" null [ "arg1" (typed "special-type" "arg2") ] { prop = 1; } [
-      (node "child" null [ ] { } [ ])
-    ])
+    [
+      (node "hello" null ["world"] {} [
+        (node "foo" null [] { x=5.0; y=typed "i16" 4; } [])
+      ])
+    ]
     ```
 
-    instead of
+    For use in modules, this format provides an option type `type`. It defines the type of a KDL document, as described above.
+    However, the KDL document provided by the `type` of this format has a unique restriction: it can only be defined in one location.
+    This is because the merging of KDL configurations is highly application-dependent, and it is fundamentally incorrect
+    to define it from several locations.
+
+    Modules with a KDL configuration should make sure that one of the following is true:
+
+    - They reserve the config *entirely to the user*, making sure any "default configuration" can be applied *independent* of this config file
+    - They define configuration themselves, and expose an `extraConfig` style option to insert additional nodes.
+
+    The document type also allows "splatting" a configuration, and conditional nodes with `lib.mkIf`. These features should be preferred, as they make the evaluation lazier and less prone to recursion errors. To "splat" a partial document, simply insert it in place of where a node is expected.
+
+    A full example of the `type` is like so:
 
     ```nix
     {
-      name = "name";
-      arguments = [
-        "arg1"
-        {
-          type = "special-type";
-          value = "arg2";
-        }
-      ];
-      properties = { prop = 1; };
-      children = [
-        {
-          name = "child";
-        }
+      lib,
+      pkgs,
+      config,
+      ...
+    }:
+    let
+      cfg = config.services.foo;
+      kdl = pkgs.formats.kdl { version = 2; };
+    in {
+      options.services.foo = {
+        state-directory = lib.mkOption {
+          type = lib.types.str;
+          default = "/var/lib/foo";
+        };
+
+        # Let's say `foo` can listen in many ways:
+        #
+        # listen (port)7462
+        # listen (unix)"/run/foo/bar.sock"
+        #
+        listen = lib.mkOption {
+          type = lib.types.attrTag {
+            port = lib.mkOption { type = lib.types.port; };
+            unix = lib.mkOption { type = lib.types.str; };
+          };
+          default.unix = "/run/foo/bar.sock";
+        };
+
+        extraConfig = lib.mkOption {
+          type = kdl.type;
+          default = [];
+          description = ''
+            Additional configuration applied to `foo`.
+          '';
+        };
+
+        rendered = lib.mkOption {
+          type = kdl.type;
+          description = ''
+            The configuration of `foo`, as rendered from all the other options in this module.
+            You can `lib.mkForce` this to control the full configuration file.
+            Use {option}`services.foo.extraConfig` to append to it.
+          '';
+          defaultText = "a KDL document based on `services.foo.*`"
+        };
+      };
+
+      # recommended to define the value with the normal priority.
+      config.services.foo.rendered = let
+        inherit (kdl.lib) node typed;
+      in [
+        (node "state-directory" null [cfg.state-directory] {} [])
+
+        # somewhat contrived, to show off `lib.mkIf` in here
+        (lib.mkIf (cfg.listen?port) (
+          (node "listen" null [(typed "port" cfg.listen.port)] {} [])
+        ))
+        (lib.mkIf (cfg.listen?unix) (
+          (node "listen" null [(typed "unix" cfg.listen.unix)] {} [])
+        ))
+
+        # splatting: this inserts all the nodes from `extraConfig`.
+        cfg.extraConfig
       ];
     }
     ```
 
+    The value of `cfg.rendered` in the above configuration will be a *normalized* KDL document: all "splats" will be flattened, and any `mkIf`s will be evaluated.
+
+    Lastly, the `generate` output of the KDL format (`kdl.generate`) will take a normalized KDL document, and produces a derivation with the configuration file.
+
+    Note that the "splatting" and `lib.mkIf` functionality is only available when the document is assigned to an option of type `kdl.type`.
+    These features do not work if you bypass the normalization, and directly pass nodes into `kdl.generate`.
+
 `pkgs.formats.elixirConf { elixir ? pkgs.elixir }`
 
 :   A function taking an attribute set with values
