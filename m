From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/30] lib/contracts: add `mkProviderType`
Date: Fri, 03 Apr 2026 16:53:52 +0000
Message-ID: <506343.patch.370cad7eef19@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/370cad7eef1902f20523dcc464175f81f12583c7
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the function `mkProviderType` to each contract type. It makes the
type of the option in which a provider gets its requests: a
`nestedAttrsOf` submodule that imports the interface.

- `overrides` adds attributes to the options of the interface, as in
  `mkContract`.
- `providerOptions` declares the options of `providerOptions`.
- `fulfill` makes the `response` from the `request`. `fulfill'` also
  gets the location `loc`, the last attribute name `name` and the
  configuration `instance` of the entry.

Each attribute of the response from `fulfill` has `mkDefault` priority,
thus a definition of a `response` option replaces it. The priority is
on each attribute and not on the full response, because the module
system ignores a `mkDefault` definition of a submodule if there is a
definition with a higher priority.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_016rruTfmDuCSj848uMGiiYW
---
 lib/contracts/definition-type.nix             | 118 +++++++++++++--
 lib/tests/modules.sh                          |  10 ++
 .../contracts-mkprovidertype-two-fulfill.nix  |  10 ++
 ...contracts-mkprovidertype-wrong-request.nix |   3 +
 .../modules/contracts-mkprovidertype.nix      | 142 ++++++++++++++++++
 lib/tests/modules/contracts-type-rename.nix   |  13 +-
 nixos/doc/manual/development/contracts.md     |  32 +++-
 nixos/modules/contracts/default.nix           |   2 +-
 8 files changed, 312 insertions(+), 18 deletions(-)
 create mode 100644 lib/tests/modules/contracts-mkprovidertype-two-fulfill.nix
 create mode 100644 lib/tests/modules/contracts-mkprovidertype-wrong-request.nix
 create mode 100644 lib/tests/modules/contracts-mkprovidertype.nix

diff --git a/lib/contracts/definition-type.nix b/lib/contracts/definition-type.nix
index 1359346be3ee..1d05e9b1c873 100644
--- a/lib/contracts/definition-type.nix
+++ b/lib/contracts/definition-type.nix
@@ -3,6 +3,19 @@
 let
   inherit (lib) mkOption types;
 
+  # Module that imports `interface`, and adds the attributes in `overrides` to its options.
+  # The empty definitions let the user omit an option of the interface,
+  # if each of its options has a default.
+  interfaceWith = interface: overrides: {
+    imports = [ interface ];
+    options = lib.mapAttrs (
+      _: options:
+      mkOption {
+        type = types.submodule { options = lib.mapAttrs (_: mkOption) options; };
+      }
+    ) overrides;
+    config = lib.mapAttrs (_: _: { }) overrides;
+  };
   # The options in `request` or `response` of `interface`.
   interfaceOptions = (lib.evalModules { modules = [ config.interface ]; }).options;
   subOptions = name: removeAttrs (interfaceOptions.${name}.type.getSubOptions [ ]) [ "_module" ];
@@ -107,19 +120,102 @@ in
       '';
       type = types.functionTo types.optionType;
       readOnly = true;
+      default = overrides: types.submodule (interfaceWith config.consumerInterface overrides);
+      defaultText = lib.literalMD "a function that makes a submodule type from `interface` and `overrides`";
+    };
+
+    mkProviderType = mkOption {
+      description = ''
+        Make the type of the option in which a provider gets its requests.
+        The type is `nestedAttrsOf` a submodule that imports `interface`.
+
+        `mkProviderType :: { overrides?, providerOptions?, fulfill?, fulfill'? } -> optionType`
+
+        **Inputs:**
+
+        `overrides`
+
+        : 1\. Attributes to add to the options of the interface, as in `mkContract`.
+
+        `providerOptions`
+
+        : 2\. Options of the provider that are not part of the contract type.
+          They are in the option `providerOptions` of each entry.
+
+        `fulfill`
+
+        : 3\. Function from the `request` of an entry to its `response`.
+          Each attribute of the result has `mkDefault` priority,
+          thus a definition of the same `response` option replaces it.
+
+        `fulfill'`
+
+        : 4\. Function from `{ request, name, loc, instance }` to the `response` of an entry.
+          `name` is the last attribute name of the entry,
+          `loc` is the location of the entry,
+          and `instance` is the configuration of the entry.
+          Set `fulfill` or `fulfill'`, not the two.
+
+        **Example:**
+
+        ```nix
+        { config, options, ... }:
+        {
+          options.services.increment.number = lib.mkOption {
+            type = config.contractTypes.number.mkProviderType {
+              fulfill = request: { value = request.value + 1; };
+            };
+          };
+          config = {
+            services.increment.number = config.contracts.number.providerRequests.increment;
+            contracts.number.providers.increment.module = options.services.increment;
+          };
+        }
+        ```
+      '';
+      type = types.functionTo types.optionType;
+      readOnly = true;
       default =
-        overrides:
-        types.submodule {
-          imports = [ config.consumerInterface ];
-          options = lib.mapAttrs (
-            _: options:
-            mkOption {
-              type = types.submodule { options = lib.mapAttrs (_: mkOption) options; };
+        {
+          overrides ? { },
+          providerOptions ? { },
+          fulfill ? null,
+          fulfill' ? null,
+        }:
+        assert lib.assertMsg (
+          fulfill == null || fulfill' == null
+        ) "mkProviderType: set `fulfill` or `fulfill'`, not the two.";
+        let
+          fulfill'' = if fulfill != null then { request, ... }: fulfill request else fulfill';
+          inherit (config) interface;
+        in
+        types.nestedAttrsOf (
+          types.submodule (
+            {
+              config,
+              options,
+              name,
+              ...
+            }:
+            {
+              imports = [ (interfaceWith interface overrides) ];
+              options.providerOptions = mkOption {
+                description = "Options of the provider that are not part of the contract type.";
+                default = { };
+                type = types.submodule { options = providerOptions; };
+              };
+              config.response = lib.mkIf (fulfill'' != null) (
+                lib.mapAttrs (_: lib.mkDefault) (fulfill'' {
+                  inherit (config) request;
+                  inherit name;
+                  loc = lib.init options.request.loc;
+                  instance = config;
+                })
+              );
             }
-          ) overrides;
-          config = lib.mapAttrs (_: _: { }) overrides;
-        };
-      defaultText = lib.literalMD "a function that makes a submodule type from `interface` and `overrides`";
+          )
+        );
+      defaultText = lib.literalMD "a function that makes a `nestedAttrsOf` type from `interface` and the inputs";
     };
   };
 }
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 8faa8da93543..2a05f79f7b48 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -481,6 +481,16 @@ checkConfigError 'The option .consumer.request.value. is read-only' config.consu
 checkConfigError 'is not of type .signed integer.' config.consumer.response.value ./contracts-mkcontract.nix ./contracts-mkcontract-wrong-type.nix
 checkConfigOutput '^"0400 me me /run/secret"$' config.secretSummary ./contracts-mkcontract.nix
 
+# contracts: `mkProviderType` makes the response of each entry with `fulfill` or `fulfill'`
+checkConfigOutput '^11$' config.contracts.number.results.app.x.value ./contracts-mkprovidertype.nix
+checkConfigOutput '^0$' config.contracts.number.results.app.db.primary.value ./contracts-mkprovidertype.nix
+checkConfigOutput '^6$' config.increment.direct.response.value ./contracts-mkprovidertype.nix
+checkConfigOutput '^21$' config.locate.a.b.response.value ./contracts-mkprovidertype.nix
+checkConfigOutput '^"b locate.a.b"$' config.locate.a.b.response.text ./contracts-mkprovidertype.nix
+checkConfigOutput '^"postgresql://db.example.com:5432"$' config.contracts.connection.results.app.db.url ./contracts-mkprovidertype.nix
+checkConfigError 'is not of type .signed integer.' config.contracts.number.results.app.x.value ./contracts-mkprovidertype.nix ./contracts-mkprovidertype-wrong-request.nix
+checkConfigError "set .fulfill. or .fulfill'., not the two" config.both.x.request.value ./contracts-mkprovidertype.nix ./contracts-mkprovidertype-two-fulfill.nix
+
 # contracts: rename a contract type, and send the requests of the old name to the provider of the new name
 checkConfigOutput '^6$' config.contracts.number.results.old.x.value ./contracts-type-rename.nix
 checkConfigOutput '^2$' config.contracts.count.results.new.x.value ./contracts-type-rename.nix
diff --git a/lib/tests/modules/contracts-mkprovidertype-two-fulfill.nix b/lib/tests/modules/contracts-mkprovidertype-two-fulfill.nix
new file mode 100644
index 000000000000..6837f9d3c3d7
--- /dev/null
+++ b/lib/tests/modules/contracts-mkprovidertype-two-fulfill.nix
@@ -0,0 +1,10 @@
+{ config, lib, ... }:
+{
+  options.both = lib.mkOption {
+    type = config.contractTypes.number.mkProviderType {
+      fulfill = _: { };
+      fulfill' = _: { };
+    };
+  };
+  config.both.x.request.value = 1;
+}
diff --git a/lib/tests/modules/contracts-mkprovidertype-wrong-request.nix b/lib/tests/modules/contracts-mkprovidertype-wrong-request.nix
new file mode 100644
index 000000000000..77ccfb6f0828
--- /dev/null
+++ b/lib/tests/modules/contracts-mkprovidertype-wrong-request.nix
@@ -0,0 +1,3 @@
+{
+  contracts.number.want.app.x.request.value = "abc";
+}
diff --git a/lib/tests/modules/contracts-mkprovidertype.nix b/lib/tests/modules/contracts-mkprovidertype.nix
new file mode 100644
index 000000000000..3de1e33200dc
--- /dev/null
+++ b/lib/tests/modules/contracts-mkprovidertype.nix
@@ -0,0 +1,142 @@
+# Providers that use `mkProviderType`.
+{
+  lib,
+  config,
+  options,
+  ...
+}:
+let
+  inherit (lib) mkOption types;
+  inherit (config.contractTypes) number connection;
+in
+{
+  imports = [ lib.contract.module ];
+
+  options = {
+    increment = mkOption {
+      type = number.mkProviderType {
+        overrides.request.value.default = 5;
+        fulfill = request: { value = request.value + 1; };
+      };
+    };
+
+    locate = mkOption {
+      type = number.mkProviderType {
+        providerOptions.factor = mkOption {
+          type = types.int;
+          default = 1;
+        };
+        fulfill' =
+          {
+            request,
+            name,
+            loc,
+            instance,
+          }:
+          {
+            value = request.value * instance.providerOptions.factor;
+            text = "${name} ${lib.concatStringsSep "." loc}";
+          };
+      };
+    };
+
+    urlbuilder = mkOption {
+      type = connection.mkProviderType {
+        fulfill =
+          { scheme, connection }:
+          {
+            url = "${scheme}://${connection.host}:${toString connection.port}";
+          };
+      };
+    };
+  };
+
+  config = lib.mkMerge [
+    {
+      contractTypes.number = {
+        meta = {
+          description = "A number, and a text about it.";
+          maintainers = [ lib.maintainers.kiara ];
+        };
+        interface = {
+          options.request = mkOption {
+            type = types.submodule {
+              options.value = mkOption { type = types.int; };
+            };
+          };
+          options.response = mkOption {
+            type = types.submodule {
+              options.value = mkOption { type = types.int; };
+              options.text = mkOption {
+                type = types.str;
+                default = "";
+              };
+            };
+          };
+        };
+      };
+
+      # A contract type with a request option of a submodule type.
+      contractTypes.connection = {
+        meta = {
+          description = "A URL from connection parameters.";
+          maintainers = [ lib.maintainers.kiara ];
+        };
+        interface = {
+          options.request = mkOption {
+            type = types.submodule {
+              options.scheme = mkOption { type = types.str; };
+              options.connection = mkOption {
+                type = types.submodule {
+                  options.host = mkOption { type = types.str; };
+                  options.port = mkOption { type = types.int; };
+                };
+              };
+            };
+          };
+          options.response = mkOption {
+            type = types.submodule {
+              options.url = mkOption { type = types.str; };
+            };
+          };
+        };
+      };
+
+      increment = config.contracts.number.providerRequests.increment;
+      locate = config.contracts.number.providerRequests.locate;
+      urlbuilder = config.contracts.connection.providerRequests.urlbuilder;
+      contracts.number.providers = lib.genAttrs [ "increment" "locate" ] (name: {
+        module = options.${name};
+        contract = [ ];
+      });
+      contracts.connection.providers.urlbuilder = {
+        module = options.urlbuilder;
+        contract = [ ];
+      };
+      contracts.number.defaultProvider = config.contracts.number.providers.increment;
+      contracts.connection.defaultProvider = config.contracts.connection.providers.urlbuilder;
+
+      contracts.number.want.app.x.request.value = 10;
+      contracts.number.want.app.db.primary.request.value = 20;
+    }
+    {
+      # A definition of a `response` option replaces the value from `fulfill`.
+      increment.app.db.primary.response.value = 0;
+
+      contracts.connection.want.app.db.request = {
+        scheme = "postgresql";
+        connection = {
+          host = "db.example.com";
+          port = 5432;
+        };
+      };
+
+      # Entries that do not come from `want`.
+      increment.direct = { };
+      locate.a.b = {
+        request.value = 3;
+        providerOptions.factor = 7;
+      };
+    }
+  ];
+}
diff --git a/lib/tests/modules/contracts-type-rename.nix b/lib/tests/modules/contracts-type-rename.nix
index a2a47ca7cc80..86767d761202 100644
--- a/lib/tests/modules/contracts-type-rename.nix
+++ b/lib/tests/modules/contracts-type-rename.nix
@@ -31,12 +31,15 @@ in
   ];
 
   options = {
-    # The provider: adds 1 to each request.
     services.increment = mkOption {
-      type = types.raw;
-      default = lib.mapAttrsRecursiveCond (v: !(v ? request)) (_: entry: {
-        response.value = entry.request.value + 1;
-      }) count.providerRequests.increment;
+      default = count.providerRequests.increment;
+      type = config.contractTypes.count.mkProviderType {
+        fulfill =
+          { value }:
+          {
+            value = value + 1;
+          };
+      };
     };
 
     wantedNames = mkOption {
diff --git a/nixos/doc/manual/development/contracts.md b/nixos/doc/manual/development/contracts.md
index c159e5961888..7fd829880c90 100644
--- a/nixos/doc/manual/development/contracts.md
+++ b/nixos/doc/manual/development/contracts.md
@@ -125,6 +125,36 @@ Use the path of an entry, and not only its name, to make a unique resource for e
 Two consumers can use the same option name.
 To apply a function to each entry, use `lib.concatMapNestedAttrs'` with the type of the option.
 
+The function `mkProviderType` of a contract type makes a type of the same shape.
+`overrides` adds attributes to the options of the interface, as in `mkContract`.
+`providerOptions` contains the options of `providerOptions`.
+`fulfill` is a function from the `request` of an entry to its `response`.
+Example, the provider option from the example before, with `mkProviderType`:
+
+```nix
+{ lib, ... }:
+{
+  options.testing.hardcoded-secret.fileSecrets = lib.mkOption {
+    type = lib.contracts.fileSecrets.mkProviderType {
+      overrides.request = {
+        owner.default = "root";
+        group.default = "root";
+      };
+      providerOptions.content = lib.mkOption { type = lib.types.str; };
+      fulfill' =
+        { loc, ... }:
+        {
+          path = "${cfg.directory}/${lib.concatStringsSep "/" (lib.drop (lib.length opt.fileSecrets.loc) loc)}";
+        };
+    };
+  };
+}
+```
+
+Use `fulfill'` if the response also needs the location `loc` of the entry, its last attribute name `name`, or its configuration `instance`.
+Each attribute of the response from `fulfill` or `fulfill'` has `mkDefault` priority.
+Thus a definition of a `response` option replaces it.
+
 ## Connect a consumer to a provider {#contracts-connect}
 
 The user connects each consumer option to a provider entry.
@@ -150,7 +180,7 @@ To use a different provider, change these two definitions.
 ## Contract types {#contracts-types}
 
 `lib.contracts` contains the contract types of nixpkgs.
-Each contract type has `meta.description`, `meta.maintainers`, an `interface` module and the function `mkContract`.
+Each contract type has `meta.description`, `meta.maintainers`, an `interface` module, and the functions `mkContract` and `mkProviderType`.
 
 The option [](#opt-contractTypes) contains the contract types that a configuration can use.
 In NixOS, it contains each contract type in `lib.contracts`.
diff --git a/nixos/modules/contracts/default.nix b/nixos/modules/contracts/default.nix
index 22b4997861b1..434c2028c002 100644
--- a/nixos/modules/contracts/default.nix
+++ b/nixos/modules/contracts/default.nix
@@ -4,7 +4,7 @@
 
   meta.doc = ./contracts.md;
 
-  # `mkContract` is read-only, so set only the options that a definition sets.
+  # `mkContract` and `mkProviderType` are read-only, so set only the options that a definition sets.
   contractTypes = lib.mapAttrs (_: contractType: {
     inherit (contractType) meta interface;
   }) lib.contracts;
