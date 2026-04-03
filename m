From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/30] lib/contracts: refer to providers with `{ module, contract }`
Date: Fri, 03 Apr 2026 16:53:41 +0000
Message-ID: <506343.patch.1439c539b8b3@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/1439c539b8b3bf5b5a0de662d0e847af84367ba0
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Each entry of `contracts.<type>.providers` has two options:

- `module`: the options of the provider.
- `contract`: the path of the provider option in `module`. The default is `[ "<type>" ]`.

The routing module finds the provider option from these two options.

With `module`, a tool can find the other options of the provider, for example to make a configuration form for a provider.
With `contract`, a provider can put its provider option at a different path.

The tests make sure that the routing module finds the provider option in each of these forms:
at the default path, at a different path, as `module` itself, and in the value of `module`.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_016rruTfmDuCSj848uMGiiYW
---
 lib/contracts/module.nix                      | 86 ++++++++++++++++---
 lib/tests/modules.sh                          |  9 ++
 .../modules/contracts-provider-path-wrong.nix |  8 ++
 lib/tests/modules/contracts-provider-path.nix | 83 ++++++++++++++++++
 nixos/doc/manual/development/contracts.md     | 34 +++++++-
 nixos/modules/testing/hardcoded-secret.nix    |  2 +-
 6 files changed, 204 insertions(+), 18 deletions(-)
 create mode 100644 lib/tests/modules/contracts-provider-path-wrong.nix
 create mode 100644 lib/tests/modules/contracts-provider-path.nix

diff --git a/lib/contracts/module.nix b/lib/contracts/module.nix
index 44d176d04978..087105acb1e8 100644
--- a/lib/contracts/module.nix
+++ b/lib/contracts/module.nix
@@ -5,15 +5,30 @@
 let
   inherit (lib) mkOption types;
 
-  # A provider option, for example `options.testing.hardcoded-secret.fileSecrets`.
-  # Routing compares two provider options by their `loc`, and not by their values,
+  # A reference to a provider: an entry of `contracts.<type>.providers`.
+  # Routing compares two references by their `loc`, and not by their values,
   # because the value of a provider option depends on the requests that it gets.
