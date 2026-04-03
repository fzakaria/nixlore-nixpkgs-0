From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/30] lib/contracts: add request option aliases
Date: Fri, 03 Apr 2026 16:53:54 +0000
Message-ID: <506343.patch.6f482d7b6b8b@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/6f482d7b6b8b825a307a3b072edab0fc3c74707b
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A contract type can now rename an option of `request`.
The new option `requestAliases` contains modules that add aliases to `request`, for example `lib.mkRenamedOptionModule [ "oldValue" ] [ "value" ]`.
The internal option `consumerInterface` now also has these aliases in `request`. `mkContract` and the entries in `want` use it, thus consumers can set an alias.

The `request` submodule of `consumerInterface` has an internal option `warnings`, thus `lib.mkRenamedOptionModule` can add its warning there.
The new read-only option `contracts.<type>.warnings` collects these warnings from the entries in `want`.
`contracts.warnings` also contains them, thus in NixOS they go to `warnings`.

The value of `request` keeps only the `request` options of `interface` and `warnings`.
Thus a consumer can forward its `request` to `want`, and the aliases do not apply a second time.
`requests`, `providerRequests` and `results` also remove `warnings`, thus providers get only the `request` options of `interface`, and the `request` in `results` does not have the aliases.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_016rruTfmDuCSj848uMGiiYW
---
 lib/contracts/definition-type.nix             | 42 +++++++++-
 lib/contracts/module.nix                      | 59 ++++++++++---
 lib/tests/modules.sh                          | 11 +++
 lib/tests/modules/contracts-request-alias.nix | 82 +++++++++++++++++++
 nixos/doc/manual/development/contracts.md     | 20 +++++
 nixos/doc/manual/redirects.json               |  3 +
 nixos/modules/contracts/default.nix           |  4 +-
 7 files changed, 205 insertions(+), 16 deletions(-)
 create mode 100644 lib/tests/modules/contracts-request-alias.nix

diff --git a/lib/contracts/definition-type.nix b/lib/contracts/definition-type.nix
index 1d05e9b1c873..f8fea8f45fe7 100644
--- a/lib/contracts/definition-type.nix
+++ b/lib/contracts/definition-type.nix
@@ -43,9 +43,36 @@ in
       type = types.deferredModule;
     };
 
