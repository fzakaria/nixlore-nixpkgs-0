From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/16] contracts: init underlying module
Date: Sun, 10 Aug 2025 13:48:02 +0000
Message-ID: <432529.patch.03c4221c4808@nixpkgs.nixlore.dev>
In-Reply-To: <432529@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529/commits/03c4221c480870f650bf84a765be5fe98e58075a
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- build manual: `(cd nixos/; nix-build release.nix -A manual.x86_64-linux)`
---
 nixos/modules/contracts/default.nix | 152 ++++++++++++++++++++++++++++
 nixos/modules/module-list.nix       |   1 +
 2 files changed, 153 insertions(+)
 create mode 100644 nixos/modules/contracts/default.nix

diff --git a/nixos/modules/contracts/default.nix b/nixos/modules/contracts/default.nix
new file mode 100644
index 000000000000..69d1c4a7def2
--- /dev/null
+++ b/nixos/modules/contracts/default.nix
@@ -0,0 +1,152 @@
+{ lib, ... }:
+let
+  inherit (lib) mkOption;
+  inherit (lib.types)
+    lazyAttrsOf
+    submodule
+    listOf
+    str
+    deferredModule
+    optionType
+    ;
+in
+{
+  options.contracts = mkOption {
+    description = ''
+      Base option for a contract.
+
+      To create a new contract, add an instance of `config.contracts.<name>`
+      and define the `meta`, `input` and `output` options.
+      The `consumer` and `provider` options will then be set up automatically
+      and contain respectively the type of a consumer and provider
+      of this new contract.
+
+      To use the `<name>` contract, declare an option with either the
+      `config.contracts.<name>.consumer` or `config.contracts.<name>.provider`
+      type.
+    '';
+    type = lazyAttrsOf (
+      submodule (interface: {
+        options = {
+          meta = mkOption {
+            description = ''
+              Useful information about the contract and its maintenance.
+            '';
+            type = submodule {
+              options = {
+                maintainers = mkOption {
+                  description = ''
+                    Maintainers of the contract.
+                  '';
+                  type = listOf str;
+                };
+                description = mkOption {
+                  description = ''
+                    Description of the contract.
+                  '';
+                  type = str;
+                };
+              };
+            };
+          };
+          input = mkOption {
+            description = ''
+              Input type of a contract.
+            '';
+            type = deferredModule;
+          };
+          output = mkOption {
+            description = ''
+              Output type of a contract.
+            '';
+            type = deferredModule;
+          };
+          consumer = mkOption {
+            description = ''
+              Consumer type for a contract.
+
+              This option is set up automatically.
+              Define instead the `input` and `output` options.
+            '';
+            type = optionType;
+            readOnly = true;
+            defaultText = lib.literalExpression ''
+              submodule (consumer: {
+                options = {
+                  provider = mkOption {
+                    type = interface.config.provider;
+                  };
+                  input = mkOption {
+                    type = submodule interface.config.input;
+                  };
+                  output = mkOption {
+                    type = submodule interface.config.output;
+                    readOnly = true;
+                    default = consumer.config.provider.output;
+                  };
+                };
+              })
+            '';
+            default = submodule (consumer: {
+              options = {
+                provider = mkOption {
+                  type = interface.config.provider;
+                };
+                input = mkOption {
+                  type = submodule interface.config.input;
+                };
+                output = mkOption {
+                  type = submodule interface.config.output;
+                  readOnly = true;
+                  default = consumer.config.provider.output;
+                };
+              };
+            });
+          };
+          provider = mkOption {
+            description = ''
+              Provider type for a contract.
+
+              This option is set up automatically.
+              Define instead the `input` and `output` options.
+            '';
+            type = optionType;
+            readOnly = true;
+            defaultText = lib.literalExpression ''
+              submodule (provider: {
+                options = {
+                  consumer = mkOption {
+                    type = interface.config.consumer;
+                  };
+                  input = mkOption {
+                    type = submodule interface.config.input;
+                    readOnly = true;
+                    default = provider.config.consumer.input;
+                  };
+                  output = mkOption {
+                    type = submodule interface.config.output;
+                  };
+                };
+              }
+            '';
+            default = submodule (provider: {
+              options = {
+                consumer = mkOption {
+                  type = interface.config.consumer;
+                };
+                input = mkOption {
+                  type = submodule interface.config.input;
+                  readOnly = true;
+                  default = provider.config.consumer.input;
+                };
+                output = mkOption {
+                  type = submodule interface.config.output;
+                };
+              };
+            });
+          };
+        };
+      })
+    );
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f0beafd77364..ccb720078b83 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -48,6 +48,7 @@
   ./config/xdg/sounds.nix
   ./config/xdg/terminal-exec.nix
   ./config/zram.nix
+  ./contracts/default.nix
   ./hardware/acpilight.nix
   ./hardware/all-firmware.nix
   ./hardware/all-hardware.nix
