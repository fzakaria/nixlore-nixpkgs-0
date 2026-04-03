From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/30] lib/contracts: add `mkContract`
Date: Fri, 03 Apr 2026 16:53:49 +0000
Message-ID: <506343.patch.6b8db3de5b10@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/6b8db3de5b100d1c9ad8f68f1b20441c37a4e7a9
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `mkContract` to each contract type. It makes the submodule type of a
consumer from the `interface` of the contract type and a set of
overrides, for example `request.owner.default`. This replaces the
option declarations that a consumer must otherwise write to add a
`default` or `readOnly` to an option of the interface.

Move the options of a contract type to `lib.contract.definitionType`.
`lib.contracts` uses this type, so that `lib.contracts.<type>.mkContract`
is available outside of a module system. `mkContract` is read-only, thus
NixOS sets only `meta` and `interface` in `contractTypes`.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_016rruTfmDuCSj848uMGiiYW
---
 lib/contracts/default.nix                     |  9 ++
 lib/contracts/definition-type.nix             | 92 +++++++++++++++++++
 lib/contracts/definitions/default.nix         | 17 +++-
 lib/contracts/module.nix                      | 31 +------
 lib/tests/modules.sh                          |  6 ++
 .../contracts-mkcontract-set-readonly.nix     |  1 +
 .../contracts-mkcontract-wrong-type.nix       |  1 +
 lib/tests/modules/contracts-mkcontract.nix    | 53 +++++++++++
 nixos/doc/manual/development/contracts.md     | 23 ++++-
 nixos/modules/contracts/default.nix           |  5 +-
 10 files changed, 207 insertions(+), 31 deletions(-)
 create mode 100644 lib/contracts/definition-type.nix
 create mode 100644 lib/tests/modules/contracts-mkcontract-set-readonly.nix
 create mode 100644 lib/tests/modules/contracts-mkcontract-wrong-type.nix
 create mode 100644 lib/tests/modules/contracts-mkcontract.nix

diff --git a/lib/contracts/default.nix b/lib/contracts/default.nix
index dd27dfc5669d..2e8170da7572 100644
--- a/lib/contracts/default.nix
+++ b/lib/contracts/default.nix
@@ -34,4 +34,13 @@
     ```
   */
   isInstance = v: lib.isAttrs v && v ? response;
+
+  # Type of a contract type, with the options `meta`, `interface` and `mkContract`.
+  # A contract type is not a module, for two reasons:
+  # - The consumers and the providers import `interface` into each entry.
+  #   In a module, `meta` is a definition of the option `meta`,
+  #   thus each entry must declare a `meta` option, and contains the `meta` of the contract type.
+  # - A module cannot contain functions such as `mkContract`,
+  #   because the module system does not accept attributes that it does not know.
+  definitionType = lib.types.submodule ./definition-type.nix;
 }
diff --git a/lib/contracts/definition-type.nix b/lib/contracts/definition-type.nix
new file mode 100644
index 000000000000..3f90211ca975
--- /dev/null
+++ b/lib/contracts/definition-type.nix
@@ -0,0 +1,92 @@
+# Module of a contract type: the options of each entry in `contractTypes`.
+{ lib, config, ... }:
+let
+  inherit (lib) mkOption types;
+in
+{
+  options = {
+    meta = mkOption {
+      description = "Information about the contract type and its maintenance.";
+      type = types.submodule {
+        options = {
+          description = mkOption {
+            description = "What the contract type is for.";
+            type = types.str;
+          };
+          maintainers = mkOption {
+            description = "Maintainers of the contract type.";
+            type = types.listOf types.attrs;
+          };
+        };
+      };
+    };
+
+    interface = mkOption {
+      description = "Module with the options `request` and `response`.";
+      type = types.deferredModule;
+    };
+
+    mkContract = mkOption {
+      description = ''
+        Make a submodule type that imports `interface`,
+        and add the attributes in `overrides` to its options.
+
+        `mkContract :: attrs -> optionType`
+
+        **Inputs:**
+
+        `overrides`
+
+        : 1\. For each option of the interface, such as `request`,
+          an attribute set with the attributes to add to each of its options,
+          such as `default` or `readOnly`.
+
+        **Example:**
+
+        ```nix
+        lib.contracts.fileSecrets.mkContract {
+          request.owner = {
+            default = cfg.user;
+            readOnly = true;
+          };
+        }
+        ```
+
+        The result is the same type as:
+
+        ```nix
+        types.submodule {
+          imports = [ lib.contracts.fileSecrets.interface ];
+          options.request = mkOption {
+            type = types.submodule {
+              options.owner = mkOption {
+                default = cfg.user;
+                readOnly = true;
+              };
+            };
+          };
+          config.request = { };
+        }
+        ```
+
+        The empty definition `config.request = { }` lets the user omit `request`,
+        if each option of `request` has a default.
+      '';
+      type = types.functionTo types.optionType;
+      readOnly = true;
+      default =
+        overrides:
+        types.submodule {
+          imports = [ config.interface ];
+          options = lib.mapAttrs (
+            _: options:
+            mkOption {
+              type = types.submodule { options = lib.mapAttrs (_: mkOption) options; };
+            }
+          ) overrides;
+          config = lib.mapAttrs (_: _: { }) overrides;
+        };
+      defaultText = lib.literalMD "a function that makes a submodule type from `interface` and `overrides`";
+    };
+  };
+}
diff --git a/lib/contracts/definitions/default.nix b/lib/contracts/definitions/default.nix
index 271db6dc6db7..55d0f4f4c9d1 100644
--- a/lib/contracts/definitions/default.nix
+++ b/lib/contracts/definitions/default.nix
@@ -1,7 +1,18 @@
 # Contract types that nixpkgs defines.
 # They are in `lib`, so that each module system can use them.
 # Each file has the `meta` and the `interface` of one contract type.
+# `lib.contract.definitionType` checks each contract type, and adds `mkContract`.
 { lib, ... }:
-lib.mapAttrs (_: file: import file { inherit lib; }) {
-  fileSecrets = ./file-secrets.nix;
-}
+lib.mapAttrs
+  (
+    name: file:
+    (lib.modules.mergeDefinitions [ "contracts" name ] lib.contract.definitionType [
+      {
+        file = toString file;
+        value = import file { inherit lib; };
+      }
+    ]).mergedValue
+  )
+  {
+    fileSecrets = ./file-secrets.nix;
+  }
diff --git a/lib/contracts/module.nix b/lib/contracts/module.nix
index 49adc4545ca2..26db3f37f849 100644
--- a/lib/contracts/module.nix
+++ b/lib/contracts/module.nix
@@ -52,6 +52,7 @@ in
         Each contract type has an `interface`: a module with the options
         `request` and `response`.
         Consumers and providers import this module into their submodule types.
+        To make the submodule type of a consumer, use `mkContract`.
 
         The contract types of nixpkgs are in `lib.contracts`.
         To add a contract type to nixpkgs, add a file in `lib/contracts/definitions/`.
@@ -61,36 +62,14 @@ in
 
         1\. Import `lib.contract.module`.
 
-        2\. Set this option to `lib.contracts`, so that the contract types of nixpkgs are available.
+        2\. Add the contract types of `lib.contracts` to this option.
+        Set only the options that a file in `lib/contracts/definitions/` sets, such as `meta` and `interface`,
+        because the other options are read-only.
 
         The NixOS module `nixos/modules/contracts/default.nix` does these two steps.
       '';
       default = { };
-      type = types.attrsOf (
-        types.submodule {
-          options = {
-            meta = mkOption {
-              description = "Information about the contract type and its maintenance.";
-              type = types.submodule {
-                options = {
-                  description = mkOption {
-                    description = "What the contract type is for.";
-                    type = types.str;
-                  };
-                  maintainers = mkOption {
-                    description = "Maintainers of the contract type.";
-                    type = types.listOf types.attrs;
-                  };
-                };
-              };
-            };
-            interface = mkOption {
-              description = "Module with the options `request` and `response`.";
-              type = types.deferredModule;
-            };
-          };
-        }
-      );
+      type = types.attrsOf lib.contract.definitionType;
     };
 
     contracts = mkOption {
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index b37256499f19..7883317c6a27 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -470,6 +470,12 @@ checkConfigOutput '^"c1:x,c2:x"$' config.wantedEntries ./contracts-nested.nix ./
 checkConfigOutput '^112$' config.contracts.sum.results.c1.x.value ./contracts-nested.nix ./contracts-nested-manual.nix
 checkConfigError 'contracts.sum.want.c3.db.primary: no provider. Set .* or `contracts.sum.instances.c3.db.primary`' config.contracts.sum.results.c3.db.primary.value ./contracts-nested.nix ./contracts-nested-manual.nix
 
+# contracts: `mkContract` adds overrides to the options of the interface
+checkConfigOutput '^42$' config.consumer.request.value ./contracts-mkcontract.nix
+checkConfigError 'The option .consumer.request.value. is read-only' config.consumer.request.value ./contracts-mkcontract.nix ./contracts-mkcontract-set-readonly.nix
+checkConfigError 'is not of type .signed integer.' config.consumer.response.value ./contracts-mkcontract.nix ./contracts-mkcontract-wrong-type.nix
+checkConfigOutput '^"0400 me me /run/secret"$' config.secretSummary ./contracts-mkcontract.nix
+
 # contracts: rename a contract type, and send the requests of the old name to the provider of the new name
 checkConfigOutput '^6$' config.contracts.number.results.old.x.value ./contracts-type-rename.nix
 checkConfigOutput '^2$' config.contracts.count.results.new.x.value ./contracts-type-rename.nix
diff --git a/lib/tests/modules/contracts-mkcontract-set-readonly.nix b/lib/tests/modules/contracts-mkcontract-set-readonly.nix
new file mode 100644
index 000000000000..bf8bc2208b55
--- /dev/null
+++ b/lib/tests/modules/contracts-mkcontract-set-readonly.nix
@@ -0,0 +1 @@
+{ consumer.request.value = 1; }
diff --git a/lib/tests/modules/contracts-mkcontract-wrong-type.nix b/lib/tests/modules/contracts-mkcontract-wrong-type.nix
new file mode 100644
index 000000000000..8882c6a4c411
--- /dev/null
+++ b/lib/tests/modules/contracts-mkcontract-wrong-type.nix
@@ -0,0 +1 @@
+{ consumer.response.value = "x"; }
diff --git a/lib/tests/modules/contracts-mkcontract.nix b/lib/tests/modules/contracts-mkcontract.nix
new file mode 100644
index 000000000000..153ee35bbe94
--- /dev/null
+++ b/lib/tests/modules/contracts-mkcontract.nix
@@ -0,0 +1,53 @@
+# `mkContract` adds the overrides to the options of the interface.
+{ lib, config, ... }:
+let
+  inherit (lib) mkOption types;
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
+    consumer = mkOption {
+      default = { };
+      type = config.contractTypes.number.mkContract {
+        request.value = {
+          default = 42;
+          readOnly = true;
+        };
+      };
+    };
+
+    # A contract type from `lib.contracts`.
+    secret = mkOption {
+      default = { };
+      type = lib.contracts.fileSecrets.mkContract {
+        request = {
+          owner.default = "me";
+          group.default = "me";
+        };
+        response.path.default = "/run/secret";
+      };
+    };
+
+    secretSummary = mkOption {
+      type = types.str;
+      default = with config.secret; "${request.mode} ${request.owner} ${request.group} ${response.path}";
+    };
+  };
+
+  config.contractTypes.number = {
+    meta = {
+      description = "A number.";
+      maintainers = [ lib.maintainers.kiara ];
+    };
+    interface.options = {
+      request = intOption;
+      response = intOption;
+    };
+  };
+}
diff --git a/nixos/doc/manual/development/contracts.md b/nixos/doc/manual/development/contracts.md
index 7d5c98f33782..8914e2102406 100644
--- a/nixos/doc/manual/development/contracts.md
+++ b/nixos/doc/manual/development/contracts.md
@@ -41,6 +41,25 @@ Example, a simplified version of the consumer option `services.stash.passwordFil
 }
 ```
 
+The function `mkContract` of a contract type makes the same type from a set of overrides.
+For each option of the interface, such as `request`, give the attributes to add to its options.
+Example, the consumer option from the example before, with `mkContract`:
+
+```nix
+{
+  options.services.stash.passwordFile = lib.mkOption {
+    type = lib.contracts.fileSecrets.mkContract {
+      request.owner = {
+        default = cfg.user;
+        readOnly = true;
+      };
+    };
+  };
+}
+```
+
+`mkContract` also defines each option in the overrides as `{ }`, so that the user can omit `request` if each option of `request` has a default.
+
 The consumer reads the resource from `response`.
 In the example, the path of the secret file is `cfg.passwordFile.response.path`.
 
@@ -130,11 +149,13 @@ To use a different provider, change these two definitions.
 ## Contract types {#contracts-types}
 
 `lib.contracts` contains the contract types of nixpkgs.
-Each contract type has `meta.description`, `meta.maintainers` and an `interface` module.
+Each contract type has `meta.description`, `meta.maintainers`, an `interface` module and the function `mkContract`.
 
 The option [](#opt-contractTypes) contains the contract types that a configuration can use.
 In NixOS, it contains each contract type in `lib.contracts`.
 For each contract type, [](#opt-contracts) has an option with its `meta.description`, and with its `request` and `response` options under `want`.
+The type of a contract type is `lib.contract.definitionType`.
+
 To add a contract type, write its `meta` and `interface` in a new file in `lib/contracts/definitions`, and add that file to `lib/contracts/definitions/default.nix`.
 
 The routing module is `lib.contract.module`.
diff --git a/nixos/modules/contracts/default.nix b/nixos/modules/contracts/default.nix
index 9edba4dc190e..22b4997861b1 100644
--- a/nixos/modules/contracts/default.nix
+++ b/nixos/modules/contracts/default.nix
@@ -4,7 +4,10 @@
 
   meta.doc = ./contracts.md;
 
-  contractTypes = lib.contracts;
+  # `mkContract` is read-only, so set only the options that a definition sets.
+  contractTypes = lib.mapAttrs (_: contractType: {
+    inherit (contractType) meta interface;
+  }) lib.contracts;
 
   inherit (config.contracts) warnings;
 }
