From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/30] nixos/contracts: allow nested `want` entries
Date: Fri, 03 Apr 2026 16:53:47 +0000
Message-ID: <506343.patch.2de16ab0e1bf@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/2de16ab0e1bfb8c12d0857b5d6680ada7862fc19
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this change, each name in `contracts.<type>.want` had to be unique for all consumers, for example `stash-passwordFile`.
Now `want` is a `nestedAttrsOf`. Each consumer puts its entries in an attribute set with its own name, for example `want.stash.passwordFile`, and can use more levels, for example `want.<consumer>.db.primary`.
`requests`, `instances`, `providerRequests` and `results` have the same paths as `want`.

An attribute set that contains only names of interface options, such as `request`, is an entry. Other attribute sets are namespaces.
Empty namespaces, for example from `mkIf false`, do not go to a provider, because a provider reads `{ }` as an entry.

`testing.hardcoded-secret` uses the path of each entry, and not only its name, for the path of the secret file. Thus, two consumers can use the same option name.

Flat names at depth 1 continue to work.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_016rruTfmDuCSj848uMGiiYW
---
 lib/contracts/module.nix                      |  82 ++++++++++----
 lib/tests/modules.sh                          |  24 +++--
 lib/tests/modules/contracts-nested-manual.nix |   4 +
 .../modules/contracts-nested-no-provider.nix  |   4 +
 lib/tests/modules/contracts-nested.nix        | 101 ++++++++++++++++++
 lib/tests/modules/contracts-provider-path.nix |   6 +-
 lib/tests/modules/contracts-type-rename.nix   |   6 +-
 nixos/doc/manual/development/contracts.md     |  40 +++++--
 nixos/modules/testing/hardcoded-secret.nix    |  72 +++++++------
 9 files changed, 260 insertions(+), 79 deletions(-)
 create mode 100644 lib/tests/modules/contracts-nested-manual.nix
 create mode 100644 lib/tests/modules/contracts-nested-no-provider.nix
 create mode 100644 lib/tests/modules/contracts-nested.nix

