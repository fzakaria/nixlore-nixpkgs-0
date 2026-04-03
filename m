From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/30] nixos/doc: describe contracts across nodes
Date: Fri, 03 Apr 2026 16:53:57 +0000
Message-ID: <506343.patch.5f50962ed16b@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/5f50962ed16be37ddc9561354b34926af2a13a9c
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Each NixOS node has its own `contracts`. Tell how to connect a consumer on one node to a provider on a different node: the provider node gets the `requests` of the consumer node in `want`, and the consumer node uses the default provider of the provider node as its default provider. The consumer module and the provider module do not change.

Add a test in `lib/tests/modules.sh` that connects two module evaluations in this way.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_016rruTfmDuCSj848uMGiiYW
---
 lib/tests/modules.sh                       |  5 ++
 lib/tests/modules/contracts-cross-node.nix | 80 ++++++++++++++++++++++
 nixos/doc/manual/development/contracts.md  | 30 ++++++++
 nixos/doc/manual/redirects.json            |  3 +
 4 files changed, 118 insertions(+)
 create mode 100644 lib/tests/modules/contracts-cross-node.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 6c80b1bb9770..86f44fa46c0e 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -492,6 +492,11 @@ checkConfigError 'defaultProviderName. is not of type .null or value "urlbuilder
 checkConfigError 'is not of type .signed integer.' config.contracts.number.results.app.x.value ./contracts-mkprovidertype.nix ./contracts-mkprovidertype-wrong-request.nix
 checkConfigError "set .fulfill. or .fulfill'., not the two" config.both.x.request.value ./contracts-mkprovidertype.nix ./contracts-mkprovidertype-two-fulfill.nix
 
+# contracts: connect a consumer and a provider in two different evaluations
+checkConfigOutput '^6$' config.consumerValue ./contracts-cross-node.nix
+checkConfigOutput '^"consumer-value"$' config.providerEntries ./contracts-cross-node.nix
+checkConfigError 'contracts.number.want.consumer-value: no provider' config.consumerOnlyValue ./contracts-cross-node.nix
+
 # contracts: a consumer can set an alias from `requestAliases`, and the provider does not get the alias
 checkConfigOutput '^6$' config.contracts.number.results.app.x.value ./contracts-request-alias.nix
 checkConfigOutput '^7$' config.consumer.request.value ./contracts-request-alias.nix
diff --git a/lib/tests/modules/contracts-cross-node.nix b/lib/tests/modules/contracts-cross-node.nix
new file mode 100644
index 000000000000..38d76d439686
--- /dev/null
+++ b/lib/tests/modules/contracts-cross-node.nix
@@ -0,0 +1,80 @@
+# Contracts across two module evaluations, for example two NixOS nodes.
+#
+# The two nodes have no shared `config.contracts`:
+# - The provider node gets the `requests` of the consumer node in `want`.
+# - The consumer node has the default provider of the provider node
+#   as its default provider.
+# The consumer module and the provider module do not change.
+{ lib, ... }:
+let
+  inherit (lib) mkOption types;
+
+  numberContract = {
+    imports = [ lib.contract.module ];
+    contractTypes.number = {
+      meta = {
+        description = "A number that the provider changes.";
+        maintainers = [ lib.maintainers.kiara ];
+      };
+      interface = {
+        options.request = mkOption {
+          type = types.submodule { options.value = mkOption { type = types.int; }; };
+        };
+        options.response = mkOption {
+          type = types.submodule { options.value = mkOption { type = types.int; }; };
+        };
+      };
+    };
+  };
+
+  consumerModule =
+    { config, ... }:
+    {
+      options.consumer.value = mkOption {
+        type = types.int;
+        default = config.contracts.number.results.consumer-value.value;
+      };
+      config.contracts.number.want.consumer-value.request.value = 5;
+    };
+
+  providerModule =
+    { config, options, ... }:
+    {
+      options.increment = mkOption {
+        type = types.raw;
+        default = lib.mapAttrs (_: entry: {
+          response.value = entry.request.value + 1;
+        }) config.contracts.number.providerRequests.increment;
+      };
+      config.contracts.number = {
+        providers.increment = {
+          module = options.increment;
+          contract = [ ];
+        };
+        defaultProvider = config.contracts.number.providers.increment;
+      };
+    };
+
+  evalNode = modules: (lib.evalModules { modules = [ numberContract ] ++ modules; }).config;
+
+  providerNode = evalNode [
+    providerModule
+    { contracts.number.want = consumerNode.contracts.number.requests; }
+  ];
+
+  consumerNode = evalNode [
+    consumerModule
+    { contracts.number.defaultProvider = providerNode.contracts.number.defaultProvider; }
+  ];
+
+  consumerOnlyNode = evalNode [ consumerModule ];
+in
+{
+  options = {
+    consumerValue = mkOption { default = consumerNode.consumer.value; };
+    providerEntries = mkOption {
+      default = lib.concatStringsSep "," (lib.attrNames providerNode.increment);
+    };
+    consumerOnlyValue = mkOption { default = consumerOnlyNode.consumer.value; };
+  };
+}
diff --git a/nixos/doc/manual/development/contracts.md b/nixos/doc/manual/development/contracts.md
index c65084ddf0ab..eb9b14059938 100644
--- a/nixos/doc/manual/development/contracts.md
+++ b/nixos/doc/manual/development/contracts.md
@@ -356,6 +356,36 @@ in
 The module system evaluates options lazily, thus the order of the modules has no effect.
 If a response depends on itself, the evaluation fails with infinite recursion.
 
+## Connect nodes {#contracts-cross-node}
+
+Each NixOS node has its own [](#opt-contracts).
+If the consumer and the provider are on different nodes, connect the two nodes:
+
+- On the provider node, set `want` to the `requests` of the consumer node.
+- On the consumer node, set `defaultProvider` to the `defaultProvider` of the provider node.
+
+The consumer module and the provider module do not change.
+The response must be correct on the consumer node.
+For example, a URL can be correct, but the path of a file on the provider node is not.
+
+In a NixOS test, the module argument `nodes` contains the configuration of each node:
+
+```nix
+{
+  nodes.provider =
+    { nodes, ... }:
+    {
+      contracts.myContract.want = nodes.consumer.contracts.myContract.requests;
+    };
+
+  nodes.consumer =
+    { nodes, ... }:
+    {
+      contracts.myContract.defaultProvider = nodes.provider.contracts.myContract.defaultProvider;
+    };
+}
+```
+
 ## Rename a request option {#contracts-rename-request}
 
 To rename an option of `request`, add a module with an alias to `requestAliases` of the contract type.
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index b71e220fddd8..5bac3258bb75 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -379,6 +379,9 @@
   "contracts-chaining": [
     "index.html#contracts-chaining"
   ],
+  "contracts-cross-node": [
+    "index.html#contracts-cross-node"
+  ],
   "contracts-rename-request": [
     "index.html#contracts-rename-request"
   ],
