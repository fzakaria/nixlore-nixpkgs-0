From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] lib.types: add rawRon type
Date: Thu, 11 Sep 2025 21:52:53 +0000
Message-ID: <442207.patch.cad6f6eb1b31@nixpkgs.nixlore.dev>
In-Reply-To: <442207@nixpkgs.nixlore.dev>
References: <442207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442207/commits/cad6f6eb1b31a5b7461bdf987368719db75bfb13
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                          |  5 ++++
 lib/tests/modules/rawRon.nix                  | 29 +++++++++++++++++++
 lib/types.nix                                 |  8 +++++
 .../development/option-types.section.md       |  8 +++++
 4 files changed, 50 insertions(+)
 create mode 100644 lib/tests/modules/rawRon.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 96adcaecec8b..bb0c0201e880 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -825,6 +825,11 @@ checkConfigError 'Please use.*lib.types.addCheck.*instead' config.adhocFail.foo
 checkConfigError 'A definition for option .* is not of type .*' config.addCheckFail.bar.baz ./v2-check-coherence.nix
 checkConfigOutput '^true$' config.result ./v2-check-coherence.nix
 
+# types.rawRon
+checkConfigOutput '{"_type":"ron-raw","value":"raw_value"}' config.validRaw ./rawRon.nix
+checkConfigOutput '{"_type":"ron-raw","value":"MyEnum::Variant\(1\)"}' config.anotherValidRaw ./rawRon.nix
+checkConfigError 'A definition for option .* is not of type .raw RON value.*' config.invalidNotRonRaw ./rawRon.nix
+
 # types.ronChar
 checkConfigOutput '{"_type":"ron-char","value":"a"}' config.validChar ./ronChar.nix
 checkConfigOutput '{"_type":"ron-char","value":"z"}' config.anotherValidChar ./ronChar.nix
diff --git a/lib/tests/modules/rawRon.nix b/lib/tests/modules/rawRon.nix
new file mode 100644
index 000000000000..bd243407bb25
--- /dev/null
+++ b/lib/tests/modules/rawRon.nix
@@ -0,0 +1,29 @@
+{ lib, ... }:
+let
+  # Mock mkRaw since lib.ron doesn't exist in this branch yet
+  mkRaw = value: {
+    _type = "ron-raw";
+    inherit value;
+  };
+in
+{
+  options = {
+    validRaw = lib.mkOption {
+      type = lib.types.rawRon;
+    };
+
+    anotherValidRaw = lib.mkOption {
+      type = lib.types.rawRon;
+    };
+
+    invalidNotRonRaw = lib.mkOption {
+      type = lib.types.rawRon;
+    };
+  };
+
+  config = {
+    validRaw = mkRaw "raw_value";
+    anotherValidRaw = mkRaw "MyEnum::Variant(1)";
+    invalidNotRonRaw = "plain_string";
+  };
+}
diff --git a/lib/types.nix b/lib/types.nix
index c867bca76f9f..95eff9e66605 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1020,6 +1020,14 @@ let
         merge = mergeEqualOption;
       };
 
+      rawRon = mkOptionType {
+        name = "rawRon";
+        description = "raw RON value";
+        descriptionClass = "noun";
+        check = x: isType "ron-raw" x && isString x.value;
+        merge = mergeEqualOption;
+      };
+
       ronChar = mkOptionType {
         name = "ronChar";
         description = "RON character";
diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index 9cc53806f9df..5c7693add3db 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -239,6 +239,14 @@ merging is handled.
 :   A string wrapped using `lib.mkLuaInline`. Allows embedding lua expressions
     inline within generated lua. Multiple definitions cannot be merged.
 
+`types.rawRon`
+
+:   A RON (Rusty Object Notation) raw value. This type accepts attribute sets
+    with `_type = "ron-raw"` and a `value` field containing a string that will be
+    injected directly as raw RON syntax. Use `lib.ron.mkRaw` to create values of
+    this type. Useful for injecting complex RON expressions or features not natively
+    supported by the RON builder. Multiple definitions cannot be merged.
+
 `types.ronChar`
 
 :   A RON (Rusty Object Notation) character value. This type accepts attribute sets