+    requestAliases = mkOption {
+      description = ''
+        Modules that add aliases to the options of `request`,
+        for example `lib.mkRenamedOptionModule [ "oldName" ] [ "newName" ]`.
+        Consumers can set an alias.
+        Providers do not get the aliases:
+        the `request` of a consumer, and the `request` in `contracts.<type>.results`,
+        have only the `request` options of `interface`.
+        The warnings of the aliases go to `contracts.<type>.warnings`.
+        See [](#contracts-rename-request) for an example.
+      '';
+      type = types.listOf types.deferredModule;
+      default = [ ];
+    };
+
+    requestOptionNames = mkOption {
+      description = "Names of the `request` options of `interface`, without the aliases.";
+      type = types.listOf types.str;
+      internal = true;
+      readOnly = true;
+      default = lib.attrNames (subOptions "request");
+      defaultText = lib.literalMD "the names of the `request` options of `interface`";
+    };
+
     consumerInterface = mkOption {
       description = ''
         The `interface` as a consumer sees it.
+        A consumer can also set the options of `requestAliases` in `request`.
+        The value of `request` has only the `request` options of `interface` and `warnings`.
+        Thus a consumer can forward its `request` to `want`, and the aliases do not apply two times.
         `response` also has the options of `request`, as in `contracts.<type>.results`.
         A `response` option takes precedence over a `request` option with the same name.
         These options do not have the `default` and `apply` of the `request` options,
@@ -57,6 +84,19 @@ in
       readOnly = true;
       default = {
         imports = [ config.interface ];
+        options.request = mkOption {
+          type = types.submodule {
+            imports = config.requestAliases;
+            # `lib.mkRenamedOptionModule` adds its warning to this option.
+            options.warnings = mkOption {
+              description = "Warnings from the aliases in `requestAliases`.";
+              type = types.listOf types.str;
+              default = [ ];
+              internal = true;
+            };
+          };
+          apply = lib.getAttrs (config.requestOptionNames ++ [ "warnings" ]);
+        };
         options.response = mkOption {
           type = types.submodule {
             options = lib.mapAttrs (
@@ -69,7 +109,7 @@ in
           };
         };
       };
-      defaultText = lib.literalMD "`interface`, with the `request` options also in `response`";
+      defaultText = lib.literalMD "`interface`, with `requestAliases` and `warnings` in `request`, and the `request` options also in `response`";
     };
 
     mkContract = mkOption {
diff --git a/lib/contracts/module.nix b/lib/contracts/module.nix
index 8e5137facde3..7e74937cafb0 100644
--- a/lib/contracts/module.nix
+++ b/lib/contracts/module.nix
@@ -30,18 +30,24 @@ let
     else
       resolveProvider module.${lib.head path} (lib.tail path);
 
+  inherit (config) contractTypes;
+
   # The option `contracts.warnings`.
   # Thus a contract type cannot have the name `warnings`.
-  warningsModule = {
-    options.warnings = mkOption {
-      description = ''
-        Warnings from the aliases in `contracts`, for example from `lib.mkRenamedOptionModule`.
-        In NixOS, these warnings go to the option `warnings`.
-      '';
-      type = types.listOf types.str;
-      default = [ ];
+  warningsModule =
+    { config, ... }:
+    {
+      options.warnings = mkOption {
+        description = ''
+          Warnings from the aliases in `contracts`, for example from `lib.mkRenamedOptionModule`,
+          and the warnings of each contract type.
+          In NixOS, these warnings go to the option `warnings`.
+        '';
+        type = types.listOf types.str;
+        default = [ ];
+      };
+      config.warnings = lib.concatMap (name: config.${name}.warnings) (lib.attrNames contractTypes);
     };
-  };
 in
 {
   options = {
@@ -98,6 +104,8 @@ in
               { config, ... }:
               let
                 entryType = types.submodule { imports = [ contractType.consumerInterface ]; };
+                # The `request` of an entry, without `warnings`.
+                request = want: lib.getAttrs contractType.requestOptionNames want.request;
                 # An entry has only the keys of the interface, such as `request`.
                 # Other attribute sets are namespaces, for example `want.<consumer>`.
                 isEntry = v: v != { } && lib.isNestedAttrsLeaf lib.all entryType v;
@@ -157,10 +165,13 @@ in
                   };
 
                   requests = mkOption {
-                    description = "The `request` of each entry in `want`, at the same path.";
+                    description = ''
+                      The `request` of each entry in `want`, at the same path.
+                      It has only the `request` options of the interface.
+                    '';
                     readOnly = true;
                     type = types.attrsOf types.raw;
-                    default = mapEntries (_: want: { inherit (want) request; });
+                    default = mapEntries (_: want: { request = request want; });
                     defaultText = lib.literalMD "the `request` of each entry in `want`";
                   };
 
@@ -276,17 +287,39 @@ in
                     default = lib.mapAttrs (
                       _: provider:
                       filterMapEntries (path: instanceOf path != null && (instanceOf path).loc == provider.loc) (
-                        _: want: { inherit (want) request; }
+                        _: want: { request = request want; }
                       )
                     ) config.providers;
                     defaultText = lib.literalMD "the entries of `requests` that `instances` sends to each provider";
                   };
 
+                  warnings = mkOption {
+                    description = ''
+                      Warnings from the aliases in `requestAliases`,
+                      for each entry in `want` that sets an alias.
+                      In NixOS, these warnings go to the option `warnings`.
+                    '';
+                    readOnly = true;
+                    type = types.listOf types.str;
+                    default = lib.concatLists (
+                      lib.collect lib.isList (
+                        mapEntries (
+                          path: want:
+                          map (
+                            warning: "contracts.${contractName}.want.${lib.showAttrPath path}.request: ${warning}"
+                          ) want.request.warnings
+                        )
+                      )
+                    );
+                    defaultText = lib.literalMD "the warnings of the `request` of each entry in `want`";
+                  };
+
                   results = mkOption {
                     description = ''
                       For each entry in `want`, at the same path,
                       the `request` of the entry and the `response` from the provider in `instances` in one attribute set.
                       Thus a consumer reads a request value from the same place as the response.
+                      The `request` does not have the aliases from `requestAliases`.
                       A `response` attribute takes precedence over a `request` attribute with the same name.
 
                       The user sets the `response` of a consumer option from this option:
@@ -303,7 +336,7 @@ in
                       if instanceOf path == null then
                         throw "contracts.${contractName}.want.${lib.showAttrPath path}: no provider. Set `contracts.${contractName}.defaultProvider` or `contracts.${contractName}.instances.${lib.showAttrPath path}`."
                       else
-                        want.request // (lib.getAttrFromPath path (instanceOf path).value).response
+                        request want // (lib.getAttrFromPath path (instanceOf path).value).response
                     );
                     defaultText = lib.literalMD "the `request` of each entry in `want`, with the `response` from the provider in `instances`";
                   };
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 2a05f79f7b48..e257b5a865b0 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -491,6 +491,17 @@ checkConfigOutput '^"postgresql://db.example.com:5432"$' config.contracts.connec
 checkConfigError 'is not of type .signed integer.' config.contracts.number.results.app.x.value ./contracts-mkprovidertype.nix ./contracts-mkprovidertype-wrong-request.nix
 checkConfigError "set .fulfill. or .fulfill'., not the two" config.both.x.request.value ./contracts-mkprovidertype.nix ./contracts-mkprovidertype-two-fulfill.nix
 
+# contracts: a consumer can set an alias from `requestAliases`, and the provider does not get the alias
+checkConfigOutput '^6$' config.contracts.number.results.app.x.value ./contracts-request-alias.nix
+checkConfigOutput '^7$' config.consumer.request.value ./contracts-request-alias.nix
+checkConfigOutput '^"value"$' config.providerRequestNames ./contracts-request-alias.nix
+checkConfigOutput '^"value"$' config.resultNames ./contracts-request-alias.nix
+# contracts: the warnings of the aliases, for each entry that sets an alias
+STRICT_EVAL=1 checkConfigOutput '^\["contracts.number.want.app.x.request: The option .oldValue. defined in [^"]*contracts-request-alias.nix. has been renamed to .value..","contracts.number.want.forward.old.request: The option .oldValue. defined in [^"]*contracts-request-alias.nix. has been renamed to .value.."\]$' config.contracts.number.warnings ./contracts-request-alias.nix
+# contracts: a consumer forwards its `request` to `want`, and the aliases do not apply two times
+checkConfigOutput '^8$' config.contracts.number.results.forward.old.value ./contracts-request-alias.nix
+checkConfigOutput '^4$' config.contracts.number.results.forward.new.value ./contracts-request-alias.nix
+
 # contracts: rename a contract type, and send the requests of the old name to the provider of the new name
 checkConfigOutput '^6$' config.contracts.number.results.old.x.value ./contracts-type-rename.nix
 checkConfigOutput '^2$' config.contracts.count.results.new.x.value ./contracts-type-rename.nix
diff --git a/lib/tests/modules/contracts-request-alias.nix b/lib/tests/modules/contracts-request-alias.nix
new file mode 100644
index 000000000000..3ca9956b1799
--- /dev/null
+++ b/lib/tests/modules/contracts-request-alias.nix
@@ -0,0 +1,82 @@
+# A consumer sets a renamed `request` option by its old name.
+# The provider gets only the new name.
+{
+  lib,
+  config,
+  options,
+  ...
+}:
+let
+  inherit (lib) mkOption types;
+  inherit (config.contracts) number;
+  intOption = mkOption {
+    type = types.submodule {
+      options.value = mkOption { type = types.int; };
+    };
+  };
+in
+{
+  imports = [ lib.contract.module ];
+
+  options = {
+    # Sets the old name.
+    consumer = mkOption {
+      default = {
+        request.oldValue = 7;
+      };
+      type = config.contractTypes.number.mkContract { };
+    };
+
+    # Sets only the new name.
+    newConsumer = mkOption {
+      default = {
+        request.value = 3;
+      };
+      type = config.contractTypes.number.mkContract { };
+    };
+
+    # The provider: adds 1 to each request.
+    increment = mkOption {
+      type = types.raw;
+      default = lib.mapAttrsRecursiveCond (v: !(v ? request)) (_: entry: {
+        response.value = entry.request.value + 1;
+      }) number.providerRequests.increment;
+    };
+
+    providerRequestNames = mkOption {
+      type = types.str;
+      default = lib.concatStringsSep "," (lib.attrNames number.providerRequests.increment.app.x.request);
+    };
+
+    resultNames = mkOption {
+      type = types.str;
+      default = lib.concatStringsSep "," (lib.attrNames number.results.app.x);
+    };
+  };
+
+  config = {
+    contractTypes.number = {
+      meta = {
+        description = "A number.";
+        maintainers = [ lib.maintainers.kiara ];
+      };
+      interface.options = {
+        request = intOption;
+        response = intOption;
+      };
+      requestAliases = [ (lib.mkRenamedOptionModule [ "oldValue" ] [ "value" ]) ];
+    };
+
+    contracts.number = {
+      want.app.x.request.oldValue = 5;
+      # A consumer forwards its `request` to `want`.
+      want.forward.old = { inherit (config.consumer) request; };
+      want.forward.new = { inherit (config.newConsumer) request; };
+      providers.increment = {
+        module = options.increment;
+        contract = [ ];
+      };
+      defaultProvider = number.providers.increment;
+    };
+  };
+}
diff --git a/nixos/doc/manual/development/contracts.md b/nixos/doc/manual/development/contracts.md
index be29d5914fe9..4c6ad6857087 100644
--- a/nixos/doc/manual/development/contracts.md
+++ b/nixos/doc/manual/development/contracts.md
@@ -225,6 +225,7 @@ For each contract type, [](#opt-contracts) sends the requests of consumers to a
   These are the entries of `want` that `instances` sends to the provider, and `{ }` for providers not routed to fulfill requests.
 - `contracts.<type>.results.<consumer>.<option>`: for each entry in `want`, at the same path, the `request` of the entry and the `response` from the provider in `instances` in one attribute set.
   A `response` attribute takes precedence over a `request` attribute with the same name.
+- `contracts.<type>.warnings`: the warnings of the aliases that the entries in `want` set. See [](#contracts-rename-request).
 
 A provider reads `providerRequests.<provider>` into its provider option, and sets `providers.<provider>.module` to its options.
 `providers.<provider>.contract` is the path of the provider option in `module`:
@@ -315,6 +316,25 @@ To send one entry to a different provider, set `instances` at the path of the en
 To connect one entry manually, as in [](#contracts-connect), set `instances` at the path of the entry to `null`.
 Then no provider gets the request of that entry from `providerRequests`, and `results` at that path is not available.
 
+## Rename a request option {#contracts-rename-request}
+
+To rename an option of `request`, add a module with an alias to `requestAliases` of the contract type.
+For example, to rename the option `request.oldValue` to `request.value`:
+
+```nix
+{
+  requestAliases = [ (lib.mkRenamedOptionModule [ "oldValue" ] [ "value" ]) ];
+}
+```
+
+The paths are relative to `request`.
+Consumers can then set the old name or the new name.
+The value of `request` has only the options of `interface`, thus a consumer can forward its `request` to `want`.
+Providers get only the options of `interface`, and the `request` in `results` also has only these options.
+
+When a consumer sets the old name, the warning goes to `contracts.<type>.warnings`.
+In NixOS, these warnings go to the option `warnings`.
+
 ## Rename a contract type {#contracts-rename-type}
 
 To rename a contract type, add `lib.mkRenamedOptionModule` to [](#opt-contracts).
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 9cdb5371542d..af9314f8b314 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -376,6 +376,9 @@
   "contracts-routing": [
     "index.html#contracts-routing"
   ],
+  "contracts-rename-request": [
+    "index.html#contracts-rename-request"
+  ],
   "contracts-rename-type": [
     "index.html#contracts-rename-type"
   ],
diff --git a/nixos/modules/contracts/default.nix b/nixos/modules/contracts/default.nix
index 434c2028c002..765534878795 100644
--- a/nixos/modules/contracts/default.nix
+++ b/nixos/modules/contracts/default.nix
@@ -1,4 +1,4 @@
-{ lib, config, ... }:
+{ config, lib, ... }:
 {
   imports = [ lib.contract.module ];
 
@@ -6,7 +6,7 @@
 
   # `mkContract` and `mkProviderType` are read-only, so set only the options that a definition sets.
   contractTypes = lib.mapAttrs (_: contractType: {
-    inherit (contractType) meta interface;
+    inherit (contractType) meta interface requestAliases;
   }) lib.contracts;
 
   inherit (config.contracts) warnings;
