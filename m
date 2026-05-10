From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/modular-services: trigger reload/restart on `configData` source change
Date: Sun, 10 May 2026 14:50:03 +0000
Message-ID: <518717.patch.f0d89fefb628@nixpkgs.nixlore.dev>
In-Reply-To: <518717@nixpkgs.nixlore.dev>
References: <518717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518717/commits/f0d89fefb62824fe4bd23e280f6db975038d41aa
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a modular service's `configData.<name>.source` changes, the primary
systemd unit should be reloaded (if it can be reloaded) or restarted
otherwise on `nixos-rebuild switch`. Wire each service's enabled
`configData` sources into the primary unit's `reloadTriggers` when the
unit is reload-capable, and into `restartTriggers` otherwise. The split
matters because `switch-to-configuration-ng` does not fall back from
reload to restart: if a unit listed in `X-Reload-Triggers` lacks a
reload command, the reload dispatch fails and activation exits with code
4. Routing the non-reloadable case through `restartTriggers` (i.e.
`X-Restart-Triggers=`) lets `handle_modified_unit` apply the usual
`X-ReloadIfChanged` / `X-RestartIfChanged` / socket-activation logic
instead.

Reload capability is decided on a non-empty `ExecReload`, not on its
presence: the systemd implementation always defines it, as
`systemd.mainExecReload`, which is the empty string when the service has
no `process.reloadCommand`. An empty entry resets systemd's command list
rather than adding to it, so it leaves the unit non-reloadable.

Sub-services are handled by their own primary unit, so a parent's
`configData` is not propagated to sub-unit primaries. Inspired by the
equivalent fix for Home Manager's modular services port
(nix-community/home-manager#9215, nix-community/home-manager#9264);
the nixpkgs variant diverges from HM's reload-only wiring because the
NixOS system-level switch script does not fall back to restart.

Not every service wants this. Add `applyConfigDataChanges` per service,
and `configData.<name>.applyChanges` per entry (`null` inherits the
service setting), as an escape hatch for services that watch their own
configuration files or that must not be interrupted during activation.
Both live next to `configData` in the portable layer, because "this
service applies configuration changes by itself" is a property of the
program rather than of the service manager; the systemd implementation
only skips opted-out entries when collecting trigger sources. The
`modular-service-etc` test's web server is such a program -- it reads
its `configData` on every request -- so it opts out and keeps asserting
that activation leaves its units alone.

Extends `nixosTests.modularService` with a `cfgtest` service (no reload
command, enabled + disabled + opted-out `configData` entries, plus a
sub-service), a `cfgtest-reload` service (with `process.reloadCommand`),
and `cfgtest-noapply` / `cfgtest-noapply-override` services covering the
service-level opt-out and a per-entry override of it, asserting
`X-Restart-Triggers` vs `X-Reload-Triggers` presence and contents on
each.

Assisted-by: Claude:claude-opus-5

Signed-off-by: Kiara Grouwstra <cinereal@riseup.net>
---
 lib/services/config-data-item.nix             | 10 +++
 lib/services/config-data.nix                  | 12 +++
 nixos/modules/system/service/README.md        |  6 +-
 .../modules/system/service/systemd/system.nix | 59 +++++++++++--
 nixos/modules/system/service/systemd/test.nix | 87 +++++++++++++++++++
 nixos/tests/modular-service-etc/test.nix      |  4 +
 6 files changed, 170 insertions(+), 8 deletions(-)

diff --git a/lib/services/config-data-item.nix b/lib/services/config-data-item.nix
index 44671b704d8d..2c26ea94ad63 100644
--- a/lib/services/config-data-item.nix
+++ b/lib/services/config-data-item.nix
@@ -51,6 +51,16 @@ in
       type = types.path;
       description = "Path of the source file.";
     };
+
+    applyChanges = mkOption {
+      type = types.nullOr types.bool;
+      default = null;
+      description = ''
+        Whether a change in this file should be applied to the running service during activation.
+
+        `null` means to use the service's {option}`applyConfigDataChanges` setting.
+      '';
+    };
   };
 
   config = {
diff --git a/lib/services/config-data.nix b/lib/services/config-data.nix
index 953574b8a04d..ca636409b349 100644
--- a/lib/services/config-data.nix
+++ b/lib/services/config-data.nix
@@ -43,5 +43,17 @@ in
 
       type = types.lazyAttrsOf (types.submodule (importApply ./config-data-item.nix pkgs));
     };
+
+    applyConfigDataChanges = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Whether the service manager should apply changes to this service's {option}`configData` when the configuration is activated, by reloading the service if it can be reloaded, or restarting it otherwise.
+
+        Set this to `false` for services that watch their own configuration files, or where interrupting the service is unacceptable.
+
+        Individual entries may override this with {option}`configData.<name>.applyChanges`.
+      '';
+    };
   };
 }
diff --git a/nixos/modules/system/service/README.md b/nixos/modules/system/service/README.md
index d2124cbb1ec6..0980334781a2 100644
--- a/nixos/modules/system/service/README.md
+++ b/nixos/modules/system/service/README.md
@@ -51,9 +51,13 @@ Many services implement automatic reloading or reloading on e.g. `SIGUSR1`, but
   Fun fact: for the module system it is a completely normal module, despite its recursive definition.
   If we parameterize `/etc/system-services`, it will have to become an `importApply` style module nonetheless (function returning module).
 
-- **Simple attribute structure**: Unlike `environment.etc`, `configData` uses a simpler structure with just `enable`, `name`, `text`, `source`, and `path` attributes. Complex ownership options were omitted for simplicity and portability.
+- **Simple attribute structure**: Unlike `environment.etc`, `configData` uses a simpler structure with just `enable`, `name`, `text`, `source`, `path` and `applyChanges` attributes. Complex ownership options were omitted for simplicity and portability.
   Per-service user creation is still TBD.
 
+- **Apply-on-activation opt-out in the portable layer**: `applyConfigDataChanges` is declared next to `configData` rather than in the systemd implementation, because "this service applies configuration changes by itself" is a property of the program, not of the service manager.
+  It is a `bool` rather than a reload/restart enum: it says only *whether* changes should be applied, leaving *how* (systemd's reload versus restart) to the service manager.
+  Per-entry `configData.<name>.applyChanges` defaults to `null`, meaning it inherits the service-level setting, so a single noisy file can be excluded or re-included on its own.
+
 ## No `pkgs` module argument
 
 The modular service infrastructure avoids exposing `pkgs` as a module argument to service modules. Instead, derivations and builder functions are provided through lexical closure, making dependency relationships explicit and avoiding uncertainty about where dependencies come from.
diff --git a/nixos/modules/system/service/systemd/system.nix b/nixos/modules/system/service/systemd/system.nix
index b1ae25b85118..2bfc253fc7da 100644
--- a/nixos/modules/system/service/systemd/system.nix
+++ b/nixos/modules/system/service/systemd/system.nix
@@ -47,15 +47,60 @@ let
     in
     serviceConfigData // subServiceConfigData;
 
+  configDataSources =
+    service:
+    let
+      applyDefault = service.applyConfigDataChanges or true;
+    in
+    lib.mapAttrsToList (_: cfg: cfg.source) (
+      lib.filterAttrs (
+        _: cfg: cfg.enable && (if cfg.applyChanges == null then applyDefault else cfg.applyChanges)
+      ) (service.configData or { })
+    );
+
+  # Whether a unit declares a command to reload with. `serviceConfig.ExecReload` is always
+  # defined by ./service.nix, as `systemd.mainExecReload`, which is the empty string when the
+  # service has no `process.reloadCommand`. An empty entry resets systemd's command list
+  # rather than adding to it, so it does not make the unit reloadable.
+  hasExecReload =
+    unitConfig:
+    let
+      execReload = unitConfig.serviceConfig.ExecReload or null;
+    in
+    if execReload == null then
+      false
+    else if lib.isList execReload then
+      lib.any (cmd: cmd != "") execReload
+    else
+      execReload != "";
+
   makeUnits =
     unitType: prefix: service:
-    concatMapAttrs (unitName: unitModule: {
-      "${dash prefix unitName}" =
-        { ... }:
-        {
-          imports = [ unitModule ];
-        };
-    }) service.systemd.${unitType}
+    let
+      sources = configDataSources service;
+    in
+    concatMapAttrs (
+      unitName: unitModule:
+      let
+        extra = lib.optional (unitType == "services" && unitName == "" && sources != [ ]) (
+          { config, ... }:
+          {
+            # switch-to-configuration-ng does not fall back from reload to restart:
+            # X-Reload-Triggers on a unit without ExecReload= causes activation to
+            # exit with code 4. Use reloadTriggers only when ExecReload is declared.
+            reloadTriggers = lib.mkIf (hasExecReload config) sources;
+            restartTriggers = lib.mkIf (!hasExecReload config) sources;
+          }
+        );
+      in
+      {
+        "${dash prefix unitName}" =
+          { ... }:
+          {
+            imports = [ unitModule ] ++ extra;
+          };
+      }
+    ) service.systemd.${unitType}
     // concatMapAttrs (
       subServiceName: subService: makeUnits unitType (dash prefix subServiceName) subService
     ) service.services;
