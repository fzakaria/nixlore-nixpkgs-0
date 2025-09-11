From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] pkgs.formats.ron: init
Date: Thu, 11 Sep 2025 21:53:00 +0000
Message-ID: <442207.patch.dcdb45ce8a5f@nixpkgs.nixlore.dev>
In-Reply-To: <442207@nixpkgs.nixlore.dev>
References: <442207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442207/commits/dcdb45ce8a5fcc2e282494c2cce4a10e806a3b16
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/formats.nix       | 60 +++++++++++++++++++++
 pkgs/pkgs-lib/tests/formats.nix | 92 +++++++++++++++++++++++++++++++++
 2 files changed, 152 insertions(+)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 4a81c1319463..21df66efd5ba 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -1084,4 +1084,64 @@ optionalAttrs allowAliases aliases
 
       generate = name: value: pkgs.writeText name (lib.generators.toPlist { inherit escape; } value);
     };
+
+  ron =
+    { }:
+    {
+      type =
+        let
+          inherit (lib.types)
+            rawRon
+            ronChar
+            ronEnum
+            ronMapOf
+            ronNamedStructOf
+            ronOptionalOf
+            ronTupleEnumOf
+            ronTupleOf
+            ;
+
+          valueType = oneOf [
+            bool
+            int
+            float
+            str
+            path
+            rawRon
+            ronChar
+            (attrsOf valueType)
+            (listOf valueType)
+            (ronOptionalOf valueType)
+            (ronMapOf valueType valueType)
+            (ronNamedStructOf valueType)
+            # Override check to accept any tuple
+            (
+              (ronTupleOf valueType 0)
+              // {
+                check = x: lib.types.isType "ron-tuple" x && isList x.values;
+              }
+            )
+            # Override check to accept any enum variant
+            (
+              (ronEnum [ ])
+              // {
+                check = x: lib.types.isType "ron-enum" x && isString x.variant && !(x ? values);
+              }
+            )
+            # Override check to accept any tuple enum
+            (
+              (ronTupleEnumOf valueType [ ] 0)
+              // {
+                check = x: lib.types.isType "ron-enum" x && isString x.variant && x ? values && isList x.values;
+              }
+            )
+          ]
+          // {
+            description = "RON value";
+          };
+        in
+        valueType;
+
+      generate = name: value: pkgs.writeText name (lib.ron.toRON { } value);
+    };
 }
diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
index ccbda6b7086e..d05ef1adb5fe 100644
--- a/pkgs/pkgs-lib/tests/formats.nix
+++ b/pkgs/pkgs-lib/tests/formats.nix
@@ -1080,4 +1080,96 @@ runBuildTests {
       </dict>
       </plist>'';
   };
+
+  ronAtoms = shouldPass (
+    let
+      format = formats.ron { };
+    in
+    {
+      inherit format;
+      input = {
+        false = false;
+        true = true;
+        int = 10;
+        float = 3.141;
+        str = "foo";
+        attrs.foo = lib.ron.mkOptional null;
+        list = [
+          1
+          2
+          3
+        ];
+        char = lib.ron.mkChar "a";
+        optional_some = lib.ron.mkOptional 42;
+        optional_none = lib.ron.mkOptional null;
+        enum_simple = lib.ron.mkEnum { variant = "Red"; };
+        enum_tuple = lib.ron.mkEnum {
+          variant = "Point";
+          values = [
+            10
+            20
+          ];
+        };
+        tuple = lib.ron.mkTuple [
+          1
+          "hello"
+          true
+        ];
+        named_struct = lib.ron.mkNamedStruct {
+          name = "Point";
+          value = {
+            x = 10;
+            y = 20;
+          };
+        };
+        map = lib.ron.mkMap [
+          {
+            key = "a";
+            value = 1;
+          }
+          {
+            key = "b";
+            value = 2;
+          }
+        ];
+        raw = lib.ron.mkRaw "CustomValue";
+      };
+      expected = ''
+        (
+            attrs: (
+                foo: None,
+            ),
+            char: 'a',
+            enum_simple: Red,
+            enum_tuple: Point(10, 20),
+            false: false,
+            float: 3.141,
+            int: 10,
+            list: [
+                1,
+                2,
+                3,
+            ],
+            map: {
+                "a": 1,
+                "b": 2,
+            },
+            named_struct: Point(
+                x: 10,
+                y: 20,
+            ),
+            optional_none: None,
+            optional_some: Some(42),
+            raw: CustomValue,
+            str: "foo",
+            true: true,
+            tuple: (
+                1,
+                "hello",
+                true,
+            ),
+        )
+      '';
+    }
+  );
 }
