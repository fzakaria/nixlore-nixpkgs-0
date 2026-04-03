From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/30] lib/contracts: support contract type renames
Date: Fri, 03 Apr 2026 16:53:45 +0000
Message-ID: <506343.patch.71e95d7f6b0e@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/71e95d7f6b0e3c2cbcba90258be5c5f42b09795c
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A contract type can now get a new name with `lib.mkRenamedOptionModule` in `contracts`, as for other options:

    contracts = { ... }: {
      imports = [ (lib.mkRenamedOptionModule [ "number" ] [ "count" ]) ];
    };

The entries of the old name go to `want` of the new name, and consumers read `results` of the new name.
Consumers of the old name do not change.

The new option `contracts.warnings` contains the warning of `lib.mkRenamedOptionModule`.
The NixOS module sends `contracts.warnings` to `warnings`.
Thus a contract type cannot have the name `warnings`.

The tests also make sure that the old name throws `no provider` when the new name has no provider.
The manual tells how to rename a contract type.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_016rruTfmDuCSj848uMGiiYW
---
 lib/contracts/module.nix                      | 14 ++++
 lib/tests/modules.sh                          |  9 +++
 .../modules/contracts-type-name-warnings.nix  | 19 +++++
 .../contracts-type-rename-no-provider.nix     |  5 ++
 lib/tests/modules/contracts-type-rename.nix   | 70 +++++++++++++++++++
 nixos/doc/manual/development/contracts.md     | 24 +++++++
 nixos/doc/manual/redirects.json               |  3 +
 nixos/modules/contracts/default.nix           |  4 +-
 8 files changed, 147 insertions(+), 1 deletion(-)
 create mode 100644 lib/tests/modules/contracts-type-name-warnings.nix
 create mode 100644 lib/tests/modules/contracts-type-rename-no-provider.nix
 create mode 100644 lib/tests/modules/contracts-type-rename.nix

diff --git a/lib/contracts/module.nix b/lib/contracts/module.nix
index 087105acb1e8..33f82d2221e8 100644
--- a/lib/contracts/module.nix
+++ b/lib/contracts/module.nix
@@ -29,6 +29,19 @@ let
       throw "contracts: a provider `module` must be an option, or a set of options with an attribute at `contract`."
     else
       resolveProvider module.${lib.head path} (lib.tail path);
+
+  # The option `contracts.warnings`.
+  # Thus a contract type cannot have the name `warnings`.
+  warningsModule = {
+    options.warnings = mkOption {
+      description = ''
+        Warnings from the aliases in `contracts`, for example from `lib.mkRenamedOptionModule`.
+        In NixOS, these warnings go to the option `warnings`.
+      '';
+      type = types.listOf types.str;
+      default = [ ];
+    };
+  };
 in
 {
   options = {
@@ -92,6 +105,7 @@ in
       '';
       default = { };
       type = types.submodule {
+        imports = [ warningsModule ];
         options = lib.mapAttrs (
           contractName: contractType:
           mkOption {
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 546a31575785..3daaa581ab1b 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -450,6 +450,15 @@ STRICT_EVAL=1 checkConfigOutput '^\["services","two","numbers"\]$' config.contra
 STRICT_EVAL=1 checkConfigOutput '^\["services","four","number"\]$' config.contracts.number.providers.four.loc ./contracts-provider-path.nix
 checkConfigError 'a provider `module` must be an option' config.contracts.number.providers.wrong.loc ./contracts-provider-path.nix ./contracts-provider-path-wrong.nix
 
+# contracts: rename a contract type, and send the requests of the old name to the provider of the new name
+checkConfigOutput '^6$' config.contracts.number.results.old.value ./contracts-type-rename.nix
+checkConfigOutput '^2$' config.contracts.count.results.new.value ./contracts-type-rename.nix
+checkConfigOutput '^"new,old"$' config.wantedNames ./contracts-type-rename.nix
+STRICT_EVAL=1 checkConfigOutput '^\["The option .number. defined in [^"]*contracts-type-rename.nix. has been renamed to .count.\."\]$' config.contracts.warnings ./contracts-type-rename.nix
+checkConfigError 'contracts.count.want.old: no provider' config.contracts.number.results.old.value ./contracts-type-rename.nix ./contracts-type-rename-no-provider.nix
+# contracts: a contract type cannot have the name `warnings`
+checkConfigError 'The option .contracts.warnings. in .* is already declared in' config.contracts.warnings ./contracts-type-name-warnings.nix
+
 # submoduleWith
 
 ## specialArgs should work
diff --git a/lib/tests/modules/contracts-type-name-warnings.nix b/lib/tests/modules/contracts-type-name-warnings.nix
new file mode 100644
index 000000000000..9b8ff2db9707
--- /dev/null
+++ b/lib/tests/modules/contracts-type-name-warnings.nix
@@ -0,0 +1,19 @@
+# A contract type with the name `warnings`, which `contracts.warnings` reserves.
+{ lib, ... }:
+let
+  intOption = lib.mkOption { type = lib.types.int; };
+in
+{
+  imports = [ lib.contract.module ];
+
+  contractTypes.warnings = {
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
diff --git a/lib/tests/modules/contracts-type-rename-no-provider.nix b/lib/tests/modules/contracts-type-rename-no-provider.nix
new file mode 100644
index 000000000000..86f289d96396
--- /dev/null
+++ b/lib/tests/modules/contracts-type-rename-no-provider.nix
@@ -0,0 +1,5 @@
+# `contracts-type-rename.nix` without a provider for the new name.
+{ lib, ... }:
+{
+  contracts.count.defaultProvider = lib.mkForce null;
+}
diff --git a/lib/tests/modules/contracts-type-rename.nix b/lib/tests/modules/contracts-type-rename.nix
new file mode 100644
index 000000000000..d02be220f314
--- /dev/null
+++ b/lib/tests/modules/contracts-type-rename.nix
@@ -0,0 +1,70 @@
+# The contract type `number` is renamed to `count`.
+# A consumer of `number` still works, and the provider of `count` fulfills its request.
+{
+  lib,
+  config,
+  options,
+  ...
+}:
+let
+  inherit (lib) mkOption types;
+  inherit (config.contracts) count;
+  intOption = mkOption {
+    type = types.submodule {
+      options.value = mkOption { type = types.int; };
+    };
+  };
+
+  # The module that renames `number` to `count`.
+  rename = {
+    contracts =
+      { ... }:
+      {
+        imports = [ (lib.mkRenamedOptionModule [ "number" ] [ "count" ]) ];
+      };
+  };
+in
+{
+  imports = [
+    lib.contract.module
+    rename
+  ];
+
+  options = {
+    # The provider: adds 1 to each request.
+    services.increment = mkOption {
+      type = types.raw;
+      default = lib.mapAttrs (_: entry: {
+        response.value = entry.request.value + 1;
+      }) count.providerRequests.increment;
+    };
+
+    wantedNames = mkOption {
+      type = types.str;
+      default = lib.concatStringsSep "," (lib.attrNames count.want);
+    };
+  };
+
+  config = {
+    contractTypes.count = {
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
+    # A consumer of the old name, and a consumer of the new name.
+    contracts.number.want.old.request.value = 5;
+    contracts.count.want.new.request.value = 1;
+
+    contracts.count.providers.increment = {
+      module = options.services.increment;
+      contract = [ ];
+    };
+    contracts.count.defaultProvider = config.contracts.count.providers.increment;
+  };
+}
diff --git a/nixos/doc/manual/development/contracts.md b/nixos/doc/manual/development/contracts.md
index 7075efe945c6..59a9e34be4de 100644
--- a/nixos/doc/manual/development/contracts.md
+++ b/nixos/doc/manual/development/contracts.md
@@ -228,3 +228,27 @@ To send one entry to a different provider, set `instances.<name>` to that provid
 
 To connect one entry manually, as in [](#contracts-connect), set `instances.<name>` to `null`.
 Then no provider gets the request of that entry from `providerRequests`, and `results.<name>` is not available.
+
+## Rename a contract type {#contracts-rename-type}
+
+To rename a contract type, add `lib.mkRenamedOptionModule` to [](#opt-contracts).
+For example, to rename the contract type `oldContract` to `newContract`:
+
+```nix
+{
+  contracts =
+    { ... }:
+    {
+      imports = [ (lib.mkRenamedOptionModule [ "oldContract" ] [ "newContract" ]) ];
+    };
+}
+```
+
+The paths are relative to `contracts`.
+Use a function, because the module system reads an attribute set in `contracts` as values of its options, and not as a module with `imports`.
+Consumers of `oldContract` do not change: their entries in `want` go to `newContract`, and they read `results` of `newContract`.
+When a consumer sets the old name, the warning goes to `contracts.warnings`.
+In NixOS, these warnings go to the option `warnings`.
+
+In nixpkgs, rename the contract type in `lib/contracts/definitions/`, and add the module to `nixos/modules/contracts/default.nix`.
+`lib.contracts` does not keep the old name, thus a module that uses `lib.contracts.oldContract` must change to `lib.contracts.newContract`.
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 9e459c41bfa8..9cdb5371542d 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -376,6 +376,9 @@
   "contracts-routing": [
     "index.html#contracts-routing"
   ],
+  "contracts-rename-type": [
+    "index.html#contracts-rename-type"
+  ],
   "module-contracts": [
     "index.html#module-contracts"
   ],
diff --git a/nixos/modules/contracts/default.nix b/nixos/modules/contracts/default.nix
index ff51fcec943e..9edba4dc190e 100644
--- a/nixos/modules/contracts/default.nix
+++ b/nixos/modules/contracts/default.nix
@@ -1,8 +1,10 @@
-{ lib, ... }:
+{ lib, config, ... }:
 {
   imports = [ lib.contract.module ];
 
   meta.doc = ./contracts.md;
 
   contractTypes = lib.contracts;
+
+  inherit (config.contracts) warnings;
 }
