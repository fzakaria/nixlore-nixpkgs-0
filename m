From: "Mutasem-mk4" <140179052+Mutasem-mk4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] nixos/artifacts: fix evaluation error and format tests
Date: Wed, 13 May 2026 02:20:58 +0000
Message-ID: <519619.patch.b3a17e3c94a9@nixpkgs.nixlore.dev>
In-Reply-To: <519619@nixpkgs.nixlore.dev>
References: <519619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519619/commits/b3a17e3c94a9e2cde6bf66c8fb279a82921f0a85
X-GitHub-Login: Mutasem-mk4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../security/artifacts/providers/agenix.nix   | 65 +++++++++++--------
 .../security/artifacts/providers/sops-nix.nix | 65 +++++++++++--------
 nixos/tests/artifacts/dummy-basic.nix         |  2 -
 nixos/tests/artifacts/source-required.nix     | 15 +++--
 nixos/tests/artifacts/store-leak-rejected.nix | 34 ++++++----
 5 files changed, 106 insertions(+), 75 deletions(-)

diff --git a/nixos/modules/security/artifacts/providers/agenix.nix b/nixos/modules/security/artifacts/providers/agenix.nix
index b4f4dbbc5c1b..493d1c4b8630 100644
--- a/nixos/modules/security/artifacts/providers/agenix.nix
+++ b/nixos/modules/security/artifacts/providers/agenix.nix
@@ -1,33 +1,42 @@
-{ config, lib, pkgs, options, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  options,
+  ...
+}:
 
 let
   cfg = config.security.artifacts;