diff --git a/lib/contracts/module.nix b/lib/contracts/module.nix
index 33f82d2221e8..49adc4545ca2 100644
--- a/lib/contracts/module.nix
+++ b/lib/contracts/module.nix
@@ -117,13 +117,48 @@ in
             default = { };
             type = types.submodule (
               { config, ... }:
+              let
+                entryType = types.submodule { imports = [ contractType.interface ]; };
+                # An entry has only the keys of the interface, such as `request`.
+                # Other attribute sets are namespaces, for example `want.<consumer>`.
+                isEntry = v: v != { } && lib.isNestedAttrsLeaf lib.all entryType v;
+                # Apply `f path entry` to each entry in `want` for which `pred path` is true.
+                # Remove empty namespaces, for example from `mkIf false`,
+                # because a provider reads `{ }` as an entry.
+                filterMapEntries =
+                  pred: f:
+                  let
+                    go =
+                      path:
+                      lib.concatMapAttrs (
+                        name: v:
+                        let
+                          path' = path ++ [ name ];
+                          mapped = go path' v;
+                        in
+                        if isEntry v then
+                          lib.optionalAttrs (pred path') { ${name} = f path' v; }
+                        else
+                          lib.optionalAttrs (mapped != { }) { ${name} = mapped; }
+                      );
+                  in
+                  go [ ] config.want;
+                mapEntries = filterMapEntries (_: true);
+                # The provider in `instances` for the entry at `path`.
+                instanceOf = path: lib.getAttrFromPath path config.instances;
+              in
               {
                 options = {
                   want = mkOption {
                     description = ''
                       Requests from consumers.
-                      Each name must be unique for all consumers,
-                      for example `<consumer>-<option>`.
+                      Entries can be in nested attribute sets of any depth.
+                      Each consumer puts its entries in an attribute set with its own name,
+                      for example `want.<consumer>.<option>`.
+                      An attribute set that contains only names of interface options,
+                      such as `request`, is an entry and not a namespace.
+                      Thus a name in a namespace must not be the name of an interface option,
+                      such as `request` or `response`.
 
                       Each entry has the options `request` and `response` of the interface of `${contractName}`.
                       A consumer sets only the `request`.
@@ -132,20 +167,21 @@ in
                       **Example:**
 
                       ```nix
-                      contracts.${contractName}.want."<consumer>-<option>" = {
-                        inherit (config.services."<consumer>"."<option>") request;
+                      contracts.${contractName}.want."<consumer>" = {
+                        "<option>" = { inherit (config.services."<consumer>"."<option>") request; };
+                        "<group>"."<option>" = { inherit (config.services."<consumer>"."<group>"."<option>") request; };
                       };
                       ```
                     '';
                     default = { };
-                    type = types.attrsOf (types.submodule { imports = [ contractType.interface ]; });
+                    type = types.nestedAttrsOf entryType;
                   };
 
                   requests = mkOption {
-                    description = "The `request` of each entry in `want`.";
+                    description = "The `request` of each entry in `want`, at the same path.";
                     readOnly = true;
                     type = types.attrsOf types.raw;
-                    default = lib.mapAttrs (_: want: { inherit (want) request; }) config.want;
+                    default = mapEntries (_: want: { inherit (want) request; });
                     defaultText = lib.literalMD "the `request` of each entry in `want`";
                   };
 
@@ -155,7 +191,7 @@ in
                       Each provider has a *provider option*, in which the provider gets its requests
                       from `providerRequests.<provider>`.
                       The value of the provider option has an entry with a `response`
-                      for each request that the provider gets, with the same name.
+                      for each request that the provider gets, at the same path.
 
                       A provider module adds itself here with `module` and `contract`.
                       Thus the module takes `options` in its arguments:
@@ -224,7 +260,7 @@ in
 
                   instances = mkOption {
                     description = ''
-                      For each entry in `want`, with the same name,
+                      For each entry in `want`, at the same path,
                       the provider that has the instance of the entry, one of `providers`.
                       The default is `defaultProvider`.
                       To connect an entry to a provider manually, set it to `null`.
@@ -234,11 +270,11 @@ in
 
                       ```nix
                       contracts.${contractName}.defaultProvider = config.contracts.${contractName}.providers."<provider>";
-                      contracts.${contractName}.instances."<consumer>-<option>" =
+                      contracts.${contractName}.instances."<consumer>"."<option>" =
                         config.contracts.${contractName}.providers."<other-provider>";
                       ```
                     '';
-                    type = types.attrsOf (types.nullOr providerRefType);
+                    type = types.nestedAttrsOf (types.nullOr providerRefType);
                   };
 
                   providerRequests = mkOption {
@@ -260,40 +296,40 @@ in
                     type = types.attrsOf (types.attrsOf types.raw);
                     default = lib.mapAttrs (
                       _: provider:
-                      lib.filterAttrs (
-                        name: _: config.instances.${name} != null && config.instances.${name}.loc == provider.loc
-                      ) config.requests
+                      filterMapEntries (path: instanceOf path != null && (instanceOf path).loc == provider.loc) (
+                        _: want: { inherit (want) request; }
+                      )
                     ) config.providers;
                     defaultText = lib.literalMD "the entries of `requests` that `instances` sends to each provider";
                   };
 
                   results = mkOption {
                     description = ''
-                      The `response` from the provider in `instances` for each entry in `want`, with the same name.
+                      The `response` from the provider in `instances` for each entry in `want`, at the same path.
 
                       The user sets the `response` of a consumer option from this option:
 
                       ```nix
-                      services."<consumer>"."<option>".response = config.contracts.${contractName}.results."<consumer>-<option>";
+                      services."<consumer>"."<option>".response = config.contracts.${contractName}.results."<consumer>"."<option>";
                       ```
                     '';
                     readOnly = true;
                     # Lazy, so that an entry without a provider does not make the other entries fail.
                     type = types.lazyAttrsOf types.raw;
-                    default = lib.mapAttrs (
-                      name: _:
-                      if config.instances.${name} == null then
-                        throw "contracts.${contractName}.want.${name}: no provider. Set `contracts.${contractName}.defaultProvider` or `contracts.${contractName}.instances.${name}`."
+                    default = mapEntries (
+                      path: _:
+                      if instanceOf path == null then
+                        throw "contracts.${contractName}.want.${lib.showAttrPath path}: no provider. Set `contracts.${contractName}.defaultProvider` or `contracts.${contractName}.instances.${lib.showAttrPath path}`."
                       else
-                        config.instances.${name}.value.${name}.response
-                    ) config.want;
+                        (lib.getAttrFromPath path (instanceOf path).value).response
+                    );
                     defaultText = lib.literalMD "the `response` from the provider in `instances` for each entry in `want`";
                   };
                 };
 
                 # A default for each entry, and not for the option,
                 # so that a definition of one entry does not remove the defaults of the other entries.
-                config.instances = lib.mapAttrs (_: _: lib.mkOptionDefault config.defaultProvider) config.want;
+                config.instances = mapEntries (_: _: lib.mkOptionDefault config.defaultProvider);
               }
             );
           }
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index df8fc350f222..b37256499f19 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -452,20 +452,30 @@ checkConfigError 'A definition for option .* is not of type .*' config.value.b.f
 checkConfigError 'expected an attribute set with keys from \[request, result\]' config.value.consumer ./declare-nested-attrs-misshapen.nix
 
 # contracts: find the provider option from `module` and `contract`
