From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/30] lib/contracts: give consumers the request in `results`
Date: Fri, 03 Apr 2026 16:53:51 +0000
Message-ID: <506343.patch.851134ebac43@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/851134ebac43b296483440fdc56c9f46c90b7375
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`contracts.<type>.results` gives each entry the `request` from `want` and the `response` from the provider in one attribute set. A `response` attribute takes precedence over a `request` attribute with the same name. Thus a consumer reads a request value from the same place as the response, and a contract type does not need a `response` option that repeats a `request` option. If the code that writes an entry in `want` changes the request, for example to add a prefix to a name, the consumer gets the changed value.

In the type from `mkContract` and in the entries of `want`, `response` also has the options of `request`. The new internal option `consumerInterface` of a contract type adds them. Thus a consumer can set its option from `results` and send that option to `want`. These options do not have the `default` and `apply` of the `request` options, because their value comes from the request in `want`. The provider type does not change, so a provider gives only the `response`.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_016rruTfmDuCSj848uMGiiYW
---
 lib/contracts/definition-type.nix         | 39 +++++++++++++++++++++--
 lib/contracts/module.nix                  | 13 +++++---
 lib/tests/modules.sh                      |  9 ++++--
 lib/tests/modules/contracts-nested.nix    | 10 ++++++
 nixos/doc/manual/development/contracts.md |  4 ++-
 5 files changed, 64 insertions(+), 11 deletions(-)

diff --git a/lib/contracts/definition-type.nix b/lib/contracts/definition-type.nix
index 3f90211ca975..1359346be3ee 100644
--- a/lib/contracts/definition-type.nix
+++ b/lib/contracts/definition-type.nix
@@ -2,6 +2,10 @@
 { lib, config, ... }:
 let
   inherit (lib) mkOption types;
