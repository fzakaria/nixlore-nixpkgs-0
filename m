From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/scx: remove module
Date: Tue, 03 Nov 2026 20:17:53 +0000
Message-ID: <582812.patch.8692e29ce85c@nixpkgs.nixlore.dev>
In-Reply-To: <582812@nixpkgs.nixlore.dev>
References: <582812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582812/commits/8692e29ce85c8759dea606fc6f6f73deb4f1b2ab
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ask users to migrate it to scx-loader instead.
Migrate tests as well.

(Note: scx_chaos and scx_rlfifo are experimental schedulers in scx not supported by the scx_loader daemon, while scx_mlfq is supported and has been added).

Assisted-by: Antigravity (Gemini 3.8 Flash)
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 -
 nixos/modules/rename.nix                      |   1 +
 .../services/scheduling/scx-loader.nix        |   4 -
 nixos/modules/services/scheduling/scx.nix     | 107 ------------------
 nixos/tests/all-tests.nix                     |   3 +-
 nixos/tests/scx-loader.nix                    |  63 +++++++++++
 nixos/tests/scx/default.nix                   |  60 ----------
 nixos/tests/scx/loader.nix                    |  20 ----
 pkgs/os-specific/linux/scx/scx_rustscheds.nix |   2 +-
 10 files changed, 68 insertions(+), 195 deletions(-)
 delete mode 100644 nixos/modules/services/scheduling/scx.nix
 create mode 100644 nixos/tests/scx-loader.nix
 delete mode 100644 nixos/tests/scx/default.nix
 delete mode 100644 nixos/tests/scx/loader.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index ebcd669f6491..3dbd47b7a893 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -503,6 +503,8 @@
 
 - `services.minio` has been removed because the `minio` package was abandoned upstream and therefore dropped from nixpkgs.
 
+- The `services.scx` module has been removed. Please migrate to [`services.scx-loader`](#opt-services.scx-loader.enable) instead.
+
 - `hydra` has been updated to the Rust queue runner/evaluator:
   - `services.hydra.dbi` was replaced by [services.hydra.dbUrl](#opt-services.hydra.dbUrl), which takes a `postgres://` URL instead of a DBI string.
   - `services.hydra.buildMachinesFiles` was removed. The queue runner no longer connects to build machines over SSH. Instead each build machine (including the Hydra host itself, if it should build) must enable [services.hydra-builder](#opt-services.hydra-builder.enable) and point it at [services.hydra.queueRunner.grpc](#opt-services.hydra.queueRunner.grpc.port).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e2edab7ec4b3..d2a2044b89a6 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1553,7 +1553,6 @@
   ./services/scheduling/gocron.nix
   ./services/scheduling/prefect.nix
   ./services/scheduling/scx-loader.nix
-  ./services/scheduling/scx.nix
   ./services/search/elasticsearch-curator.nix
   ./services/search/elasticsearch.nix
   ./services/search/hound.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 031e260c057d..76c73db06d99 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -604,6 +604,7 @@ in
     (mkRemovedOptionModule [ "services" "castopod" ] ''
       services.castopod has been removed together with pkgs.castopod.
     '')
+    (mkRemovedOptionModule [ "services" "scx" ] "Please migrate to services.scx-loader instead.")
     # Do NOT add any option renames here, see top of the file
   ];
 }
diff --git a/nixos/modules/services/scheduling/scx-loader.nix b/nixos/modules/services/scheduling/scx-loader.nix
index 55f9bb7bd065..7a64b39ed4ef 100644
--- a/nixos/modules/services/scheduling/scx-loader.nix
+++ b/nixos/modules/services/scheduling/scx-loader.nix
@@ -62,10 +62,6 @@ in
         assertion = lib.versionAtLeast config.boot.kernelPackages.kernel.version "6.12";
         message = "SCX is only supported on kernel version 6.12 and above.";
       }
-      {
-        assertion = !config.services.scx.enable;
-        message = "services.scx and services.scx_loader cannot be enabled simultaneously. Please enable only one of them.";
-      }
       {
         assertion =
           cfg.config.default_sched == null || lib.elem cfg.config.default_sched ([ "" ] ++ schedulers);
diff --git a/nixos/modules/services/scheduling/scx.nix b/nixos/modules/services/scheduling/scx.nix
deleted file mode 100644
index ba2f895ddb86..000000000000
--- a/nixos/modules/services/scheduling/scx.nix
+++ /dev/null
@@ -1,107 +0,0 @@
-{
-  lib,
-  pkgs,
-  config,
-  utils,
-  ...
-}:
-let
-  cfg = config.services.scx;
-in
-{
-  options.services.scx = {
-    enable = lib.mkEnableOption null // {
-      description = ''
-        Whether to enable SCX service, a daemon to run schedulers from userspace.
-
-        ::: {.note}
-        This service requires a kernel with the Sched-ext feature.
-        Generally, kernel version 6.12 and later are supported.
-        :::
-      '';
-    };
-
-    package = lib.mkOption {
-      type = lib.types.package;
-      default = pkgs.scx.full;
-      defaultText = lib.literalExpression "pkgs.scx.full";
-      example = lib.literalExpression "pkgs.scx.rustscheds";
-      description = ''
-        `scx` package to use. `scx.full`, which includes all schedulers, is the default.
-        You may choose a minimal package, such as `pkgs.scx.rustscheds`.
-
-        ::: {.note}
-        Overriding this does not change the default scheduler; you should set `services.scx.scheduler` for it.
-        :::
-      '';
-    };
-
-    scheduler = lib.mkOption {
-      type = lib.types.enum cfg.package.schedulers;
-      default = "scx_rustland";
-      example = "scx_bpfland";
-      description = ''
-        Which scheduler to use. See [SCX documentation](https://github.com/sched-ext/scx/tree/main/scheds)
-        for details on each scheduler and guidance on selecting the most suitable one.
-      '';
-    };
-
-    extraArgs = lib.mkOption {
-      type = lib.types.listOf lib.types.str;
-      default = [ ];
-      example = [
-        "--verbose"
-        "--slice-us 5000"
-      ];
-      description = ''
-        Parameters passed to the chosen scheduler at runtime.
-
-        ::: {.note}
-        Run `chosen-scx-scheduler --help` to see the available options. Generally,
-        each scheduler has its own set of options, and they are incompatible with each other.
-        :::
-      '';
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-    environment.systemPackages = [ cfg.package ];
-
-    systemd.services.scx = {
-      description = "SCX scheduler daemon";
-
-      # SCX service should be started only if the kernel supports sched-ext
-      unitConfig.ConditionPathIsDirectory = "/sys/kernel/sched_ext";
-
-      startLimitIntervalSec = 30;
-      startLimitBurst = 2;
-
-      serviceConfig = {
-        Type = "simple";
-        ExecStart = ''
-          ${pkgs.runtimeShell} -c 'exec ${cfg.package}/bin/''${SCX_SCHEDULER_OVERRIDE:-$SCX_SCHEDULER} ''${SCX_FLAGS_OVERRIDE:-$SCX_FLAGS}'
-        '';
-        Restart = "on-failure";
-      };
-
-      environment = {
-        SCX_SCHEDULER = cfg.scheduler;
-        SCX_FLAGS = lib.concatStringsSep " " cfg.extraArgs;
-      };
-
-      wantedBy = [ "multi-user.target" ];
-    };
-
-    assertions = [
-      {
-        assertion = lib.versionAtLeast config.boot.kernelPackages.kernel.version "6.12";
-        message = "SCX is only supported on kernel version >= 6.12.";
-      }
-    ];
-  };
-
-  meta = {
-    inherit (pkgs.scx.full.meta) maintainers;
-    buildDocsInSandbox = false;
-  };
-}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2a8a0124cfad..26593d8d843c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1658,8 +1658,7 @@ in
   schleuder = runTest ./schleuder.nix;
   scion-freestanding-deployment = runTest ./scion/freestanding-deployment;
   scrutiny = runTest ./scrutiny.nix;
-  scx = runTest ./scx/default.nix;
-  scx-loader = runTest ./scx/loader.nix;
+  scx-loader = runTest ./scx-loader.nix;
   sddm = import ./sddm.nix { inherit runTest; };
   sdl3 = runTest ./sdl3.nix;
   searx = runTest ./searx.nix;
diff --git a/nixos/tests/scx-loader.nix b/nixos/tests/scx-loader.nix
new file mode 100644
index 000000000000..c158beb4628a
--- /dev/null
+++ b/nixos/tests/scx-loader.nix
@@ -0,0 +1,63 @@
+{ pkgs, lib, ... }:
+
+{
+  name = "scx-loader";
+  meta.maintainers = with lib.maintainers; [ ccicnce113424 ] ++ pkgs.scx.full.meta.maintainers;
+
+  nodes.machine = {
+    boot.kernelPackages = pkgs.linuxPackages_latest;
+    services.scx-loader = {
+      enable = true;
+      config.default_sched = lib.mkDefault "scx_bpfland";
+    };
+
+    specialisation = {
+      beerland.configuration.services.scx-loader.config.default_sched = "scx_beerland";
+      bpfland.configuration.services.scx-loader.config.default_sched = "scx_bpfland";
+      cake.configuration.services.scx-loader.config.default_sched = "scx_cake";
+      cosmos.configuration.services.scx-loader.config.default_sched = "scx_cosmos";
+      flash.configuration.services.scx-loader.config.default_sched = "scx_flash";
+      flow.configuration.services.scx-loader.config.default_sched = "scx_flow";
+      forge.configuration.services.scx-loader.config.default_sched = "scx_forge";
+      lavd.configuration.services.scx-loader.config.default_sched = "scx_lavd";
+      mlfq.configuration.services.scx-loader.config.default_sched = "scx_mlfq";
+      p2dq.configuration.services.scx-loader.config.default_sched = "scx_p2dq";
+      pandemonium.configuration.services.scx-loader.config.default_sched = "scx_pandemonium";
+      rustland.configuration.services.scx-loader.config.default_sched = "scx_rustland";
+      rusty.configuration.services.scx-loader.config.default_sched = "scx_rusty";
+      tickless.configuration.services.scx-loader.config.default_sched = "scx_tickless";
+    };
+  };
+
+  testScript = ''
+    specialisation = [
+        "beerland",
+        "bpfland",
+        "cake",
+        "cosmos",
+        "flash",
+        "flow",
+        "forge",
+        "lavd",
+        "mlfq",
+        "p2dq",
+        "pandemonium",
+        "rustland",
+        "rusty",
+        "tickless",
+    ]
+
+    def activate_specialisation(name: str):
+        machine.succeed(f"/run/booted-system/specialisation/{name}/bin/switch-to-configuration test >&2")
+
+    machine.wait_for_unit("multi-user.target")
+    output = machine.succeed("scxctl get").strip()
+    assert output == "running Bpfland in Auto mode", f"Unexpected scxctl output: {output!r}"
+
+    for sched in specialisation:
+        with subtest(f"{sched}"):
+            activate_specialisation(sched)
+            machine.succeed("systemctl restart scx_loader.service")
+            machine.succeed(f"ps -U root -u root u | grep scx_{sched}")
+  '';
+}
diff --git a/nixos/tests/scx/default.nix b/nixos/tests/scx/default.nix
deleted file mode 100644
index 41c7b84c90b7..000000000000
--- a/nixos/tests/scx/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{ pkgs, ... }:
-
-{
-  name = "scx_full";
-  meta = {
-    inherit (pkgs.scx.full.meta) maintainers;
-  };
-
-  nodes.machine = {
-    boot.kernelPackages = pkgs.linuxPackages_latest;
-    services.scx.enable = true;
-
-    specialisation = {
-      beerland.configuration.services.scx.scheduler = "scx_beerland";
-      bpfland.configuration.services.scx.scheduler = "scx_bpfland";
-      cake.configuration.services.scx.scheduler = "scx_cake";
-      chaos.configuration.services.scx.scheduler = "scx_chaos";
-      cosmos.configuration.services.scx.scheduler = "scx_cosmos";
-      flash.configuration.services.scx.scheduler = "scx_flash";
-      flow.configuration.services.scx.scheduler = "scx_flow";
-      forge.configuration.services.scx.scheduler = "scx_forge";
-      lavd.configuration.services.scx.scheduler = "scx_lavd";
-      p2dq.configuration.services.scx.scheduler = "scx_p2dq";
-      pandemonium.configuration.services.scx.scheduler = "scx_pandemonium";
-      rlfifo.configuration.services.scx.scheduler = "scx_rlfifo";
-      rustland.configuration.services.scx.scheduler = "scx_rustland";
-      rusty.configuration.services.scx.scheduler = "scx_rusty";
-      tickless.configuration.services.scx.scheduler = "scx_tickless";
-    };
-  };
-
-  testScript = ''
-    specialisation = [
-      "beerland",
-      "bpfland",
-      "cake",
-      "chaos",
-      "cosmos",
-      "flash",
-      "flow",
-      "forge",
-      "lavd",
-      "p2dq",
-      "pandemonium",
-      "rlfifo",
-      "rustland",
-      "rusty",
-      "tickless",
-    ]
-
-    def activate_specialisation(name: str):
-      machine.succeed(f"/run/booted-system/specialisation/{name}/bin/switch-to-configuration test >&2")
-
-    for sched in specialisation:
-      with subtest(f"{sched}"):
-        activate_specialisation(sched)
-        machine.succeed("systemctl restart scx.service")
-        machine.succeed(f"ps -U root -u root u | grep scx_{sched}")
-  '';
-}
diff --git a/nixos/tests/scx/loader.nix b/nixos/tests/scx/loader.nix
deleted file mode 100644
index 236e84017be6..000000000000
--- a/nixos/tests/scx/loader.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-{ pkgs, lib, ... }:
-
-{
-  name = "scx-loader";
-  meta.maintainers = with lib.maintainers; [ ccicnce113424 ];
-
-  nodes.machine = {
-    boot.kernelPackages = pkgs.linuxPackages_latest;
-    services.scx-loader = {
-      enable = true;
-      config.default_sched = "scx_bpfland";
-    };
-  };
-
-  testScript = ''
-    machine.wait_for_unit("multi-user.target")
-    output = machine.succeed("scxctl get").strip()
-    assert output == "running Bpfland in Auto mode", f"Unexpected scxctl output: {output!r}"
-  '';
-}
diff --git a/pkgs/os-specific/linux/scx/scx_rustscheds.nix b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
index 23c932f028da..cd5f2678bccd 100644
--- a/pkgs/os-specific/linux/scx/scx_rustscheds.nix
+++ b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
@@ -93,7 +93,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     runHook postInstallCheck
   '';
 
-  passthru.tests.basic = nixosTests.scx;
+  passthru.tests.basic = nixosTests.scx-loader;
   passthru.updateScript = nix-update-script { };
   passthru.schedulers = [
     "scx_arena_libarena_selftests" # tool