-in {
-  config = lib.mkIf (cfg.enable && cfg.provider == "agenix") (lib.mkMerge [
-    {
-      assertions = [
-        {
-          assertion = options ? age;
-          message = "security.artifacts.provider is set to 'agenix', but the agenix module is not imported.";
-        }
-      ];
+in
+{
+  config = lib.mkIf (cfg.enable && cfg.provider == "agenix") (
+    lib.mkMerge [
+      {
+        assertions = [
+          {
+            assertion = options ? age;
+            message = "security.artifacts.provider is set to 'agenix', but the agenix module is not imported.";
+          }
+        ];
 
-      # Wire the synchronization target to agenix's activation service.
-      systemd.targets.nixos-artifacts-secrets = {
-        after = [ "agenix.service" ];
-        requires = [ "agenix.service" ];
-      };
-    }
-    (lib.optionalAttrs (options ? age) {
-      # Translate the generic nixos-artifacts secret declarations into the
-      # agenix module's native `age.secrets.<name>` options.
-      age.secrets = lib.mapAttrs (name: secret: {
-        file = secret.source;
-        owner = secret.owner;
-        group = secret.group;
-        mode = secret.mode;
-        path = secret.path;
-      }) cfg.secrets;
-    })
-  ]);
+        # Wire the synchronization target to agenix's activation service.
+        systemd.targets.nixos-artifacts-secrets = {
+          after = [ "agenix.service" ];
+          requires = [ "agenix.service" ];
+        };
+      }
+      (lib.optionalAttrs (options ? age) {
+        # Translate the generic nixos-artifacts secret declarations into the
+        # agenix module's native `age.secrets.<name>` options.
+        age.secrets = lib.mapAttrs (name: secret: {
+          file = secret.source;
+          owner = secret.owner;
+          group = secret.group;
+          mode = secret.mode;
+          path = secret.path;
+        }) cfg.secrets;
+      })
+    ]
+  );
 }
diff --git a/nixos/modules/security/artifacts/providers/sops-nix.nix b/nixos/modules/security/artifacts/providers/sops-nix.nix
index 52d0e48ccd00..11fb185416c3 100644
--- a/nixos/modules/security/artifacts/providers/sops-nix.nix
+++ b/nixos/modules/security/artifacts/providers/sops-nix.nix
@@ -1,33 +1,42 @@
-{ config, lib, pkgs, options, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  options,
+  ...
+}:
 
 let
   cfg = config.security.artifacts;
-in {
-  config = lib.mkIf (cfg.enable && cfg.provider == "sops-nix") (lib.mkMerge [
-    {
-      assertions = [
-        {
-          assertion = options ? sops;
-          message = "security.artifacts.provider is set to 'sops-nix', but the sops-nix module is not imported.";
-        }
-      ];
+in
+{
+  config = lib.mkIf (cfg.enable && cfg.provider == "sops-nix") (
+    lib.mkMerge [
+      {
+        assertions = [
+          {
+            assertion = options ? sops;
+            message = "security.artifacts.provider is set to 'sops-nix', but the sops-nix module is not imported.";
+          }
+        ];
 
-      # Wire the synchronization target to sops-nix's activation service.
-      systemd.targets.nixos-artifacts-secrets = {
-        after = [ "sops-nix.service" ];
-        requires = [ "sops-nix.service" ];
-      };
-    }
-    (lib.optionalAttrs (options ? sops) {
-      # Translate the generic nixos-artifacts secret declarations into the
-      # sops-nix module's native `sops.secrets.<name>` options.
-      sops.secrets = lib.mapAttrs (name: secret: {
-        sopsFile = secret.source;
-        owner = secret.owner;
-        group = secret.group;
-        mode = secret.mode;
-        path = secret.path;
-      }) cfg.secrets;
-    })
-  ]);
+        # Wire the synchronization target to sops-nix's activation service.
+        systemd.targets.nixos-artifacts-secrets = {
+          after = [ "sops-nix.service" ];
+          requires = [ "sops-nix.service" ];
+        };
+      }
+      (lib.optionalAttrs (options ? sops) {
+        # Translate the generic nixos-artifacts secret declarations into the
+        # sops-nix module's native `sops.secrets.<name>` options.
+        sops.secrets = lib.mapAttrs (name: secret: {
+          sopsFile = secret.source;
+          owner = secret.owner;
+          group = secret.group;
+          mode = secret.mode;
+          path = secret.path;
+        }) cfg.secrets;
+      })
+    ]
+  );
 }
diff --git a/nixos/tests/artifacts/dummy-basic.nix b/nixos/tests/artifacts/dummy-basic.nix
index 17fa427648ba..770ad84d1ba4 100644
--- a/nixos/tests/artifacts/dummy-basic.nix
+++ b/nixos/tests/artifacts/dummy-basic.nix
@@ -4,8 +4,6 @@ pkgs.testers.nixosTest {
   name = "dummy-basic";
 
   nodes.machine = { ... }: {
-    
-
     security.artifacts.enable = true;
     security.artifacts.provider = "dummy";
     security.artifacts.secrets."test-secret" = {
diff --git a/nixos/tests/artifacts/source-required.nix b/nixos/tests/artifacts/source-required.nix
index 1abc4bbb5b21..79836a5c6822 100644
--- a/nixos/tests/artifacts/source-required.nix
+++ b/nixos/tests/artifacts/source-required.nix
@@ -8,11 +8,16 @@ let
   eval = pkgs.lib.nixosSystem {
     modules = [
       {
-        options.sops.secrets = pkgs.lib.mkOption { type = pkgs.lib.types.attrsOf pkgs.lib.types.anything; default = {}; };
-        security.artifacts.enable = true;
-        security.artifacts.provider = "sops-nix";
-        security.artifacts.secrets."no-source" = {
-          # Deliberately omitting `source` — the assertion must fire
+        options.sops.secrets = pkgs.lib.mkOption {
+          type = pkgs.lib.types.attrsOf pkgs.lib.types.anything;
+          default = { };
+        };
+        config = {
+          security.artifacts.enable = true;
+          security.artifacts.provider = "sops-nix";
+          security.artifacts.secrets."no-source" = {
+            # Deliberately omitting `source` — the assertion must fire
+          };
         };
       }
     ];
diff --git a/nixos/tests/artifacts/store-leak-rejected.nix b/nixos/tests/artifacts/store-leak-rejected.nix
index 6bb9a1595761..f195c1d8b10f 100644
--- a/nixos/tests/artifacts/store-leak-rejected.nix
+++ b/nixos/tests/artifacts/store-leak-rejected.nix
@@ -22,20 +22,30 @@ let
   # Force evaluation of the assertions
   evaluated = builtins.tryEval (builtins.deepSeq eval.config.assertions eval.config.assertions);
 in
-pkgs.runCommand "store-leak-rejected" {} ''
+pkgs.runCommand "store-leak-rejected" { } ''
   # The evaluation should succeed (assertions are data), but the
   # assertion list should contain a failing entry.
-  ${if evaluated.success then
-    let
-      failingAssertions = builtins.filter (a: !a.assertion) evaluated.value;
-    in
-      if failingAssertions == [] then
-        ''echo "ERROR: No assertion fired for store-path secret"; exit 1''
+  ${
+    if evaluated.success then
+      let
+        failingAssertions = builtins.filter (a: !a.assertion) evaluated.value;
+      in
+      if failingAssertions == [ ] then
+        ''
+          echo "ERROR: No assertion fired for store-path secret"
+          exit 1
+        ''
       else
-        ''echo "Store-leak assertion correctly fired: ${(builtins.head failingAssertions).message}"; touch $out''
-  else
-    # If evaluation itself failed, that's also acceptable — the assertion
-    # abort prevented the config from being built.
-    ''echo "Evaluation aborted as expected (store-leak assertion)"; touch $out''
+        ''
+          echo "Store-leak assertion correctly fired: ${(builtins.head failingAssertions).message}"
+          touch $out
+        ''
+    else
+      # If evaluation itself failed, that's also acceptable — the assertion
+      # abort prevented the config from being built.
+      ''
+        echo "Evaluation aborted as expected (store-leak assertion)"
+        touch $out
+      ''
   }
 ''