+
+  # The options in `request` or `response` of `interface`.
+  interfaceOptions = (lib.evalModules { modules = [ config.interface ]; }).options;
+  subOptions = name: removeAttrs (interfaceOptions.${name}.type.getSubOptions [ ]) [ "_module" ];
 in
 {
   options = {
@@ -26,9 +30,38 @@ in
       type = types.deferredModule;
     };
 
+    consumerInterface = mkOption {
+      description = ''
+        The `interface` as a consumer sees it.
+        `response` also has the options of `request`, as in `contracts.<type>.results`.
+        A `response` option takes precedence over a `request` option with the same name.
+        These options do not have the `default` and `apply` of the `request` options,
+        because their value comes from the request in `want`.
+        `mkContract` and the entries in `want` use this module.
+      '';
+      type = types.deferredModule;
+      internal = true;
+      readOnly = true;
+      default = {
+        imports = [ config.interface ];
+        options.response = mkOption {
+          type = types.submodule {
+            options = lib.mapAttrs (
+              _: option:
+              mkOption {
+                inherit (option) type;
+                description = option.description or null;
+              }
+            ) (removeAttrs (subOptions "request") (lib.attrNames (subOptions "response")));
+          };
+        };
+      };
+      defaultText = lib.literalMD "`interface`, with the `request` options also in `response`";
+    };
+
     mkContract = mkOption {
       description = ''
-        Make a submodule type that imports `interface`,
+        Make a submodule type that imports `consumerInterface`,
         and add the attributes in `overrides` to its options.
 
         `mkContract :: attrs -> optionType`
@@ -56,7 +89,7 @@ in
 
         ```nix
         types.submodule {
-          imports = [ lib.contracts.fileSecrets.interface ];
+          imports = [ lib.contracts.fileSecrets.consumerInterface ];
           options.request = mkOption {
             type = types.submodule {
               options.owner = mkOption {
@@ -77,7 +110,7 @@ in
       default =
         overrides:
         types.submodule {
-          imports = [ config.interface ];
+          imports = [ config.consumerInterface ];
           options = lib.mapAttrs (
             _: options:
             mkOption {
diff --git a/lib/contracts/module.nix b/lib/contracts/module.nix
index 26db3f37f849..8e5137facde3 100644
--- a/lib/contracts/module.nix
+++ b/lib/contracts/module.nix
@@ -97,7 +97,7 @@ in
             type = types.submodule (
               { config, ... }:
               let
-                entryType = types.submodule { imports = [ contractType.interface ]; };
+                entryType = types.submodule { imports = [ contractType.consumerInterface ]; };
                 # An entry has only the keys of the interface, such as `request`.
                 # Other attribute sets are namespaces, for example `want.<consumer>`.
                 isEntry = v: v != { } && lib.isNestedAttrsLeaf lib.all entryType v;
@@ -284,7 +284,10 @@ in
 
                   results = mkOption {
                     description = ''
-                      The `response` from the provider in `instances` for each entry in `want`, at the same path.
+                      For each entry in `want`, at the same path,
+                      the `request` of the entry and the `response` from the provider in `instances` in one attribute set.
+                      Thus a consumer reads a request value from the same place as the response.
+                      A `response` attribute takes precedence over a `request` attribute with the same name.
 
                       The user sets the `response` of a consumer option from this option:
 
@@ -296,13 +299,13 @@ in
                     # Lazy, so that an entry without a provider does not make the other entries fail.
                     type = types.lazyAttrsOf types.raw;
                     default = mapEntries (
-                      path: _:
+                      path: want:
                       if instanceOf path == null then
                         throw "contracts.${contractName}.want.${lib.showAttrPath path}: no provider. Set `contracts.${contractName}.defaultProvider` or `contracts.${contractName}.instances.${lib.showAttrPath path}`."
                       else
-                        (lib.getAttrFromPath path (instanceOf path).value).response
+                        want.request // (lib.getAttrFromPath path (instanceOf path).value).response
                     );
-                    defaultText = lib.literalMD "the `response` from the provider in `instances` for each entry in `want`";
+                    defaultText = lib.literalMD "the `request` of each entry in `want`, with the `response` from the provider in `instances`";
                   };
                 };
 
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 7883317c6a27..8faa8da93543 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -464,9 +464,14 @@ checkConfigError 'a provider `module` must be an option' config.contracts.number
 checkConfigOutput '^112$' config.contracts.sum.results.c1.x.value ./contracts-nested.nix
 checkConfigOutput '^3$' config.contracts.sum.results.c2.x.value ./contracts-nested.nix
 checkConfigOutput '^6$' config.contracts.sum.results.c3.db.primary.value ./contracts-nested.nix
-checkConfigOutput '^"c1:x,c2:x,c3:db"$' config.wantedEntries ./contracts-nested.nix
+checkConfigOutput '^"c1:x,c2:x,c3:db,c5:x"$' config.wantedEntries ./contracts-nested.nix
+# contracts: `results` also has the request, and a consumer option of `mkContract` type can hold it
+checkConfigOutput '^10$' config.contracts.sum.results.c1.x.a ./contracts-nested.nix
+checkConfigOutput '^22$' config.consumer.response.value ./contracts-nested.nix
+checkConfigOutput '^20$' config.consumer.response.a ./contracts-nested.nix
+checkConfigOutput '^2$' config.consumer.response.b ./contracts-nested.nix
 checkConfigError 'contracts.sum.want.c3.db.primary: no provider' config.contracts.sum.results.c3.db.primary.value ./contracts-nested.nix ./contracts-nested-no-provider.nix
-checkConfigOutput '^"c1:x,c2:x"$' config.wantedEntries ./contracts-nested.nix ./contracts-nested-manual.nix
+checkConfigOutput '^"c1:x,c2:x,c5:x"$' config.wantedEntries ./contracts-nested.nix ./contracts-nested-manual.nix
 checkConfigOutput '^112$' config.contracts.sum.results.c1.x.value ./contracts-nested.nix ./contracts-nested-manual.nix
 checkConfigError 'contracts.sum.want.c3.db.primary: no provider. Set .* or `contracts.sum.instances.c3.db.primary`' config.contracts.sum.results.c3.db.primary.value ./contracts-nested.nix ./contracts-nested-manual.nix
 
diff --git a/lib/tests/modules/contracts-nested.nix b/lib/tests/modules/contracts-nested.nix
index 94de4299b6cb..e6c29ea9fbd4 100644
--- a/lib/tests/modules/contracts-nested.nix
+++ b/lib/tests/modules/contracts-nested.nix
@@ -40,6 +40,12 @@ in
     );
   };
 
+  # A consumer option that holds the request and the result of an entry.
+  options.consumer = mkOption {
+    default = { };
+    type = config.contractTypes.sum.mkContract { };
+  };
+
   options.wantedEntries = mkOption {
     type = types.str;
     default = lib.concatStringsSep "," (
@@ -90,6 +96,10 @@ in
       contracts.sum.want.c2.x = { };
       # An entry at depth 3.
       contracts.sum.want.c3.db.primary.request.b = 5;
+      # A consumer sends its whole option, and reads the request and the response from `results`.
+      consumer.request.a = 20;
+      consumer.response = config.contracts.sum.results.c5.x;
+      contracts.sum.want.c5.x = config.consumer;
       # An entry that is not sent.
       contracts.sum.want.c4 = lib.mkIf false { x = { }; };
     }
diff --git a/nixos/doc/manual/development/contracts.md b/nixos/doc/manual/development/contracts.md
index 8914e2102406..c159e5961888 100644
--- a/nixos/doc/manual/development/contracts.md
+++ b/nixos/doc/manual/development/contracts.md
@@ -59,6 +59,7 @@ Example, the consumer option from the example before, with `mkContract`:
 ```
 
 `mkContract` also defines each option in the overrides as `{ }`, so that the user can omit `request` if each option of `request` has a default.
+In the type from `mkContract`, `response` also has the options of `request`, without their defaults, so that it can hold a value from `results`.
 
 The consumer reads the resource from `response`.
 In the example, the path of the secret file is `cfg.passwordFile.response.path`.
@@ -177,7 +178,8 @@ For each contract type, [](#opt-contracts) sends the requests of consumers to a
   The default is `defaultProvider`.
 - `contracts.<type>.providerRequests.<provider>`: the requests that a provider must fulfill.
   These are the entries of `want` that `instances` sends to the provider, and `{ }` for providers not routed to fulfill requests.
-- `contracts.<type>.results.<consumer>.<option>`: the `response` from the provider in `instances` for each entry in `want`, at the same path.
+- `contracts.<type>.results.<consumer>.<option>`: for each entry in `want`, at the same path, the `request` of the entry and the `response` from the provider in `instances` in one attribute set.
+  A `response` attribute takes precedence over a `request` attribute with the same name.
 
 A provider reads `providerRequests.<provider>` into its provider option, and sets `providers.<provider>.module` to its options.
 `providers.<provider>.contract` is the path of the provider option in `module`:
