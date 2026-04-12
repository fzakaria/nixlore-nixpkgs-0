From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] lib/types: add types.record
Date: Sun, 12 Apr 2026 07:41:52 +0000
Message-ID: <509197.patch.b30e436b84bc@nixpkgs.nixlore.dev>
In-Reply-To: <509197@nixpkgs.nixlore.dev>
References: <509197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509197/commits/b30e436b84bc0c07c7d9a7176945a6496a1db0c3
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A lightweight typed struct: a fixed set of named, typed fields with
optional defaults, plus an optional `finalise` hook for derived
defaults that depend on the attrsOf key or sibling fields.

Unlike `submodule`, `record` performs no evalModules fixpoint, no
imports resolution, no _module.args plumbing and no
unmatched-definitions tree walk; it simply runs mergeDefinitions once
per declared field. This makes it suitable for heavily-instantiated
`attrsOf (submodule ...)` options whose element modules are pure data
(environment.etc, systemd.units, users.users, ...), where the
per-instance cost of a full module fixpoint dominates evaluation.

getSubOptions emits option-shaped stubs so the manual's sub-option
listing keeps working.

Cumulative effect of this + the follow-up conversions (etc, tmpfiles,
wrappers, firewall, systemd.units, pam.rules, users/groups) on a
real-world config (`nixosConfigurations.eve`, 151 etc + 235 units +
51 users + 74 groups + 24 pam services + 18 wrappers, ~12k drv
closure):

  nrThunks         40639356 -> 35264254  (-13.2%)
  nrFunctionCalls  25936194 -> 21854585  (-15.7%)
  gc.totalBytes      4009MB -> 3673MB     (-8.4%)
  maxRSS             3251MB -> 2885MB    (-11.3%)
  cpuTime (med/5)    44.23s -> 43.31s     (-2.1%)

system.build.toplevel of that config is unchanged modulo
system.nixos.revision / nixpkgs-source-path fan-out.

Prior art / discussion: NixOS/nixpkgs#257511, NixOS/nixpkgs#334680,
NixOS/nixpkgs#437972.
---
 lib/tests/modules.sh                        |   8 ++
 lib/tests/modules/record-bad-field-type.nix |   3 +
 lib/tests/modules/record-bad-field.nix      |   3 +
 lib/tests/modules/record.nix                |  35 ++++++
 lib/types.nix                               | 133 ++++++++++++++++++++
 5 files changed, 182 insertions(+)
 create mode 100644 lib/tests/modules/record-bad-field-type.nix
 create mode 100644 lib/tests/modules/record-bad-field.nix
 create mode 100644 lib/tests/modules/record.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index fbbf95e7c30f..d4a99d48f38b 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -168,6 +168,14 @@ checkConfigError() {
     fi
 }
 
+# types.record
+checkConfigOutput '^"alice"$' config.people.alice.name ./record.nix
+checkConfigOutput '^true$' config.people.alice.cool ./record.nix
+checkConfigOutput '^2019$' config.people.bob.since ./record.nix
+checkConfigOutput '^false$' config.people.bob.cool ./record.nix
+checkConfigError 'unknown field.s.: age' config.people.alice.name ./record.nix ./record-bad-field.nix
+checkConfigError 'is not of type .signed integer' config.people.alice.since ./record.nix ./record-bad-field-type.nix
+
 # Shorthand meta attribute does not duplicate the config
 checkConfigOutput '^"one two"$' config.result ./shorthand-meta.nix
 
diff --git a/lib/tests/modules/record-bad-field-type.nix b/lib/tests/modules/record-bad-field-type.nix
new file mode 100644
index 000000000000..efccee27dde1
--- /dev/null
+++ b/lib/tests/modules/record-bad-field-type.nix
@@ -0,0 +1,3 @@
+{
+  people.alice.since = "forever";
+}
diff --git a/lib/tests/modules/record-bad-field.nix b/lib/tests/modules/record-bad-field.nix
new file mode 100644
index 000000000000..215d451e714c
--- /dev/null
+++ b/lib/tests/modules/record-bad-field.nix
@@ -0,0 +1,3 @@
+{
+  people.alice.age = 1;
+}
diff --git a/lib/tests/modules/record.nix b/lib/tests/modules/record.nix
new file mode 100644
index 000000000000..08be32950987
--- /dev/null
+++ b/lib/tests/modules/record.nix
@@ -0,0 +1,35 @@
+{ lib, ... }:
+let
+  inherit (lib) mkOption types;
+  person = types.record {
+    fields = {
+      since = {
+        type = types.int;
+      };
+      name = {
+        type = types.str;
+      };
+      cool = {
+        type = types.bool;
+        default = true;
+      };
+    };
+    finalise =
+      {
+        name,
+        self,
+        fields,
+      }:
+      {
+        name = lib.mkDefault name;
+      };
+  };
+in
+{
+  options.people = mkOption { type = types.attrsOf person; };
+  config.people.alice.since = 2016;
+  config.people.bob = {
+    since = 2019;
+    cool = false;
+  };
+}
diff --git a/lib/types.nix b/lib/types.nix
index b3c40208c2c9..c6fe17bf8d3a 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1127,6 +1127,139 @@ rec {
       nestedTypes.elemType = elemType;
     };
 
+  # A lightweight typed record: a fixed set of named, typed fields with
+  # optional defaults. Unlike `submodule`, this performs no `evalModules`
+  # fixpoint, no imports resolution, no `_module.args` plumbing and no
+  # unmatched-definitions tree walk — it merely runs `mergeDefinitions`
+  # once per declared field. Intended for heavily-instantiated
+  # `attrsOf (submodule …)` options whose element modules are pure data.
+  #
+  # `fields.<name>` is an attrset with at least `type`, optionally
+  # `default`, `description`, `example`, `defaultText`, `internal`,
+  # `visible`.
+  #
+  # `finalise` (optional) is `{ name, self, fields }: { <fieldName> = <def>; … }`
+  # and supplies extra per-instance definitions (e.g. derived defaults that
+  # depend on the `attrsOf` key or on sibling fields). `self` is the final
+  # merged record (lazy fixpoint), `fields.<name>` is the per-field
+  # `mergeDefinitions` result (exposing `.isDefined` / `.highestPrio`).
+  record =
+    {
+      fields,
+      finalise ? null,
+      description ? "record",
+      # File(s) declaring this record, used for the manual's
+      # "declared by" links since there are no real `mkOption` calls.
+      declarations ? [ ],
+    }@args:
+    let
+      fieldNames = attrNames fields;
+    in
+    mkOptionType {
+      name = "record";
+      inherit description;
+      descriptionClass = "noun";
+      check = isAttrs;
+      merge =
+        loc: defs:
+        let
+          name = last loc;
+          # Push the definition's file down onto each field value so that
+          # per-field `mergeDefinitions` can attribute errors correctly.
+          pushed = map (
+            def:
+            mapAttrs (_: v: {
+              inherit (def) file;
+              value = v;
+            }) def.value
+          ) defs;
+          byField = zipAttrsWith (_: ds: ds) pushed;
+          unknown = builtins.removeAttrs byField fieldNames;
+
+          extra =
+            if finalise == null then
+              { }
+            else
+              finalise {
+                inherit name;
+                self = final;
+                fields = fieldMerges;
+              };
+
+          fieldDefs =
+            n: field:
+            (byField.${n} or [ ])
+            ++ lib.optional (extra ? ${n}) {
+              file = "finalise of record `${showOption loc}'";
+              value = extra.${n};
+            }
+            ++ lib.optional (field ? default) {
+              file = "default of record field `${showOption (loc ++ [ n ])}'";
+              value = lib.mkOptionDefault field.default;
+            };
+
+          fieldMerges = mapAttrs (
+            n: field: mergeDefinitions (loc ++ [ n ]) field.type (fieldDefs n field)
+          ) fields;
+
+          final = mapAttrs (_: m: m.mergedValue) fieldMerges;
+        in
+        if unknown != { } then
+          throw ''
+            A definition for option `${showOption loc}' has unknown field(s): ${concatStringsSep ", " (attrNames unknown)}
+            Known fields: ${concatStringsSep ", " fieldNames}
+            Definition values:${showDefs (concatLists (builtins.attrValues unknown))}''
+        else
+          final;
+      emptyValue = {
+        value = { };
+      };
+      # Produce option-like stubs so the docs generator (which uses
+      # `collect isOption`) keeps rendering sub-options as before.
+      getSubOptions =
+        prefix:
+        mapAttrs (
+          n: field:
+          {
+            _type = "option";
+            loc = prefix ++ [ n ];
+            isDefined = field ? default;
+            declarations = field.declarations or declarations;
+            declarationPositions = [ ];
+            definitions = [ ];
+            files = [ ];
+            options = [ ];
+            type = field.type;
+            description = field.description or null;
+            internal = field.internal or false;
+            visible = field.visible or true;
+            readOnly = false;
+          }
+          // optionalAttrs (field ? default) { inherit (field) default; }
+          // optionalAttrs (field ? defaultText) { inherit (field) defaultText; }
+          // optionalAttrs (field ? example) { inherit (field) example; }
+          // optionalAttrs (field ? default || field ? defaultText) {
+            value = field.default or (throw "no default");
+          }
+        ) fields;
+      nestedTypes = mapAttrs (_: f: f.type) fields;
+      functor = defaultFunctor "record" // {
+        type = lib.types.record;
+        payload = args;
+        binOp =
+          lhs: rhs:
+          if lhs.finalise or null != null && rhs.finalise or null != null then
+            null
+          else
+            {
+              fields = lhs.fields // rhs.fields;
+              declarations = (lhs.declarations or [ ]) ++ (rhs.declarations or [ ]);
+              finalise = if lhs.finalise or null != null then lhs.finalise or null else rhs.finalise or null;
+              description = lhs.description or rhs.description or "record";
+            };
+      };
+    };
+
   # A submodule (like typed attribute set). See NixOS manual.
   submodule =
     modules:
