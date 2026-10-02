From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] nixos/doc: add contracts chapter
Date: Fri, 02 Oct 2026 15:53:47 +0000
Message-ID: <569488.patch.7a689b65a86a@nixpkgs.nixlore.dev>
In-Reply-To: <569488@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488/commits/7a689b65a86ae2d3e04f17ebb8d293732ba23197
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a chapter about contracts to the development part of the manual.
The chapter tells about the file secrets contract, how consumers and providers use its interface, and how a user connects them.
---
 nixos/doc/manual/development/contracts.md | 196 ++++++++++++++++++++++
 nixos/doc/manual/nav.json                 |   4 +
 nixos/doc/manual/redirects.json           |  21 +++
 3 files changed, 221 insertions(+)
 create mode 100644 nixos/doc/manual/development/contracts.md

diff --git a/nixos/doc/manual/development/contracts.md b/nixos/doc/manual/development/contracts.md
new file mode 100644
index 000000000000..a2b1812bc304
--- /dev/null
+++ b/nixos/doc/manual/development/contracts.md
@@ -0,0 +1,196 @@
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
+This chapter shows how to give a secret to a service through a contract.
+The service `services.stash` needs its login password in a file that only its user can read.
+In tests, the provider `testing.hardcoded-secret` writes such a file.
+The contract type between them is the file secrets contract `lib.contracts.fileSecrets`.
+
+The procedure has three steps:
+
+1. Declare an option in the consumer.
+2. Declare an option in the provider.
+3. Connect the consumer option to the provider option.
+
+For the `request` and `response` options of a contract type and the behavior of a provider, refer to the options of the provider, for example [](#opt-testing.hardcoded-secret.fileSecrets).
+
+## Declare the consumer option {#contracts-consumers}
+
+The consumer must send its request values to a provider, then gets the response from it in return.
+To capture these values, the consumer declares an option with a submodule type that imports the interface module.
+
+Going by our `fileSecrets` example, the consumer knows which user must own a secret file.
+Thus, it sets its `owner` in the request, so the person who configures the system does not have to.
+With option declaration merging, the consumer can add a `default` to the option `request.owner` of the interface.
+It can also make the option `readOnly`, so that a definition elsewhere cannot change the owner.
+
+The consumer reads the resource from `response`.
+Here, the module gives the path of the secret file to its option `passwordFile`.
+
+Example, from the option `services.stash.passwordSecret`:
+
+```nix
+{ config, lib, ... }:
+let
+  cfg = config.services.stash;
+in
+{
+  options.services.stash.passwordSecret = lib.mkOption {
+    type = lib.types.submodule {
+      imports = [ lib.contracts.fileSecrets.interface ];
+      options.request = lib.mkOption {
+        type = lib.types.submodule {
+          options.owner = lib.mkOption {
+            default = cfg.user;
+            readOnly = true;
+          };
+        };
+      };
+    };
+  };
+
+  config.services.stash.passwordFile = cfg.passwordSecret.response.path;
+}
+```
+
+## Declare the provider option {#contracts-providers}
+
+A provider declares an attribute set of submodules that import the same interface module.
+Thus, each consumer can get its own response from the provider, in its own entry.
+
+The provider sets a `default` for each option in `response`, like how consumers set `default` in `request`.
+It can use info from `request` in its `response`, as well as to make the resource.
+Here, the provider writes each secret to a file with the name of its entry, in the directory `testing.hardcoded-secret.directory`.
+
+Example, the option for hard-coded secrets stored in a file, for use in tests:
+
+```nix
+{ config, lib, ... }:
+let
+  cfg = config.testing.hardcoded-secret;
+in
+{
+  options.testing.hardcoded-secret.fileSecrets = lib.mkOption {
+    type = lib.types.attrsOf (
+      lib.types.submodule (
+        { name, ... }:
+        {
+          imports = [ lib.contracts.fileSecrets.interface ];
+          options.response = lib.mkOption {
+            type = lib.types.submodule {
+              options.path = lib.mkOption {
+                default = "${cfg.directory}/${name}";
+              };
+            };
+          };
+        }
+      )
+    );
+  };
+  # make the resource (here, file-based secrets) using the `request`s
+  # config.systemd.services = mapAttrs' (k: { request, ... }: ...) cfg.fileSecrets;
+}
+```
+
+### Add options specific to the provider {#contracts-provider-options}
+
+A provider can need values that are not in the contract.
+For example, `testing.hardcoded-secret` must know the content of the secret.
+The contract does not have an option for the content, as other providers may generate it instead.
+
+Declare such options in `providerOptions`:
+
+```nix
+{
+  options.testing.hardcoded-secret.fileSecrets = lib.mkOption {
+    type = lib.types.attrsOf (
+      lib.types.submodule {
+        imports = [ lib.contracts.fileSecrets.interface ];
+        options.providerOptions = lib.mkOption {
+          type = lib.types.submodule {
+            options.content = lib.mkOption {
+              type = lib.types.str;
+            };
+          };
+        };
+      }
+    );
+  };
+}
+```
+
+## Connect the consumer to the provider {#contracts-connect}
+
+Connect the consumer option to an entry of the provider option to use it.
+Give the `request` of the consumer to the provider entry, and give the `response` of the provider entry to the consumer.
+You select the name of the entry, here `stash-password`.
+
+Example, with the consumer and the provider from the steps before:
+
+```nix
+{ config, ... }:
+{
+  services.stash.passwordSecret.response =
+    config.testing.hardcoded-secret.fileSecrets."stash-password".response;
+
+  testing.hardcoded-secret.fileSecrets."stash-password" = {
+    request = config.services.stash.passwordSecret.request;
+    providerOptions.content = "MyPassword";
+  };
+}
+```
+
+## Connect a second consumer {#contracts-second-consumer}
+
+Each consumer option gets its own entry in the provider option.
+For example, `services.stash.jwtSecretKeySecret` is a second consumer option of the file secrets contract.
+To connect it, add a second entry with a different name:
+
+```nix
+{ config, ... }:
+{
+  services.stash.jwtSecretKeySecret.response =
+    config.testing.hardcoded-secret.fileSecrets."stash-jwt".response;
+
+  testing.hardcoded-secret.fileSecrets."stash-jwt" = {
+    request = config.services.stash.jwtSecretKeySecret.request;
+    providerOptions.content = "MyJwtSecretKey";
+  };
+}
+```
+
+The provider writes each secret to its own file, with the permissions from its own request.
+
+## Use a different provider {#contracts-change-provider}
+
+The consumer does not depend on one specific provider.
+To use a different provider of the same contract type, change only the two definitions that connect them:
+
+- Replace the option path of the provider, here `testing.hardcoded-secret.fileSecrets`.
+- Replace `providerOptions` with the options of the new provider.
+
+The consumer option and the definition of `request` stay the same.
+
+For example, if a provider `services.example-secrets` declares its entries in `services.example-secrets.fileSecrets`, and has an option `providerOptions.key` for the name of the secret in its store:
+
+```nix
+{ config, ... }:
+{
+  services.stash.passwordSecret.response =
+    config.services.example-secrets.fileSecrets."stash-password".response;
+
+  services.example-secrets.fileSecrets."stash-password" = {
+    request = config.services.stash.passwordSecret.request;
+    providerOptions.key = "stash/password";
+  };
+}
+```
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
index 43b151b88bbe..a5837b27165a 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -382,6 +382,27 @@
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
+  "contracts-provider-options": [
+    "index.html#contracts-provider-options"
+  ],
+  "contracts-second-consumer": [
+    "index.html#contracts-second-consumer"
+  ],
+  "contracts-change-provider": [
+    "index.html#contracts-change-provider"
+  ],
   "modular-service-composition": [
     "index.html#modular-service-composition"
   ],
