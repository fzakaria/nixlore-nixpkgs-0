From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/harmonia: add services.harmonia.gc
Date: Fri, 18 Sep 2026 23:00:02 +0000
Message-ID: <564742.patch.c52582482d1c@nixpkgs.nixlore.dev>
In-Reply-To: <564742@nixpkgs.nixlore.dev>
References: <564742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564742/commits/c52582482d1c8997be5663cef99dd63184e5e3f6
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

harmonia 3.3.0 ships harmonia-gc, a faster reimplementation of
nix-collect-garbage. Expose it as a oneshot harmonia-gc.service with an
optional timer (services.harmonia.gc.automatic) so it can replace
nix.gc.automatic. Options and the NixOS test are ported from the
upstream flake module.
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 .../modules/services/networking/harmonia.nix  | 157 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/harmonia-gc.nix                   |  54 ++++++
 4 files changed, 214 insertions(+)
 create mode 100644 nixos/tests/harmonia-gc.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index c86b1d24e337..e2e5d3403211 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -301,6 +301,8 @@
 
 - `programs.regreet` has been renamed to `services.displayManager.regreet`.
 
+- `services.harmonia` gained [`gc`](#opt-services.harmonia.gc.enable) options that run `harmonia-gc`, a faster reimplementation of `nix-collect-garbage`, either on demand via `harmonia-gc.service` or on a timer with `services.harmonia.gc.automatic` as an alternative to `nix.gc.automatic`.
+
 - `komodo` has been updated to the v2 release line (2.x). See the [upstream v1 → v2 upgrade guide](https://github.com/moghtech/komodo/releases/tag/v2.0.0).
 
 - `temporal` has been updated to the 1.31 release line. Always consult the [upstream upgrade
diff --git a/nixos/modules/services/networking/harmonia.nix b/nixos/modules/services/networking/harmonia.nix
index 2eba1bdccad3..d54cdeedc467 100644
--- a/nixos/modules/services/networking/harmonia.nix
+++ b/nixos/modules/services/networking/harmonia.nix
@@ -8,6 +8,7 @@ let
   cfg = config.services.harmonia;
   cacheCfg = cfg.cache;
   daemonCfg = cfg.daemon;
+  gcCfg = cfg.gc;
 
   format = pkgs.formats.toml { };
 
@@ -69,6 +70,105 @@ in
         };
       };
 
+      gc = {
+        enable = lib.mkEnableOption "harmonia-gc, a faster nix-collect-garbage";
+
+        automatic = lib.mkOption {
+          type = lib.types.bool;
+          default = false;
+          description = "Run garbage collection automatically on a schedule.";
+        };
+
+        dates = lib.mkOption {
+          type = with lib.types; either singleLineStr (listOf str);
+          apply = lib.toList;
+          default = [ "03:15" ];
+          example = "weekly";
+          description = ''
+            When to run garbage collection. Calendar event in the format
+            specified by {manpage}`systemd.time(7)`.
+          '';
+        };
+
+        randomizedDelaySec = lib.mkOption {
+          type = lib.types.singleLineStr;
+          default = "0";
+          example = "45min";
+          description = "Randomized delay before each run.";
+        };
+
+        persistent = lib.mkOption {
+          type = lib.types.bool;
+          default = true;
+          description = "Run on next boot if a scheduled run was missed.";
+        };
+
+        deleteOlderThan = lib.mkOption {
+          type = lib.types.nullOr lib.types.singleLineStr;
+          default = null;
+          example = "30d";
+          description = "Delete profile generations older than this.";
+        };
+
+        ensureFree = lib.mkOption {
+          type = lib.types.nullOr lib.types.singleLineStr;
+          default = null;
+          example = "50G";
+          description = ''
+            Free space until this much is available, then stop. Accepts an
+            absolute size like "50G" or a percentage of the store's filesystem
+            like "20%".
+          '';
+        };
+
+        keepRecent = lib.mkOption {
+          type = lib.types.nullOr lib.types.singleLineStr;
+          default = null;
+          example = "1d";
+          description = ''
+            Keep store paths registered within this time window. Avoids deleting
+            build dependencies fetched during a recent build.
+          '';
+        };
+
+        noVacuum = lib.mkOption {
+          type = lib.types.bool;
+          default = false;
+          description = ''
+            Skip the SQLite VACUUM after garbage collection. Enable on busy
+            builders, where concurrent nix-daemon readers prevent cleanup of
+            the database-sized WAL that VACUUM produces.
+          '';
+        };
+
+        chunkSize = lib.mkOption {
+          type = lib.types.nullOr lib.types.ints.positive;
+          default = null;
+          description = ''
+            Number of dead paths invalidated per database transaction. Lower
+            values keep the WAL (and its disk use) smaller during deletion at
+            the cost of more checkpoints; null uses the built-in default.
+          '';
+        };
+
+        gcRootsDirs = lib.mkOption {
+          type = lib.types.listOf lib.types.str;
+          default = [ ];
+          example = [ "/mnt/extra-roots" ];
+          description = ''
+            Extra directories to scan for GC roots, treated like the standard
+            gcroots directory. Nix only scans its own state directories; this
+            keeps roots that live elsewhere from being collected.
+          '';
+        };
+
+        extraArgs = lib.mkOption {
+          type = lib.types.listOf lib.types.str;
+          default = [ ];
+          description = "Extra arguments to pass to harmonia-gc.";
+        };
+      };
+
       daemon = {
         enable = lib.mkEnableOption "Harmonia daemon: Nix daemon protocol implementation";
 
@@ -194,6 +294,63 @@ in
       };
     })
 
+    (lib.mkIf gcCfg.enable {
+      assertions = [
+        {
+          assertion = gcCfg.automatic -> config.nix.enable;
+          message = "services.harmonia.gc.automatic requires nix.enable";
+        }
+      ];
+
+      warnings = lib.optional (gcCfg.automatic && config.nix.gc.automatic) ''
+        Both services.harmonia.gc.automatic and nix.gc.automatic are enabled.
+        Disable nix.gc.automatic to avoid running two garbage collectors.
+      '';
+
+      systemd.services.harmonia-gc = {
+        description = "Harmonia Nix Garbage Collector";
+        # `nix config show` for keep-derivations/keep-outputs.
+        path = [ config.nix.package ];
+        serviceConfig = {
+          Type = "oneshot";
+          ExecStart = lib.escapeShellArgs (
+            [ (lib.getExe' cfg.package "harmonia-gc") ]
+            ++ lib.optionals (gcCfg.deleteOlderThan != null) [
+              "--delete-older-than"
+              gcCfg.deleteOlderThan
+            ]
+            ++ lib.optionals (gcCfg.ensureFree != null) [
+              "--ensure-free"
+              gcCfg.ensureFree
+            ]
+            ++ lib.optionals (gcCfg.keepRecent != null) [
+              "--keep-recent"
+              gcCfg.keepRecent
+            ]
+            ++ lib.optional gcCfg.noVacuum "--no-vacuum"
+            ++ lib.optionals (gcCfg.chunkSize != null) [
+              "--chunk-size"
+              (toString gcCfg.chunkSize)
+            ]
+            ++ lib.concatMap (d: [
+              "--gc-roots-dir"
+              d
+            ]) gcCfg.gcRootsDirs
+            ++ gcCfg.extraArgs
+          );
+        };
+        startAt = lib.optionals gcCfg.automatic gcCfg.dates;
+        restartIfChanged = false;
+      };
+
+      systemd.timers.harmonia-gc = lib.mkIf gcCfg.automatic {
+        timerConfig = {
+          RandomizedDelaySec = gcCfg.randomizedDelaySec;
+          Persistent = gcCfg.persistent;
+        };
+      };
+    })
+
     (lib.mkIf daemonCfg.enable {
       systemd.services.harmonia-daemon =
         let
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 386dc9914b98..b76170e0e6e9 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -833,6 +833,7 @@ in
   };
   haproxy = runTest ./haproxy.nix;
   harmonia = runTest ./harmonia.nix;
+  harmonia-gc = runTest ./harmonia-gc.nix;
   haste-server = runTest ./haste-server.nix;
   hbase2 = runTest {
     imports = [ ./hbase.nix ];
diff --git a/nixos/tests/harmonia-gc.nix b/nixos/tests/harmonia-gc.nix
new file mode 100644
index 000000000000..13779dba670b
--- /dev/null
+++ b/nixos/tests/harmonia-gc.nix
@@ -0,0 +1,54 @@
+{ pkgs, ... }:
+{
+  name = "harmonia-gc";
+  meta.maintainers = [ pkgs.lib.maintainers.mic92 ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.harmonia.gc = {
+        enable = true;
+        automatic = true;
+        keepRecent = "1h";
+      };
+      nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
+      virtualisation.writableStore = true;
+      environment.systemPackages = [
+        pkgs.hello
+        pkgs.sqlite
+      ];
+    };
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+    machine.succeed("systemctl is-active harmonia-gc.timer")
+
+    db = "/nix/var/nix/db/db.sqlite"
+
+    def gc() -> None:
+        machine.succeed("systemctl start harmonia-gc.service")
+
+    # load-db at boot sets registrationTime=now; stop keepRecent from pinning everything.
+    machine.succeed(f"sqlite3 {db} 'UPDATE ValidPaths SET registrationTime = 1'")
+
+    machine.succeed("echo dead > /tmp/dead", "echo rooted > /tmp/rooted")
+    dead = machine.succeed("nix-store --add /tmp/dead").strip()
+    rooted = machine.succeed("nix-store --add /tmp/rooted").strip()
+    machine.succeed(f"ln -s {rooted} /nix/var/nix/gcroots/rooted")
+    machine.succeed(
+        f"sqlite3 {db} \"UPDATE ValidPaths SET registrationTime = 1 WHERE path IN ('{dead}', '{rooted}')\""
+    )
+
+    gc()
+    machine.fail(f"test -e {dead}")
+    machine.succeed(f"test -e {rooted}")
+    # system profile is a root
+    machine.succeed("hello --version")
+
+    # keepRecent pins freshly registered paths
+    machine.succeed("echo recent > /tmp/recent")
+    recent = machine.succeed("nix-store --add /tmp/recent").strip()
+    gc()
+    machine.succeed(f"test -e {recent}")
+  '';
+}