-checkConfigOutput '^11$' config.contracts.number.results.a.value ./contracts-provider-path.nix
-checkConfigOutput '^12$' config.contracts.number.results.b.value ./contracts-provider-path.nix
-checkConfigOutput '^13$' config.contracts.number.results.c.value ./contracts-provider-path.nix
-checkConfigOutput '^14$' config.contracts.number.results.d.value ./contracts-provider-path.nix
+checkConfigOutput '^11$' config.contracts.number.results.consumer.a.value ./contracts-provider-path.nix
+checkConfigOutput '^12$' config.contracts.number.results.consumer.b.value ./contracts-provider-path.nix
+checkConfigOutput '^13$' config.contracts.number.results.consumer.c.value ./contracts-provider-path.nix
+checkConfigOutput '^14$' config.contracts.number.results.consumer.d.value ./contracts-provider-path.nix
 STRICT_EVAL=1 checkConfigOutput '^\["services","two","numbers"\]$' config.contracts.number.providers.two.loc ./contracts-provider-path.nix
 STRICT_EVAL=1 checkConfigOutput '^\["services","four","number"\]$' config.contracts.number.providers.four.loc ./contracts-provider-path.nix
 checkConfigError 'a provider `module` must be an option' config.contracts.number.providers.wrong.loc ./contracts-provider-path.nix ./contracts-provider-path-wrong.nix
 
+# contracts: route nested `want` entries to a provider and back
+checkConfigOutput '^112$' config.contracts.sum.results.c1.x.value ./contracts-nested.nix
+checkConfigOutput '^3$' config.contracts.sum.results.c2.x.value ./contracts-nested.nix
+checkConfigOutput '^6$' config.contracts.sum.results.c3.db.primary.value ./contracts-nested.nix
+checkConfigOutput '^"c1:x,c2:x,c3:db"$' config.wantedEntries ./contracts-nested.nix
+checkConfigError 'contracts.sum.want.c3.db.primary: no provider' config.contracts.sum.results.c3.db.primary.value ./contracts-nested.nix ./contracts-nested-no-provider.nix
+checkConfigOutput '^"c1:x,c2:x"$' config.wantedEntries ./contracts-nested.nix ./contracts-nested-manual.nix
+checkConfigOutput '^112$' config.contracts.sum.results.c1.x.value ./contracts-nested.nix ./contracts-nested-manual.nix
+checkConfigError 'contracts.sum.want.c3.db.primary: no provider. Set .* or `contracts.sum.instances.c3.db.primary`' config.contracts.sum.results.c3.db.primary.value ./contracts-nested.nix ./contracts-nested-manual.nix
+
 # contracts: rename a contract type, and send the requests of the old name to the provider of the new name
