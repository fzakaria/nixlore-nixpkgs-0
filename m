From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/30] nixos/doc: add contracts chapter
Date: Fri, 03 Apr 2026 16:53:38 +0000
Message-ID: <506343.patch.b19709a1e039@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/b19709a1e039c91f61ef7edc3568b3ae1429d29e
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a chapter about contracts to the development part of the manual. The chapter tells about the file secrets contract, how consumers and providers use its interface, and how a user connects them.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_016rruTfmDuCSj848uMGiiYW
---
 nixos/doc/manual/development/contracts.md | 110 ++++++++++++++++++++++
 nixos/doc/manual/nav.json                 |   4 +
 nixos/doc/manual/redirects.json           |  12 +++
 3 files changed, 126 insertions(+)
 create mode 100644 nixos/doc/manual/development/contracts.md

diff --git a/nixos/doc/manual/development/contracts.md b/nixos/doc/manual/development/contracts.md
new file mode 100644
index 000000000000..7243e3e79fae
--- /dev/null
+++ b/nixos/doc/manual/development/contracts.md
@@ -0,0 +1,110 @@
+# Contracts {#contracts}
+
+A contract is an interface between a *consumer* and a *provider* of a resource.
+The consumer tells what it needs in a `request`.
+The provider supplies the resource and tells the consumer about it in a `response`.
+
+Each contract type has an interface module that declares the options `request` and `response`.
+The consumer and the provider import the same interface module.
+Thus, a consumer can use each provider of the contract type, and does not depend on one specific provider.
+
+Status: experimental. The interfaces can change.
+
+This chapter describes how contracts work in general.
+The examples use the file secrets contract type `lib.contracts.fileSecrets`, its consumer `services.stash` and its test provider `testing.hardcoded-secret`.
+For the `request` and `response` options of a contract type and the behavior of a provider, refer to the options of the provider, for example [](#opt-testing.hardcoded-secret.fileSecrets).
+
+## Consumers {#contracts-consumers}
+
+A consumer declares an option with a submodule type that imports the interface module.
+With option declaration merging, the consumer can add a `default` to an option of the interface, or make it `readOnly`.
+
+Example, a simplified version of the consumer option `services.stash.passwordFile`:
+
+```nix
+{
+  options.services.stash.passwordFile = lib.mkOption {
+    type = lib.types.submodule {
+      imports = [ lib.contracts.fileSecrets.interface ];
+      options.request = lib.mkOption {
+        default = { };
+        type = lib.types.submodule {
+          options.owner = lib.mkOption {
+            default = cfg.user;
+            readOnly = true;
+          };
+        };
+      };
+    };
+  };
+}
+```
+
+The consumer reads the resource from `response`.
+In the example, the path of the secret file is `cfg.passwordFile.response.path`.
+
+A consumer can also accept a value without a contract, with `types.oneOf`.
+For example, `services.stash.passwordFile` also accepts a plain path, with `types.oneOf [ types.path contractType ]`.
+
+## Providers {#contracts-providers}
+
+A provider declares an attribute set of submodules that import the same interface module.
+The provider sets a `default` for each option in `response`, and uses the options in `request` to make the resource.
+
+Options that are specific to the provider go in `providerOptions`.
+Do not add other options at the top level of an entry. That level is for the contract.
+The contract type declares the options at the top level, and a new version of the contract type can add an option there.
+The contract type and the providers do not agree on the names of the provider options.
+If a provider declares an option at the top level, a new option of the contract type can have the same name, and the two declarations then conflict.
+In `providerOptions`, an option of the provider cannot conflict with an option of the contract type.
+`request` and `response` are not in a namespace, because the contract type declares them.
+
+Example, a simplified version of the provider option `testing.hardcoded-secret.fileSecrets`:
+
+```nix
+{
+  options.testing.hardcoded-secret.fileSecrets = lib.mkOption {
+    type = lib.types.attrsOf (
+      lib.types.submodule (
+        { name, ... }:
+        {
+          imports = [ lib.contracts.fileSecrets.interface ];
+          options.response = lib.mkOption {
+            default = { };
+            type = lib.types.submodule {
+              options.path = lib.mkOption { default = "${cfg.directory}/${name}"; };
+            };
+          };
+          options.providerOptions = lib.mkOption {
+            default = { };
+            type = lib.types.submodule {
+              options.content = lib.mkOption { type = lib.types.str; };
+            };
+          };
+        }
+      )
+    );
+  };
+}
+```
+
+## Connect a consumer to a provider {#contracts-connect}
+
+The user connects each consumer option to a provider entry.
+The user sets the `request` of the provider entry from the consumer, and the `response` of the consumer from the provider entry.
+Example, with the consumer and the provider from the examples before:
+
+```nix
+{ config, ... }:
+{
+  services.stash.passwordFile.response =
+    config.testing.hardcoded-secret.fileSecrets.stash-password.response;
+
+  testing.hardcoded-secret.fileSecrets.stash-password = {
+    request = config.services.stash.passwordFile.request;
+    providerOptions.content = "MyPassword";
+  };
+}
+```
+
+To use a different provider, change these two definitions.
diff --git a/nixos/doc/manual/nav.json b/nixos/doc/manual/nav.json
index d956c6028d5a..fbefab338c07 100644
--- a/nixos/doc/manual/nav.json
+++ b/nixos/doc/manual/nav.json
@@ -461,6 +461,10 @@
         {
           "id": "modular-services",
           "file": "development/modular-services.md"
+        },
+        {
+          "id": "contracts",
+          "file": "development/contracts.md"
         }
       ]
     },
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index eddf3ace6215..412c4408dff2 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -358,6 +358,18 @@
   "book-nixos-manual": [
     "index.html#book-nixos-manual"
   ],
+  "contracts": [
+    "index.html#contracts"
+  ],
+  "contracts-consumers": [
+    "index.html#contracts-consumers"
+  ],
+  "contracts-providers": [
+    "index.html#contracts-providers"
+  ],
+  "contracts-connect": [
+    "index.html#contracts-connect"
+  ],
   "modular-service-composition": [
     "index.html#modular-service-composition"
   ],
