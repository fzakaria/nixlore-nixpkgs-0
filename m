From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/30] nixos/contracts: route requests from consumers to providers
Date: Fri, 03 Apr 2026 16:53:40 +0000
Message-ID: <506343.patch.06f79f270698@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/06f79f2706981d4fcc6dd1efa40e62ada2089652
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The user can connect each consumer option to a provider entry manually: set the `request` on the provider, and set the `response` on the consumer. To change the provider, the user must change these definitions for each option.

Add `lib.contract.module` (`lib/contracts/module.nix`). It declares `contractTypes` and `contracts`. For each contract type, `contracts.<type>` has these options:

- `want`: the requests from consumers. Each entry imports the `interface` module of the contract type.
- `providers.<provider>`: the option of the provider, for example `options.testing.hardcoded-secret.fileSecrets`. The value of this option has an entry with a `response` for each request.
- `defaultProvider`: the provider that gets the requests, one of `providers`.
- `instances.<name>`: the provider that gets the entry `<name>` of `want`. The default is `defaultProvider`. Set it to a different provider to override `defaultProvider` for one entry, or to `null` to connect the entry manually.
- `providerRequests.<provider>`: the requests that a provider must fulfill. Routing compares the `loc` of the options, thus a provider can read its own entry.
- `results`: the `response` from the provider for each entry in `want`.

The module does not use NixOS options, so other module systems can import it.

`nixos/modules/contracts/default.nix` imports `lib.contract.module` and adds `lib.contracts` to `contractTypes`.

The hardcoded-secret provider now reads its requests from `providerRequests.hardcoded-secret` and registers its option in `providers`. Definitions from the user, such as `providerOptions.content`, merge with these requests.

The contracts chapter of the manual now tells how to route requests, and shows a consumer module that sends its own requests. Routing is opt-in: the user selects a provider and sets the `response` of each consumer option from `results`. The chapter keeps the manual connection, and tells how `instances` overrides `defaultProvider`.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_016rruTfmDuCSj848uMGiiYW
---
 lib/contracts/default.nix                  |   7 +
 lib/contracts/module.nix                   | 232 +++++++++++++++++++++
 lib/default.nix                            |   1 +
 nixos/doc/manual/development/contracts.md  |  92 +++++++-
 nixos/doc/manual/redirects.json            |   9 +
 nixos/modules/contracts/contracts.md       |   7 +
 nixos/modules/contracts/default.nix        |   8 +
 nixos/modules/module-list.nix              |   1 +
 nixos/modules/testing/hardcoded-secret.nix |   6 +
 9 files changed, 362 insertions(+), 1 deletion(-)
 create mode 100644 lib/contracts/default.nix
 create mode 100644 lib/contracts/module.nix
 create mode 100644 nixos/modules/contracts/contracts.md
 create mode 100644 nixos/modules/contracts/default.nix

diff --git a/lib/contracts/default.nix b/lib/contracts/default.nix
new file mode 100644
index 000000000000..33dbdfeb5f78
--- /dev/null
+++ b/lib/contracts/default.nix
@@ -0,0 +1,7 @@
+# Functions and modules to use contracts.
+# The contract types are in `./definitions`.
+{ ... }:
+{
+  # Module that routes requests from consumers to providers.
+  module = ./module.nix;
+}
diff --git a/lib/contracts/module.nix b/lib/contracts/module.nix
new file mode 100644
index 000000000000..44d176d04978
--- /dev/null
+++ b/lib/contracts/module.nix
@@ -0,0 +1,232 @@
+# Contracts module: routes requests from consumers to providers.
+#
+# This module does not depend on NixOS, so other module systems can import it.
+{ lib, config, ... }:
+let
+  inherit (lib) mkOption types;
+
+  # A provider option, for example `options.testing.hardcoded-secret.fileSecrets`.
+  # Routing compares two provider options by their `loc`, and not by their values,
+  # because the value of a provider option depends on the requests that it gets.
+  providerOptionType = types.mkOptionType {
+    name = "providerOption";
+    description = "provider option";
+    check = lib.isOption;
+    merge = lib.mergeOneOption;
+  };
+in
+{
+  options = {
+    contractTypes = mkOption {
+      description = ''
+        Contract types that consumers and providers can use.
+
+        Each contract type has an `interface`: a module with the options
+        `request` and `response`.
+        Consumers and providers import this module into their submodule types.
+
+        The contract types of nixpkgs are in `lib.contracts`.
+        To add a contract type to nixpkgs, add a file in `lib/contracts/definitions/`.
+        To add a contract type outside of nixpkgs, set it in this option.
+
+        **Use contracts in a different module system:**
+
+        1\. Import `lib.contract.module`.
+
+        2\. Set this option to `lib.contracts`, so that the contract types of nixpkgs are available.
+
+        The NixOS module `nixos/modules/contracts/default.nix` does these two steps.
+      '';
+      default = { };
+      type = types.attrsOf (
+        types.submodule {
+          options = {
+            meta = mkOption {
+              description = "Information about the contract type and its maintenance.";
+              type = types.submodule {
+                options = {
+                  description = mkOption {
+                    description = "What the contract type is for.";
+                    type = types.str;
+                  };
+                  maintainers = mkOption {
+                    description = "Maintainers of the contract type.";
+                    type = types.listOf types.attrs;
+                  };
+                };
+              };
+            };
+            interface = mkOption {
+              description = "Module with the options `request` and `response`.";
+              type = types.deferredModule;
+            };
+          };
+        }
+      );
+    };
+
+    contracts = mkOption {
+      description = ''
+        Contract instances, one attribute set for each contract type
+        in [](#opt-contractTypes).
+
+        A consumer sends its requests to `contracts.<type>.want`.
+        A provider adds its option to `contracts.<type>.providers`.
+        The user selects a provider with `contracts.<type>.defaultProvider`,
+        and reads the responses from `contracts.<type>.results`.
+      '';
+      default = { };
+      type = types.submodule {
+        options = lib.mapAttrs (
+          contractName: contractType:
+          mkOption {
+            description = ''
+              Instances of the contract type `${contractName}`.
+
+              ${contractType.meta.description}
+            '';
+            default = { };
+            type = types.submodule (
+              { config, ... }:
+              {
+                options = {
+                  want = mkOption {
+                    description = ''
+                      Requests from consumers.
+                      Each name must be unique for all consumers,
+                      for example `<consumer>-<option>`.
+
+                      Each entry has the options `request` and `response` of the interface of `${contractName}`.
+                      A consumer sets only the `request`.
+                      The `response` comes from the provider, through `results`.
+
+                      **Example:**
+
+                      ```nix
+                      contracts.${contractName}.want."<consumer>-<option>" = {
+                        inherit (config.services."<consumer>"."<option>") request;
+                      };
+                      ```
+                    '';
+                    default = { };
+                    type = types.attrsOf (types.submodule { imports = [ contractType.interface ]; });
+                  };
+
+                  requests = mkOption {
+                    description = "The `request` of each entry in `want`.";
+                    readOnly = true;
+                    type = types.attrsOf types.raw;
+                    default = lib.mapAttrs (_: want: { inherit (want) request; }) config.want;
+                    defaultText = lib.literalMD "the `request` of each entry in `want`";
+                  };
+
+                  providers = mkOption {
+                    description = ''
+                      Providers of this contract type.
+                      Each provider is the option in which the provider gets its requests
+                      from `providerRequests.<provider>`.
+                      The value of this option has an entry with a `response`
+                      for each request that the provider gets, with the same name.
+
+                      A provider module adds its option here.
+                      Thus the module takes `options` in its arguments:
+
+                      ```nix
+                      contracts.${contractName}.providers."<provider>" = options.services."<provider>".${contractName};
+                      ```
+                    '';
+                    default = { };
+                    type = types.attrsOf providerOptionType;
+                    example = lib.literalExpression "{ hardcoded-secret = options.testing.hardcoded-secret.fileSecrets; }";
+                  };
+
+                  defaultProvider = mkOption {
+                    description = ''
+                      The provider that gets the requests, one of `providers`.
+                      To send an entry to a different provider, set `instances`.
+                    '';
+                    default = null;
+                    type = types.nullOr providerOptionType;
+                    example = lib.literalExpression "config.contracts.fileSecrets.providers.hardcoded-secret";
+                  };
+
+                  instances = mkOption {
+                    description = ''
+                      For each entry in `want`, with the same name,
+                      the provider that has the instance of the entry, one of `providers`.
+                      The default is `defaultProvider`.
+                      To connect an entry to a provider manually, set it to `null`.
+                      A definition for one entry does not remove the default of the other entries.
+
+                      **Example:**
+
+                      ```nix
+                      contracts.${contractName}.defaultProvider = config.contracts.${contractName}.providers."<provider>";
+                      contracts.${contractName}.instances."<consumer>-<option>" =
+                        config.contracts.${contractName}.providers."<other-provider>";
+                      ```
+                    '';
+                    type = types.attrsOf (types.nullOr providerOptionType);
+                  };
+
+                  providerRequests = mkOption {
+                    description = ''
+                      The requests that each provider must fulfill:
+                      the entries of `requests` that `instances` sends to the provider.
+                      A provider reads `providerRequests.<provider>`,
+                      and not `requests`.
+                      Each provider in `providers` has an entry,
+                      which is empty when `instances` sends no request to the provider.
+
+                      **Example:**
+
+                      ```nix
+                      services."<provider>".${contractName} = config.contracts.${contractName}.providerRequests."<provider>";
+                      ```
+                    '';
+                    readOnly = true;
+                    type = types.attrsOf (types.attrsOf types.raw);
+                    default = lib.mapAttrs (
+                      _: provider:
+                      lib.filterAttrs (
+                        name: _: config.instances.${name} != null && config.instances.${name}.loc == provider.loc
+                      ) config.requests
+                    ) config.providers;
+                    defaultText = lib.literalMD "the entries of `requests` that `instances` sends to each provider";
+                  };
+
+                  results = mkOption {
+                    description = ''
+                      The `response` from the provider in `instances` for each entry in `want`, with the same name.
+
+                      The user sets the `response` of a consumer option from this option:
+
+                      ```nix
+                      services."<consumer>"."<option>".response = config.contracts.${contractName}.results."<consumer>-<option>";
+                      ```
+                    '';
+                    readOnly = true;
+                    # Lazy, so that an entry without a provider does not make the other entries fail.
+                    type = types.lazyAttrsOf types.raw;
+                    default = lib.mapAttrs (
+                      name: _:
+                      if config.instances.${name} == null then
+                        throw "contracts.${contractName}.want.${name}: no provider. Set `contracts.${contractName}.defaultProvider` or `contracts.${contractName}.instances.${name}`."
+                      else
+                        config.instances.${name}.value.${name}.response
+                    ) config.want;
+                    defaultText = lib.literalMD "the `response` from the provider in `instances` for each entry in `want`";
+                  };
+                };
+
+                # A default for each entry, and not for the option,
+                # so that a definition of one entry does not remove the defaults of the other entries.
+                config.instances = lib.mapAttrs (_: _: lib.mkOptionDefault config.defaultProvider) config.want;
+              }
+            );
+          }
+        ) config.contractTypes;
+      };
+    };
+  };
+}
diff --git a/lib/default.nix b/lib/default.nix
index 82b5da4f1cb3..04cfe323b49f 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -73,6 +73,7 @@ let
       types = callLibs ./types.nix;
 
       # contracts
+      contract = callLibs ./contracts;
       contracts = callLibs ./contracts/definitions;
 
       # constants
diff --git a/nixos/doc/manual/development/contracts.md b/nixos/doc/manual/development/contracts.md
index 7243e3e79fae..a5a067d02d27 100644
--- a/nixos/doc/manual/development/contracts.md
+++ b/nixos/doc/manual/development/contracts.md
@@ -12,7 +12,8 @@ Status: experimental. The interfaces can change.
 
 This chapter describes how contracts work in general.
 The examples use the file secrets contract type `lib.contracts.fileSecrets`, its consumer `services.stash` and its test provider `testing.hardcoded-secret`.
-For the `request` and `response` options of a contract type and the behavior of a provider, refer to the options of the provider, for example [](#opt-testing.hardcoded-secret.fileSecrets).
+For the `request` and `response` options of a contract type, refer to the options of that contract type in [](#opt-contracts), for example [](#opt-contracts.fileSecrets).
+For the behavior of a provider, refer to the options of the provider, for example [](#opt-testing.hardcoded-secret.fileSecrets).
 
 ## Consumers {#contracts-consumers}
 
@@ -108,3 +109,92 @@ Example, with the consumer and the provider from the examples before:
 ```
 
 To use a different provider, change these two definitions.
+[](#opt-contracts) can also make these connections, refer to [](#contracts-routing).
+
+## Contract types {#contracts-types}
+
+`lib.contracts` contains the contract types of nixpkgs.
+Each contract type has `meta.description`, `meta.maintainers` and an `interface` module.
+
+The option [](#opt-contractTypes) contains the contract types that a configuration can use.
+In NixOS, it contains each contract type in `lib.contracts`.
+For each contract type, [](#opt-contracts) has an option with its `meta.description`, and with its `request` and `response` options under `want`.
+To add a contract type, write its `meta` and `interface` in a new file in `lib/contracts/definitions`, and add that file to `lib/contracts/definitions/default.nix`.
+
+The routing module is `lib.contract.module`.
+It does not depend on NixOS, so other module systems can also import it.
+
+## Route requests to a provider {#contracts-routing}
+
+For each contract type, [](#opt-contracts) sends the requests of consumers to a provider, and sends the responses back:
+
+- `contracts.<type>.want.<name>`: an entry with a `request` from a consumer.
+  Each name must be unique for all consumers, for example `<consumer>-<option>`.
+- `contracts.<type>.providers.<provider>`: the option of the provider that has an entry for each request that the provider fulfills.
+- `contracts.<type>.defaultProvider`: the provider that gets the requests, one of `providers`.
+- `contracts.<type>.instances.<name>`: the provider that gets the entry `<name>` of `want`.
+  The default is `defaultProvider`.
+- `contracts.<type>.providerRequests.<provider>`: the requests that a provider must fulfill.
+  These are the entries of `want` that `instances` sends to the provider, and `{ }` for providers not routed to fulfill requests.
+- `contracts.<type>.results.<name>`: the `response` from the provider in `instances` for each entry in `want`.
+
+A provider reads `providerRequests.<provider>`, and sets `providers.<provider>` to its option.
+Example, the provider `testing.hardcoded-secret` of the contract type `fileSecrets`:
+
+```nix
+{ config, options, ... }:
+{
+  testing.hardcoded-secret.fileSecrets =
+    config.contracts.fileSecrets.providerRequests.hardcoded-secret;
+  contracts.fileSecrets.providers.hardcoded-secret = options.testing.hardcoded-secret.fileSecrets;
+}
+```
+
+A consumer module sends the `request` of its options to `want`.
+Example, a consumer option `services.foo.secret` of the contract type `fileSecrets`:
+
+```nix
+{ config, lib, ... }:
+let
+  cfg = config.services.foo;
+in
+{
+  options.services.foo.secret = lib.mkOption {
+    type = lib.types.submodule {
+      imports = [ lib.contracts.fileSecrets.interface ];
+    };
+  };
+
+  config.contracts.fileSecrets.want.foo-secret = {
+    inherit (cfg.secret) request;
+  };
+}
+```
+
+The consumer does not set a default for `response`, thus the user must connect each option.
+This is because a provider such as `testing.hardcoded-secret` is not safe for production.
+The user selects the provider, sets the `response` of the consumer from `results`, and sets the options of the provider for each request.
+Example, with the consumer from the example before and the provider `testing.hardcoded-secret`:
+
+```nix
+{ config, ... }:
+{
+  contracts.fileSecrets.defaultProvider = config.contracts.fileSecrets.providers.hardcoded-secret;
+  services.foo.secret.response = config.contracts.fileSecrets.results.foo-secret;
+  testing.hardcoded-secret.fileSecrets.foo-secret.providerOptions.content = "MyPassword";
+}
+```
+
+To use a different provider, change `defaultProvider`, and set the options of that provider.
+
+To send one entry to a different provider, set `instances.<name>` to that provider:
+
+```nix
+{ config, ... }:
+{
+  contracts.fileSecrets.instances.foo-secret = config.contracts.fileSecrets.providers.other-provider;
+}
+```
+
+To connect one entry manually, as in [](#contracts-connect), set `instances.<name>` to `null`.
+Then no provider gets the request of that entry from `providerRequests`, and `results.<name>` is not available.
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 412c4408dff2..9e459c41bfa8 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -370,6 +370,15 @@
   "contracts-connect": [
     "index.html#contracts-connect"
   ],
+  "contracts-types": [
+    "index.html#contracts-types"
+  ],
+  "contracts-routing": [
+    "index.html#contracts-routing"
+  ],
+  "module-contracts": [
+    "index.html#module-contracts"
+  ],
   "modular-service-composition": [
     "index.html#modular-service-composition"
   ],
diff --git a/nixos/modules/contracts/contracts.md b/nixos/modules/contracts/contracts.md
new file mode 100644
index 000000000000..bab207ad5ef7
--- /dev/null
+++ b/nixos/modules/contracts/contracts.md
@@ -0,0 +1,7 @@
+# Contracts {#module-contracts}
+
+This module adds the options [](#opt-contractTypes) and [](#opt-contracts) to NixOS.
+It adds each contract type in `lib.contracts` to [](#opt-contractTypes).
+With [](#opt-contracts), consumers send requests and providers send responses, so that consumers do not depend on one specific provider.
+
+For more information, refer to the [Contracts](#contracts) chapter in the development part of the manual.
diff --git a/nixos/modules/contracts/default.nix b/nixos/modules/contracts/default.nix
new file mode 100644
index 000000000000..ff51fcec943e
--- /dev/null
+++ b/nixos/modules/contracts/default.nix
@@ -0,0 +1,8 @@
+{ lib, ... }:
+{
+  imports = [ lib.contract.module ];
+
+  meta.doc = ./contracts.md;
+
+  contractTypes = lib.contracts;
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a2291c94cce7..5ace56ed5941 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -49,6 +49,7 @@
   ./config/xdg/sounds.nix
   ./config/xdg/terminal-exec.nix
   ./config/zram.nix
+  ./contracts/default.nix
   ./hardware/acpilight.nix
   ./hardware/all-firmware.nix
   ./hardware/all-hardware.nix
diff --git a/nixos/modules/testing/hardcoded-secret.nix b/nixos/modules/testing/hardcoded-secret.nix
index 993475f34974..336df1b6ebb6 100644
--- a/nixos/modules/testing/hardcoded-secret.nix
+++ b/nixos/modules/testing/hardcoded-secret.nix
@@ -1,5 +1,6 @@
 {
   config,
+  options,
   lib,
   pkgs,
   ...
@@ -104,6 +105,11 @@ in
   };
 
   config = {
+    # Fulfill the requests that the contracts system sends to this provider.
+    testing.hardcoded-secret.fileSecrets =
+      config.contracts.fileSecrets.providerRequests.hardcoded-secret;
+    contracts.fileSecrets.providers.hardcoded-secret = options.testing.hardcoded-secret.fileSecrets;
+
     # Write each secret in a service and not in an activation script.
     # An activation script can run before the owner of the secret exists:
     # activation scripts without dependencies run in alphabetical order,