-checkConfigOutput '^6$' config.contracts.number.results.old.value ./contracts-type-rename.nix
-checkConfigOutput '^2$' config.contracts.count.results.new.value ./contracts-type-rename.nix
+checkConfigOutput '^6$' config.contracts.number.results.old.x.value ./contracts-type-rename.nix
+checkConfigOutput '^2$' config.contracts.count.results.new.x.value ./contracts-type-rename.nix
 checkConfigOutput '^"new,old"$' config.wantedNames ./contracts-type-rename.nix
 STRICT_EVAL=1 checkConfigOutput '^\["The option .number. defined in [^"]*contracts-type-rename.nix. has been renamed to .count.\."\]$' config.contracts.warnings ./contracts-type-rename.nix
-checkConfigError 'contracts.count.want.old: no provider' config.contracts.number.results.old.value ./contracts-type-rename.nix ./contracts-type-rename-no-provider.nix
+checkConfigError 'contracts.count.want.old.x: no provider' config.contracts.number.results.old.x.value ./contracts-type-rename.nix ./contracts-type-rename-no-provider.nix
 # contracts: a contract type cannot have the name `warnings`
 checkConfigError 'The option .contracts.warnings. in .* is already declared in' config.contracts.warnings ./contracts-type-name-warnings.nix
 
diff --git a/lib/tests/modules/contracts-nested-manual.nix b/lib/tests/modules/contracts-nested-manual.nix
new file mode 100644
index 000000000000..3183b668fc8b
--- /dev/null
+++ b/lib/tests/modules/contracts-nested-manual.nix
@@ -0,0 +1,4 @@
+# Connect one nested entry manually: no provider gets its request.
+{
+  contracts.sum.instances.c3.db.primary = null;
+}
diff --git a/lib/tests/modules/contracts-nested-no-provider.nix b/lib/tests/modules/contracts-nested-no-provider.nix
new file mode 100644
index 000000000000..a1b2e95759fd
--- /dev/null
+++ b/lib/tests/modules/contracts-nested-no-provider.nix
@@ -0,0 +1,4 @@
+{ lib, ... }:
+{
+  contracts.sum.defaultProvider = lib.mkForce null;
+}
diff --git a/lib/tests/modules/contracts-nested.nix b/lib/tests/modules/contracts-nested.nix
new file mode 100644
index 000000000000..94de4299b6cb
--- /dev/null
+++ b/lib/tests/modules/contracts-nested.nix
@@ -0,0 +1,101 @@
+# Routing of nested `want` entries from consumers to a provider.
+{
+  lib,
+  config,
+  options,
+  ...
+}:
+let
+  inherit (lib) mkOption types;
+  top = config;
+in
+{
+  imports = [ lib.contract.module ];
+
+  options.provider = mkOption {
+    type = types.nestedAttrsOf (
+      types.submodule (
+        { config, ... }:
+        {
+          imports = [ top.contractTypes.sum.interface ];
+          options.response = mkOption {
+            default = { };
+            type = types.submodule {
+              options.value = mkOption {
+                default = config.request.a + config.request.b + config.providerOptions.extra;
+              };
+            };
+          };
+          options.providerOptions = mkOption {
+            default = { };
+            type = types.submodule {
+              options.extra = mkOption {
+                type = types.int;
+                default = 0;
+              };
+            };
+          };
+        }
+      )
+    );
+  };
+
+  options.wantedEntries = mkOption {
+    type = types.str;
+    default = lib.concatStringsSep "," (
+      lib.mapAttrsToList (
+        consumer: entries: "${consumer}:${lib.concatStringsSep "+" (lib.attrNames entries)}"
+      ) config.contracts.sum.providerRequests.provider
+    );
+  };
+
+  config = lib.mkMerge [
+    {
+      contractTypes.sum = {
+        meta = {
+          description = "Sum of two numbers.";
+          maintainers = [ lib.maintainers.kiara ];
+        };
+        interface = {
+          options.request = mkOption {
+            default = { };
+            type = types.submodule {
+              options.a = mkOption {
+                type = types.int;
+                default = 1;
+              };
+              options.b = mkOption {
+                type = types.int;
+                default = 2;
+              };
+            };
+          };
+          options.response = mkOption {
+            type = types.submodule {
+              options.value = mkOption { type = types.int; };
+            };
+          };
+        };
+      };
+
+      provider = config.contracts.sum.providerRequests.provider;
+      contracts.sum.providers.provider = {
+        module = options.provider;
+        contract = [ ];
+      };
+      contracts.sum.defaultProvider = config.contracts.sum.providers.provider;
+
+      # Two consumers with an entry of the same name.
+      contracts.sum.want.c1.x.request.a = 10;
+      contracts.sum.want.c2.x = { };
+      # An entry at depth 3.
+      contracts.sum.want.c3.db.primary.request.b = 5;
+      # An entry that is not sent.
+      contracts.sum.want.c4 = lib.mkIf false { x = { }; };
+    }
+    {
+      # A provider option on an entry must not remove the request from the consumer.
+      provider.c1.x.providerOptions.extra = 100;
+    }
+  ];
+}
diff --git a/lib/tests/modules/contracts-provider-path.nix b/lib/tests/modules/contracts-provider-path.nix
index ac2771fd47a1..cb31d5e7d304 100644
--- a/lib/tests/modules/contracts-provider-path.nix
+++ b/lib/tests/modules/contracts-provider-path.nix
@@ -17,7 +17,7 @@ let
   # The responses of the provider `name`.
   respond =
     name: n:
-    lib.mapAttrs (_: entry: {
+    lib.mapAttrsRecursiveCond (v: !(v ? request)) (_: entry: {
       response.value = entry.request.value + n;
     }) number.providerRequests.${name};
   providerOption =
@@ -57,7 +57,7 @@ in
     };
 
     contracts.number = {
-      want = lib.genAttrs [ "a" "b" "c" "d" ] (_: {
+      want.consumer = lib.genAttrs [ "a" "b" "c" "d" ] (_: {
         request.value = 10;
       });
       providers = {
@@ -72,7 +72,7 @@ in
         };
         four.module = options.services.four;
       };
-      instances = {
+      instances.consumer = {
         a = config.contracts.number.providers.one;
         b = config.contracts.number.providers.two;
         c = config.contracts.number.providers.three;
diff --git a/lib/tests/modules/contracts-type-rename.nix b/lib/tests/modules/contracts-type-rename.nix
index d02be220f314..a2a47ca7cc80 100644
--- a/lib/tests/modules/contracts-type-rename.nix
+++ b/lib/tests/modules/contracts-type-rename.nix
@@ -34,7 +34,7 @@ in
     # The provider: adds 1 to each request.
     services.increment = mkOption {
       type = types.raw;
-      default = lib.mapAttrs (_: entry: {
+      default = lib.mapAttrsRecursiveCond (v: !(v ? request)) (_: entry: {
         response.value = entry.request.value + 1;
       }) count.providerRequests.increment;
     };
@@ -58,8 +58,8 @@ in
     };
 
     # A consumer of the old name, and a consumer of the new name.
-    contracts.number.want.old.request.value = 5;
-    contracts.count.want.new.request.value = 1;
+    contracts.number.want.old.x.request.value = 5;
+    contracts.count.want.new.x.request.value = 1;
 
     contracts.count.providers.increment = {
       module = options.services.increment;
diff --git a/nixos/doc/manual/development/contracts.md b/nixos/doc/manual/development/contracts.md
index 59a9e34be4de..3b237d4045e8 100644
--- a/nixos/doc/manual/development/contracts.md
+++ b/nixos/doc/manual/development/contracts.md
@@ -64,17 +64,27 @@ In `providerOptions`, an option of the provider cannot conflict with an option o
 Example, a simplified version of the provider option `testing.hardcoded-secret.fileSecrets`:
 
 ```nix
+{ lib, options, ... }:
+let
+  opt = options.testing.hardcoded-secret;
+in
 {
   options.testing.hardcoded-secret.fileSecrets = lib.mkOption {
-    type = lib.types.attrsOf (
+    type = lib.types.nestedAttrsOf (
       lib.types.submodule (
-        { name, ... }:
+        { options, ... }:
+        let
+          # Path of this entry in `fileSecrets`, for example `[ "stash" "passwordFile" ]`.
+          entryPath = lib.drop (lib.length opt.fileSecrets.loc) (lib.init options.response.loc);
+        in
         {
           imports = [ lib.contracts.fileSecrets.interface ];
           options.response = lib.mkOption {
             default = { };
             type = lib.types.submodule {
-              options.path = lib.mkOption { default = "${cfg.directory}/${name}"; };
+              options.path = lib.mkOption {
+                default = "${cfg.directory}/${lib.concatStringsSep "/" entryPath}";
+              };
             };
           };
           options.providerOptions = lib.mkOption {
@@ -90,6 +100,11 @@ Example, a simplified version of the provider option `testing.hardcoded-secret.f
 }
 ```
 
+The entries can be in nested attribute sets, as in [`want`](#contracts-routing).
+Use the path of an entry, and not only its name, to make a unique resource for each entry.
+Two consumers can use the same option name.
+To apply a function to each entry, use `lib.concatMapNestedAttrs'` with the type of the option.
+
 ## Connect a consumer to a provider {#contracts-connect}
 
 The user connects each consumer option to a provider entry.
@@ -129,16 +144,19 @@ It does not depend on NixOS, so other module systems can also import it.
 
 For each contract type, [](#opt-contracts) sends the requests of consumers to a provider, and sends the responses back:
 
-- `contracts.<type>.want.<name>`: an entry with a `request` from a consumer.
-  Each name must be unique for all consumers, for example `<consumer>-<option>`.
-- `contracts.<type>.providers.<provider>`: where to find the *provider option*, the option of the provider that has an entry for each request that the provider fulfills.
+- `contracts.<type>.want.<consumer>.<option>`: an entry with a `request` from a consumer.
+  Each consumer puts its entries in an attribute set with its own name.
+  Entries can be in nested attribute sets of any depth, for example `want.<consumer>.db.primary`.
+  An attribute set that contains only names of interface options, such as `request`, is an entry and not a namespace.
+  Empty attribute sets, for example from `mkIf false`, do not go to a provider.
+- `contracts.<type>.providers.<provider>`: where to find the *provider option*, the option of the provider that has an entry for each request that the provider fulfills, at the same path as in `want`.
   `module` is the options of the provider, and `contract` is the path of the provider option in `module`.
 - `contracts.<type>.defaultProvider`: the provider that gets the requests, one of `providers`.
-- `contracts.<type>.instances.<name>`: the provider that gets the entry `<name>` of `want`.
+- `contracts.<type>.instances.<consumer>.<option>`: the provider that gets the entry at the same path in `want`.
   The default is `defaultProvider`.
 - `contracts.<type>.providerRequests.<provider>`: the requests that a provider must fulfill.
   These are the entries of `want` that `instances` sends to the provider, and `{ }` for providers not routed to fulfill requests.
-- `contracts.<type>.results.<name>`: the `response` from the provider in `instances` for each entry in `want`.
+- `contracts.<type>.results.<consumer>.<option>`: the `response` from the provider in `instances` for each entry in `want`, at the same path.
 
 A provider reads `providerRequests.<provider>` into its provider option, and sets `providers.<provider>.module` to its options.
 `providers.<provider>.contract` is the path of the provider option in `module`:
@@ -216,7 +234,7 @@ Example, with the consumer from the example before and the provider `testing.har
 
 To use a different provider, change `defaultProvider`, and set the options of that provider.
 
-To send one entry to a different provider, set `instances.<name>` to that provider:
+To send one entry to a different provider, set `instances` at the path of the entry to that provider:
 
 ```nix
 { config, ... }:
@@ -226,8 +244,8 @@ To send one entry to a different provider, set `instances.<name>` to that provid
 }
 ```
 
-To connect one entry manually, as in [](#contracts-connect), set `instances.<name>` to `null`.
-Then no provider gets the request of that entry from `providerRequests`, and `results.<name>` is not available.
+To connect one entry manually, as in [](#contracts-connect), set `instances` at the path of the entry to `null`.
+Then no provider gets the request of that entry from `providerRequests`, and `results` at that path is not available.
 
 ## Rename a contract type {#contracts-rename-type}
 
diff --git a/nixos/modules/testing/hardcoded-secret.nix b/nixos/modules/testing/hardcoded-secret.nix
index 1d2a0e0dfbaf..9f5362a55a02 100644
--- a/nixos/modules/testing/hardcoded-secret.nix
+++ b/nixos/modules/testing/hardcoded-secret.nix
@@ -7,10 +7,11 @@
 }:
 let
   cfg = config.testing.hardcoded-secret;
+  opt = options.testing.hardcoded-secret;
 
-  inherit (lib) mapAttrs' mkOption nameValuePair;
+  inherit (lib) mkOption;
   inherit (lib.types)
-    attrsOf
+    nestedAttrsOf
     str
     submodule
     ;
@@ -23,8 +24,8 @@ in
       default = "/run/hardcodedsecrets";
       description = ''
         Directory in which the provider writes the secret files.
-        Each secret file has the name of its entry in
-        [](#opt-testing.hardcoded-secret.fileSecrets).
+        The path of each secret file in this directory is the path of its entry in
+        [](#opt-testing.hardcoded-secret.fileSecrets), for example `stash/passwordFile`.
       '';
     };
 
@@ -47,7 +48,7 @@ in
       '';
       example = lib.literalExpression ''
         {
-          mySecret = {
+          myService.mySecret = {
             request = {
               owner = "me";
               group = "me";
@@ -57,9 +58,13 @@ in
           };
         }
       '';
-      type = attrsOf (
+      type = nestedAttrsOf (
         submodule (
-          { name, ... }:
+          { options, ... }:
+          let
+            # Path of this entry in `fileSecrets`, for example `[ "stash" "passwordFile" ]`.
+            entryPath = lib.drop (lib.length opt.fileSecrets.loc) (lib.init options.response.loc);
+          in
           {
             imports = [ lib.contracts.fileSecrets.interface ];
 
@@ -77,8 +82,8 @@ in
                 default = { };
                 type = submodule {
                   options.path = mkOption {
-                    default = "${cfg.directory}/${name}";
-                    defaultText = lib.literalExpression ''"''${config.testing.hardcoded-secret.directory}/<name>"'';
+                    default = "${cfg.directory}/${lib.concatStringsSep "/" entryPath}";
+                    defaultText = lib.literalExpression ''"''${config.testing.hardcoded-secret.directory}/<path>"'';
                   };
                 };
               };
@@ -116,35 +121,38 @@ in
     # and `systemd-sysusers` and `userborn` create users after activation.
     # The services run before `sysinit.target`, thus before all services
     # that have default dependencies, such as the consumers of the secrets.
-    systemd.services = mapAttrs' (
-      n: cfg':
+    systemd.services = lib.concatMapNestedAttrs' opt.fileSecrets.type (
+      path: cfg':
       let
+        n = lib.concatStringsSep "_" path;
         source = writeText "hardcodedsecret_${n}_content" cfg'.providerOptions.content;
 
         inherit (cfg') request response;
       in
-      nameValuePair "hardcodedsecret_${n}" {
-        description = "Hardcoded secret ${n}";
-        wantedBy = [ "sysinit.target" ];
-        after = [
-          "local-fs.target"
-          "systemd-sysusers.service"
-          "userborn.service"
-        ];
-        before = [
-          "sysinit.target"
-          "shutdown.target"
-        ];
-        conflicts = [ "shutdown.target" ];
-        unitConfig.DefaultDependencies = false;
-        serviceConfig = {
-          Type = "oneshot";
-          RemainAfterExit = true;
+      {
+        "hardcodedsecret_${n}" = {
+          description = "Hardcoded secret ${lib.showAttrPath path}";
+          wantedBy = [ "sysinit.target" ];
+          after = [
+            "local-fs.target"
+            "systemd-sysusers.service"
+            "userborn.service"
+          ];
+          before = [
+            "sysinit.target"
+            "shutdown.target"
+          ];
+          conflicts = [ "shutdown.target" ];
+          unitConfig.DefaultDependencies = false;
+          serviceConfig = {
+            Type = "oneshot";
+            RemainAfterExit = true;
+          };
+          script = ''
+            install -D -m ${request.mode} -o ${request.owner} -g ${request.group} \
+              ${source} "${response.path}"
+          '';
         };
-        script = ''
-          install -D -m ${request.mode} -o ${request.owner} -g ${request.group} \
-            ${source} "${response.path}"
-        '';
       }
     ) cfg.fileSecrets;
   };