diff --git a/nixos/modules/system/service/systemd/test.nix b/nixos/modules/system/service/systemd/test.nix
index abd192716b09..d8e2d3d713be 100644
--- a/nixos/modules/system/service/systemd/test.nix
+++ b/nixos/modules/system/service/systemd/test.nix
@@ -91,6 +91,52 @@ let
             config.systemd.lib.escapeSystemdExecArgs config.process.argv + " --systemd-unit %n";
         };
 
+      # Test that configData sources are wired into restartTriggers on
+      # the primary unit (no ExecReload), including for sub-services,
+      # while disabled entries are excluded.
+      system.services.cfgtest = {
+        process.argv = [ hello' ];
+        configData."app.conf".text = "hello = world\n";
+        configData."disabled.conf" = {
+          text = "should not appear\n";
+          enable = false;
+        };
+        configData."noapply.conf" = {
+          text = "not applied on activation\n";
+          applyChanges = false;
+        };
+        services.sub = {
+          process.argv = [ hello' ];
+          configData."sub.conf".text = "sub = yes\n";
+        };
+      };
+
+      # Test that configData sources are wired into reloadTriggers when
+      # ExecReload is declared.
+      system.services.cfgtest-reload = {
+        process.argv = [ hello' ];
+        process.reloadCommand = "${hello}/bin/hello";
+        configData."reload.conf".text = "reload = me\n";
+      };
+
+      # Test that applyConfigDataChanges = false opts the whole service out.
+      system.services.cfgtest-noapply = {
+        process.argv = [ hello' ];
+        applyConfigDataChanges = false;
+        configData."skip.conf".text = "skip = yes\n";
+      };
+
+      # Test that a per-entry applyChanges overrides the service-level setting.
+      system.services.cfgtest-noapply-override = {
+        process.argv = [ hello' ];
+        applyConfigDataChanges = false;
+        configData."skip.conf".text = "skip = yes\n";
+        configData."forced.conf" = {
+          text = "forced = yes\n";
+          applyChanges = true;
+        };
+      };
+
       # irrelevant stuff
       system.stateVersion = "25.05";
       fileSystems."/" = {
@@ -140,6 +186,47 @@ runCommand "test-modular-service-systemd-units"
       [[ ! -e ${toplevel}/etc/systemd/system/foo.socket ]]
       [[ ! -e ${toplevel}/etc/systemd/system/bar.socket ]]
       [[ ! -e ${toplevel}/etc/systemd/system/bar-db.socket ]]
+
+      # cfgtest has no ExecReload, so configData sources go into restartTriggers
+      # (X-Restart-Triggers), not reloadTriggers.
+      grep -E '^X-Restart-Triggers=' ${toplevel}/etc/systemd/system/cfgtest.service >/dev/null
+      cfgtest_trigger=$(grep -oP '^X-Restart-Triggers=\K\S+' ${toplevel}/etc/systemd/system/cfgtest.service)
+      grep -F "service-configdata-app.conf" "$cfgtest_trigger" >/dev/null
+      ! grep -F "service-configdata-disabled.conf" "$cfgtest_trigger" >/dev/null
+      # Entries with applyChanges = false are excluded.
+      ! grep -F "service-configdata-noapply.conf" "$cfgtest_trigger" >/dev/null
+      ! grep -E '^X-Reload-Triggers=' ${toplevel}/etc/systemd/system/cfgtest.service >/dev/null
+
+      # Sub-service primary unit gets its own configData via restartTriggers, not the parent's.
+      grep -E '^X-Restart-Triggers=' ${toplevel}/etc/systemd/system/cfgtest-sub.service >/dev/null
+      cfgtest_sub_trigger=$(grep -oP '^X-Restart-Triggers=\K\S+' ${toplevel}/etc/systemd/system/cfgtest-sub.service)
+      grep -F "service-configdata-sub.conf" "$cfgtest_sub_trigger" >/dev/null
+      ! grep -F "service-configdata-app.conf" "$cfgtest_sub_trigger" >/dev/null
+      ! grep -E '^X-Reload-Triggers=' ${toplevel}/etc/systemd/system/cfgtest-sub.service >/dev/null
+
+      # cfgtest-reload declares ExecReload, so configData sources go into reloadTriggers.
+      grep -E '^X-Reload-Triggers=' ${toplevel}/etc/systemd/system/cfgtest-reload.service >/dev/null
+      cfgtest_reload_trigger=$(grep -oP '^X-Reload-Triggers=\K\S+' ${toplevel}/etc/systemd/system/cfgtest-reload.service)
+      grep -F "service-configdata-reload.conf" "$cfgtest_reload_trigger" >/dev/null
+      ! grep -E '^X-Restart-Triggers=' ${toplevel}/etc/systemd/system/cfgtest-reload.service >/dev/null
+
+      # applyConfigDataChanges = false opts the service out entirely.
+      ! grep -E '^X-Reload-Triggers=' ${toplevel}/etc/systemd/system/cfgtest-noapply.service >/dev/null
+      ! grep -E '^X-Restart-Triggers=' ${toplevel}/etc/systemd/system/cfgtest-noapply.service >/dev/null
+
+      # A per-entry applyChanges = true overrides applyConfigDataChanges = false.
+      grep -E '^X-Restart-Triggers=' ${toplevel}/etc/systemd/system/cfgtest-noapply-override.service >/dev/null
+      cfgtest_override_trigger=$(grep -oP '^X-Restart-Triggers=\K\S+' ${toplevel}/etc/systemd/system/cfgtest-noapply-override.service)
+      grep -F "service-configdata-forced.conf" "$cfgtest_override_trigger" >/dev/null
+      ! grep -F "service-configdata-skip.conf" "$cfgtest_override_trigger" >/dev/null
+
+      # Services without configData should have neither X-Reload-Triggers nor X-Restart-Triggers.
+      ! grep -E '^X-Reload-Triggers=' ${toplevel}/etc/systemd/system/bar.service >/dev/null
+      ! grep -E '^X-Restart-Triggers=' ${toplevel}/etc/systemd/system/bar.service >/dev/null
+      ! grep -E '^X-Reload-Triggers=' ${toplevel}/etc/systemd/system/bar-db.service >/dev/null
+      ! grep -E '^X-Restart-Triggers=' ${toplevel}/etc/systemd/system/bar-db.service >/dev/null
+      ! grep -E '^X-Reload-Triggers=' ${toplevel}/etc/systemd/system/foo.service >/dev/null
+      ! grep -E '^X-Restart-Triggers=' ${toplevel}/etc/systemd/system/foo.service >/dev/null
     )
     echo 🐬👍
     touch $out
diff --git a/nixos/tests/modular-service-etc/test.nix b/nixos/tests/modular-service-etc/test.nix
index 66e682871194..f60005fdec97 100644
--- a/nixos/tests/modular-service-etc/test.nix
+++ b/nixos/tests/modular-service-etc/test.nix
@@ -24,7 +24,10 @@
         system.services.webserver = {
           # The python web server is simple enough that it doesn't need a reload signal.
           # Other services may need to receive a signal in order to re-read what's in `configData`.
+          # It reads the files on every request, so the service manager must leave it alone when
+          # they change.
           imports = [ python-http-server ];
+          applyConfigDataChanges = false;
           python-http-server = {
             port = 8080;
           };
@@ -50,6 +53,7 @@
           # Add a sub-service
           services.api = {
             imports = [ python-http-server ];
+            applyConfigDataChanges = false;
             python-http-server = {
               port = 8081;
             };