-  providerOptionType = types.mkOptionType {
-    name = "providerOption";
-    description = "provider option";
-    check = lib.isOption;
+  providerRefType = types.mkOptionType {
+    name = "providerRef";
+    description = "provider reference";
+    check = v: lib.isAttrs v && v ? module && v ? loc;
     merge = lib.mergeOneOption;
   };
+
+  # Find the provider option from `module` and `contract`.
+  # In a set of options, the first attribute of the path selects an attribute.
+  # At an option, the remaining path is in the value of the option.
+  resolveProvider =
+    module: path:
+    if lib.isOption module then
+      {
+        loc = module.loc ++ path;
+        value = lib.getAttrFromPath path module.value;
+      }
+    else if path == [ ] then
+      throw "contracts: a provider `module` must be an option, or a set of options with an attribute at `contract`."
+    else
+      resolveProvider module.${lib.head path} (lib.tail path);
 in
 {
   options = {
@@ -123,21 +138,64 @@ in
                   providers = mkOption {
                     description = ''
                       Providers of this contract type.
-                      Each provider is the option in which the provider gets its requests
+                      Each provider has a *provider option*, in which the provider gets its requests
                       from `providerRequests.<provider>`.
-                      The value of this option has an entry with a `response`
+                      The value of the provider option has an entry with a `response`
                       for each request that the provider gets, with the same name.
 
-                      A provider module adds its option here.
+                      A provider module adds itself here with `module` and `contract`.
                       Thus the module takes `options` in its arguments:
 
                       ```nix
-                      contracts.${contractName}.providers."<provider>" = options.services."<provider>".${contractName};
+                      contracts.${contractName}.providers."<provider>".module = options.services."<provider>";
                       ```
+
+                      `module` gives the other options of the provider,
+                      for example to make a configuration form for the provider.
                     '';
                     default = { };
-                    type = types.attrsOf providerOptionType;
-                    example = lib.literalExpression "{ hardcoded-secret = options.testing.hardcoded-secret.fileSecrets; }";
+                    type = types.attrsOf (
+                      types.submodule (provider: {
+                        options = {
+                          module = mkOption {
+                            description = ''
+                              The options of the provider: an option, or a set of options.
+                              The provider option is at the path `contract` in `module`.
+                            '';
+                            type = types.raw;
+                            example = lib.literalExpression "options.testing.hardcoded-secret";
+                          };
+                          contract = mkOption {
+                            description = ''
+                              The path of the provider option in `module`.
+                              Set it to `[ ]` if `module` is the provider option.
+                              If the path gets to an option before its end,
+                              the remaining path is in the value of that option.
+                            '';
+                            type = types.listOf types.str;
+                            default = [ contractName ];
+                            defaultText = lib.literalExpression ''[ "<type>" ]'';
+                          };
+                          loc = mkOption {
+                            description = "The `loc` of the provider option.";
+                            readOnly = true;
+                            internal = true;
+                            type = types.listOf types.str;
+                            default = (resolveProvider provider.config.module provider.config.contract).loc;
+                            defaultText = lib.literalMD "the `loc` of the option at `contract` in `module`";
+                          };
+                          value = mkOption {
+                            description = "The value of the provider option.";
+                            readOnly = true;
+                            internal = true;
+                            type = types.raw;
+                            default = (resolveProvider provider.config.module provider.config.contract).value;
+                            defaultText = lib.literalMD "the `value` of the option at `contract` in `module`";
+                          };
+                        };
+                      })
+                    );
+                    example = lib.literalExpression "{ hardcoded-secret.module = options.testing.hardcoded-secret; }";
                   };
 
                   defaultProvider = mkOption {
@@ -146,7 +204,7 @@ in
                       To send an entry to a different provider, set `instances`.
                     '';
                     default = null;
-                    type = types.nullOr providerOptionType;
+                    type = types.nullOr providerRefType;
                     example = lib.literalExpression "config.contracts.fileSecrets.providers.hardcoded-secret";
                   };
 
@@ -166,7 +224,7 @@ in
                         config.contracts.${contractName}.providers."<other-provider>";
                       ```
                     '';
-                    type = types.attrsOf (types.nullOr providerOptionType);
+                    type = types.attrsOf (types.nullOr providerRefType);
                   };
 
                   providerRequests = mkOption {
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index a8d57dd19544..546a31575785 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -441,6 +441,15 @@ checkConfigOutput '^"hello"$' config.packageInvalidIdentifier.pname ./declare-mk
 checkConfigOutput '^"pkgs\.\\"123\\"\.\\"with\\\\\\"quote\\"\.hello"$' options.packageInvalidIdentifier.defaultText.text ./declare-mkPackageOption.nix
 checkConfigOutput '^"pkgs\.\\"123\\"\.\\"with\\\\\\"quote\\"\.hello"$' options.packageInvalidIdentifierExample.example.text ./declare-mkPackageOption.nix
 
+# contracts: find the provider option from `module` and `contract`
+checkConfigOutput '^11$' config.contracts.number.results.a.value ./contracts-provider-path.nix
+checkConfigOutput '^12$' config.contracts.number.results.b.value ./contracts-provider-path.nix
+checkConfigOutput '^13$' config.contracts.number.results.c.value ./contracts-provider-path.nix
+checkConfigOutput '^14$' config.contracts.number.results.d.value ./contracts-provider-path.nix
+STRICT_EVAL=1 checkConfigOutput '^\["services","two","numbers"\]$' config.contracts.number.providers.two.loc ./contracts-provider-path.nix
+STRICT_EVAL=1 checkConfigOutput '^\["services","four","number"\]$' config.contracts.number.providers.four.loc ./contracts-provider-path.nix
+checkConfigError 'a provider `module` must be an option' config.contracts.number.providers.wrong.loc ./contracts-provider-path.nix ./contracts-provider-path-wrong.nix
+
 # submoduleWith
 
 ## specialArgs should work
diff --git a/lib/tests/modules/contracts-provider-path-wrong.nix b/lib/tests/modules/contracts-provider-path-wrong.nix
new file mode 100644
index 000000000000..aedbfec29216
--- /dev/null
+++ b/lib/tests/modules/contracts-provider-path-wrong.nix
@@ -0,0 +1,8 @@
+# `module` is not an option, and `contract` is empty.
+{ options, ... }:
+{
+  contracts.number.providers.wrong = {
+    module = options.services.one;
+    contract = [ ];
+  };
+}
diff --git a/lib/tests/modules/contracts-provider-path.nix b/lib/tests/modules/contracts-provider-path.nix
new file mode 100644
index 000000000000..ac2771fd47a1
--- /dev/null
+++ b/lib/tests/modules/contracts-provider-path.nix
@@ -0,0 +1,83 @@
+# The routing module finds the provider option from `module` and `contract`.
+# Each provider adds a different number to the requests that it gets.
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
+  # The responses of the provider `name`.
+  respond =
+    name: n:
+    lib.mapAttrs (_: entry: {
+      response.value = entry.request.value + n;
+    }) number.providerRequests.${name};
+  providerOption =
+    name: n:
+    mkOption {
+      type = types.raw;
+      default = respond name n;
+    };
+in
+{
+  imports = [ lib.contract.module ];
+
+  options = {
+    # The provider option is at the default path, `[ "number" ]`.
+    services.one.number = providerOption "one" 1;
+    # The provider option is at a different path.
+    services.two.numbers = providerOption "two" 2;
+    # `module` is the provider option.
+    three = providerOption "three" 3;
+    # The provider option is in the value of `module`.
+    services.four = mkOption {
+      type = types.raw;
+      default.number = respond "four" 4;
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
+    };
+
+    contracts.number = {
+      want = lib.genAttrs [ "a" "b" "c" "d" ] (_: {
+        request.value = 10;
+      });
+      providers = {
+        one.module = options.services.one;
+        two = {
+          module = options.services.two;
+          contract = [ "numbers" ];
+        };
+        three = {
+          module = options.three;
+          contract = [ ];
+        };
+        four.module = options.services.four;
+      };
+      instances = {
+        a = config.contracts.number.providers.one;
+        b = config.contracts.number.providers.two;
+        c = config.contracts.number.providers.three;
+        d = config.contracts.number.providers.four;
+      };
+    };
+  };
+}
diff --git a/nixos/doc/manual/development/contracts.md b/nixos/doc/manual/development/contracts.md
index a5a067d02d27..7c40651108f6 100644
--- a/nixos/doc/manual/development/contracts.md
+++ b/nixos/doc/manual/development/contracts.md
@@ -130,7 +130,8 @@ For each contract type, [](#opt-contracts) sends the requests of consumers to a
 
 - `contracts.<type>.want.<name>`: an entry with a `request` from a consumer.
   Each name must be unique for all consumers, for example `<consumer>-<option>`.
-- `contracts.<type>.providers.<provider>`: the option of the provider that has an entry for each request that the provider fulfills.
+- `contracts.<type>.providers.<provider>`: where to find the *provider option*, the option of the provider that has an entry for each request that the provider fulfills.
+  `module` is the options of the provider, and `contract` is the path of the provider option in `module`.
 - `contracts.<type>.defaultProvider`: the provider that gets the requests, one of `providers`.
 - `contracts.<type>.instances.<name>`: the provider that gets the entry `<name>` of `want`.
   The default is `defaultProvider`.
@@ -138,7 +139,19 @@ For each contract type, [](#opt-contracts) sends the requests of consumers to a
   These are the entries of `want` that `instances` sends to the provider, and `{ }` for providers not routed to fulfill requests.
 - `contracts.<type>.results.<name>`: the `response` from the provider in `instances` for each entry in `want`.
 
-A provider reads `providerRequests.<provider>`, and sets `providers.<provider>` to its option.
+A provider reads `providerRequests.<provider>` into its provider option, and sets `providers.<provider>.module` to its options.
+`providers.<provider>.contract` is the path of the provider option in `module`:
+
+- By convention, the provider option is an option in `module` with the name of the contract type, for example `options.testing.hardcoded-secret.fileSecrets`.
+  The default of `contract`, `[ "<type>" ]`, finds this provider option, thus the provider does not set `contract`.
+- If the provider option has a different name, or is in a nested set of options, set `contract` to its path in `module`.
+- If `module` is the provider option, set `contract` to `[ ]`.
+- If the path gets to an option before its end, the remaining path is in the value of that option.
+
+Use the convention if possible: then the provider option of each provider has the same path in its options.
+With `module`, a tool can find the other options of the provider, for example to make a configuration form for the provider.
+In such a form, the options in `module` apply to the full provider, and the options in `providerOptions` of the provider option apply to one entry.
+
 Example, the provider `testing.hardcoded-secret` of the contract type `fileSecrets`:
 
 ```nix
@@ -146,7 +159,22 @@ Example, the provider `testing.hardcoded-secret` of the contract type `fileSecre
 {
   testing.hardcoded-secret.fileSecrets =
     config.contracts.fileSecrets.providerRequests.hardcoded-secret;
-  contracts.fileSecrets.providers.hardcoded-secret = options.testing.hardcoded-secret.fileSecrets;
+  contracts.fileSecrets.providers.hardcoded-secret.module = options.testing.hardcoded-secret;
+}
+```
+
+Example, a provider with the provider option at `services.bar.secrets.files`:
+
+```nix
+{ options, ... }:
+{
+  contracts.fileSecrets.providers.bar = {
+    module = options.services.bar;
+    contract = [
+      "secrets"
+      "files"
+    ];
+  };
 }
 ```
 
diff --git a/nixos/modules/testing/hardcoded-secret.nix b/nixos/modules/testing/hardcoded-secret.nix
index 336df1b6ebb6..1d2a0e0dfbaf 100644
--- a/nixos/modules/testing/hardcoded-secret.nix
+++ b/nixos/modules/testing/hardcoded-secret.nix
@@ -108,7 +108,7 @@ in
     # Fulfill the requests that the contracts system sends to this provider.
     testing.hardcoded-secret.fileSecrets =
       config.contracts.fileSecrets.providerRequests.hardcoded-secret;
-    contracts.fileSecrets.providers.hardcoded-secret = options.testing.hardcoded-secret.fileSecrets;
+    contracts.fileSecrets.providers.hardcoded-secret.module = options.testing.hardcoded-secret;
 
     # Write each secret in a service and not in an activation script.
     # An activation script can run before the owner of the secret exists:
