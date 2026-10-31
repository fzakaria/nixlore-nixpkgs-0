From: "Jacek Galowicz" <jacek@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vzvm: 1.0.0 -> 1.1.0
Date: Sat, 31 Oct 2026 17:49:16 +0000
Message-ID: <581479.patch.34111584b1e8@nixpkgs.nixlore.dev>
In-Reply-To: <581479@nixpkgs.nixlore.dev>
References: <581479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581479/commits/34111584b1e850df4283ffa60506d83eca50c829
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/packages/darwin-builder.section.md        |  8 ++++++
 .../manual/release-notes/rl-2611.section.md   |  2 +-
 nixos/modules/profiles/nix-builder-vz-vm.nix  |  2 ++
 nixos/modules/virtualisation/vz-vm.nix        | 28 +++++++++++++++++++
 pkgs/by-name/vz/vzvm/package.nix              |  4 +--
 5 files changed, 41 insertions(+), 3 deletions(-)

diff --git a/doc/packages/darwin-builder.section.md b/doc/packages/darwin-builder.section.md
index 516fbf476d96..850616b7c750 100644
--- a/doc/packages/darwin-builder.section.md
+++ b/doc/packages/darwin-builder.section.md
@@ -124,6 +124,14 @@ When switching an existing QEMU builder over, delete its data disk first (e.g.
 `sudo rm /var/lib/linux-builder/nixos.qcow2`): the vz builder reuses the file name
 but writes a raw image, and refuses to misread a genuine qcow2 left behind.
 
+The guest runs on demand: it boots on the first connection and keeps it on hold
+until the guest is ready (usually around 12s). If there are no connections for
+10 minutes, the guest is stopped. The data disk is kept across these reboots,
+even with nix-darwin's `nix.linux-builder.ephemeral`.
+The `ephemeral` setting wipes the disk only during the launchd service start.
+Set `virtualisation.vz.idleTimeout` to a number of seconds, or to `null` to keep
+the guest running forever.
+
 The guest console goes to the macOS unified log by default; read it with:
 
 ```ShellSession
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 27f023a143ee..32b8e2ddadb9 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -597,7 +597,7 @@ The above example can be migrated via the following structured code block:
 
 - NixOS VM tests now prefer to express durations and timeouts as `datetime.timedelta` values instead of bare numbers. Methods such as `machine.wait_until_succeeds`, `machine.sleep`, `retry`, and `polling_condition` now accept a `timedelta` (e.g., `machine.wait_for_unit("sshd.service", timeout=datetime.timedelta(minutes=1))`). Passing an `int`/`float` as seconds still works but now emits a deprecation warning. Argument names that explicitly defined units were preserved but have had `timedelta` equivalents introduced (`timeout_seconds` → `timeout`, `secs` → `duration`, `seconds_interval` → `interval`).
 
-- `darwin.linux-builder-vz` has been added: a variant of `darwin.linux-builder` that runs the builder guest on Apple's Virtualization.framework via the new `vzvm` package, translating `x86_64-linux` builds with Rosetta instead of emulating them. Apple silicon hosts only. As part of this, the `nixos/modules/profiles/nix-builder-vm.nix` profile has been split into the backend-neutral `nixos/modules/profiles/nix-builder.nix` and a QEMU-specific part. Existing imports of `nix-builder-vm.nix` keep working unchanged.
+- `darwin.linux-builder-vz` has been added: a variant of `darwin.linux-builder` that runs the builder guest on Apple's Virtualization.framework via the new `vzvm` package, translating `x86_64-linux` builds with Rosetta instead of emulating them. Apple silicon hosts only. The guest boots on demand and powers off after 10 idle minutes, see `virtualisation.vz.idleTimeout`. As part of this, the `nixos/modules/profiles/nix-builder-vm.nix` profile has been split into the backend-neutral `nixos/modules/profiles/nix-builder.nix` and a QEMU-specific part. Existing imports of `nix-builder-vm.nix` keep working unchanged.
 
 - [services.netbox](#opt-services.netbox.enable) has received a number of updates:
   - Default settings can now be introspected at [](#opt-services.netbox.settings).
diff --git a/nixos/modules/profiles/nix-builder-vz-vm.nix b/nixos/modules/profiles/nix-builder-vz-vm.nix
index 8e6897a055a8..2d3d81581cd7 100644
--- a/nixos/modules/profiles/nix-builder-vz-vm.nix
+++ b/nixos/modules/profiles/nix-builder-vz-vm.nix
@@ -40,6 +40,8 @@ in
       }
     ];
 
+    virtualisation.vz.idleTimeout = lib.mkDefault (10 * 60);
+
     # The guest console belongs where a Mac user looks for service logs. Switch to `file`
     # for a complete record: the unified log drops messages under bursts.
     virtualisation.vz.console = lib.mkDefault "log";
diff --git a/nixos/modules/virtualisation/vz-vm.nix b/nixos/modules/virtualisation/vz-vm.nix
index 77f6d9a3d919..b4bb668fd3a8 100644
--- a/nixos/modules/virtualisation/vz-vm.nix
+++ b/nixos/modules/virtualisation/vz-vm.nix
@@ -74,6 +74,7 @@ let
       else
         { mode = vzCfg.console; };
   }
+  // lib.optionalAttrs (vzCfg.idleTimeout != null) { idleTimeoutSeconds = vzCfg.idleTimeout; }
   // vzCfg.extraConfig;
 
   staticConfigFile = hostPkgs.writeText "vzvm-config.json" (builtins.toJSON staticConfig);
@@ -186,6 +187,25 @@ in
       '';
     };
 
+    virtualisation.vz.idleTimeout = lib.mkOption {
+      type = lib.types.nullOr (lib.types.ints.between 1 (7 * 24 * 60 * 60));
+      default = null;
+      example = 30 * 60;
+      description = ''
+        Run guest on demand: `vzvm` keeps listening on
+        {option}`virtualisation.vz.forwardPorts` and boots guest on first
+        connection. Vzvm powers it off once no forwarded connection has been
+        open for this many seconds. Next connection boots it again and keeps
+        connections on hold until it is ready (~12s).
+
+        Reboots are managed by the `vzvm` process and keep the data disk:
+        nix-darwin's `nix.linux-builder.ephemeral` wipes it when the launchd
+        service starts, not between on-demand boots.
+
+        `null` runs the guest without timeout for as long as `vzvm` runs.
+      '';
+    };
+
     virtualisation.vz.extraConfig = lib.mkOption {
       type = lib.types.attrs;
       default = { };
@@ -220,6 +240,14 @@ in
             writable store. Enable virtualisation.writableStoreUseTmpfs.
           '';
         }
+        {
+          assertion = vzCfg.idleTimeout != null -> vzCfg.forwardPorts != [ ];
+          message = ''
+            {option}`virtualisation.vz.idleTimeout` boots guest on first forwarded
+            connection but virtualisation.vz.forwardPorts is empty:
+            guest would never start.
+          '';
+        }
       ];
 
       boot.loader.grub.enable = false;
diff --git a/pkgs/by-name/vz/vzvm/package.nix b/pkgs/by-name/vz/vzvm/package.nix
index 0dd81712992d..b08409ea921a 100644
--- a/pkgs/by-name/vz/vzvm/package.nix
+++ b/pkgs/by-name/vz/vzvm/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vzvm";
-  version = "1.0.0";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "applicative-systems";
     repo = "vzvm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wAozYULlBYelKH5Z35uOWm6nzu9gpMCV6G5WhWL8GKk=";
+    hash = "sha256-2DbMZzc3EAc8ZHN7jTX1Yg8mVqq3tA1GLEEYSMX5E/A=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/vzvm";
