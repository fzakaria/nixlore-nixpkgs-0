From: "skelettor" <skelettor@skcloud.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/openlinkhub: align module with nixpkgs conventions
Date: Fri, 10 Jul 2026 09:12:08 +0000
Message-ID: <540259.patch.8ce4c6c09247@nixpkgs.nixlore.dev>
In-Reply-To: <540259@nixpkgs.nixlore.dev>
References: <540259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540259/commits/8ce4c6c09247631272eb948bc89637e3a1ab05ad
X-GitHub-Login: skelettor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- shorten mkEnableOption to a name; move the long prose to a dedicated
  openlinkhub.md wired via meta.doc, and register the ids in the manual
  redirects.
- drop dependency on the deprecated systemd-udev-settle.service; keep
  Restart=always as the fallback for the first-boot udev race.
- add a smoke test (service active, port 27003 reachable, database
  seeded, daemon runs as the unprivileged system user).
- announce the module in the 26.11 release notes.
---
 nixos/doc/manual/redirects.json               | 18 +++++
 .../manual/release-notes/rl-2611.section.md   |  2 +
 .../modules/services/hardware/openlinkhub.md  | 67 +++++++++++++++++++
 .../modules/services/hardware/openlinkhub.nix | 52 ++++++--------
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/openlinkhub.nix                   | 21 ++++++
 6 files changed, 131 insertions(+), 30 deletions(-)
 create mode 100644 nixos/modules/services/hardware/openlinkhub.md
 create mode 100644 nixos/tests/openlinkhub.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index fa6f1989ba71..a5ebc135a8ff 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -352,6 +352,24 @@
   "module-services-opencloud-basic-usage": [
     "index.html#module-services-opencloud-basic-usage"
   ],
+  "module-services-openlinkhub": [
+    "index.html#module-services-openlinkhub"
+  ],
+  "module-services-openlinkhub-web-ui": [
+    "index.html#module-services-openlinkhub-web-ui"
+  ],
+  "module-services-openlinkhub-state": [
+    "index.html#module-services-openlinkhub-state"
+  ],
+  "module-services-openlinkhub-uinput": [
+    "index.html#module-services-openlinkhub-uinput"
+  ],
+  "module-services-openlinkhub-group": [
+    "index.html#module-services-openlinkhub-group"
+  ],
+  "module-services-openlinkhub-limitations": [
+    "index.html#module-services-openlinkhub-limitations"
+  ],
   "module-services-networking-pihole-ftl-configuration-inherit-dnsmasq": [
     "index.html#module-services-networking-pihole-ftl-configuration-inherit-dnsmasq"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index e09af6becee4..1d6cf870d732 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -22,6 +22,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- [OpenLinkHub](https://github.com/jurkovic-nikola/OpenLinkHub), an open-source controller daemon for Corsair iCUE LINK hubs, AIOs and supported HID/USB peripherals, exposing a local web UI for device configuration. Available as [services.hardware.openlinkhub](#opt-services.hardware.openlinkhub.enable).
+
 - [tranquil](https://tangled.org/tranquil.farm/tranquil-pds) is an ATProto PDS (personal data server) implementation in Rust. A featureful, spec conscious and community driven alternative to the Bluesky reference implementation PDS. Available as [services.tranquil-pds](#opt-services.tranquil-pds.enable).
 
 - [scx_loader](https://github.com/sched-ext/scx-loader), a system daemon and DBus-based loader for sched_ext schedulers. `scxctl` is the command-line client for interacting with the loader, allowing users to switch schedulers, modes, and arguments dynamically. Available as [services.scx-loader](#opt-services.scx-loader.enable)
diff --git a/nixos/modules/services/hardware/openlinkhub.md b/nixos/modules/services/hardware/openlinkhub.md
new file mode 100644
index 000000000000..543344c96f94
--- /dev/null
+++ b/nixos/modules/services/hardware/openlinkhub.md
@@ -0,0 +1,67 @@
+# OpenLinkHub {#module-services-openlinkhub}
+
+[OpenLinkHub](https://github.com/jurkovic-nikola/OpenLinkHub) is an open-source
+controller daemon for Corsair iCUE LINK hubs, AIOs and other supported HID/USB
+peripherals. It exposes a local web UI for device configuration and control.
+
+To enable OpenLinkHub, add the following to your {file}`configuration.nix`:
+
+```nix
+{
+  services.hardware.openlinkhub.enable = true;
+}
+```
+
+This starts the daemon as a system service under an unprivileged
+`openlinkhub` user, installs the shipped udev rules and grants the daemon
+access to matched Corsair devices via the `openlinkhub` group.
+
+## Web UI {#module-services-openlinkhub-web-ui}
+
+The web UI is served on `http://127.0.0.1:27003` by default. Both listen
+address and port are stored in {file}`/var/lib/openlinkhub/config.json` and
+must be changed through the UI (or by editing the file while the service is
+stopped). If you expose the UI on a non-loopback address, open the
+corresponding port in {option}`networking.firewall.allowedTCPPorts`
+yourself.
+
+## State and data {#module-services-openlinkhub-state}
+
+All runtime state lives in {file}`/var/lib/openlinkhub`:
+
+- {file}`config.json` — daemon settings, rewritten by the UI.
+- {file}`database/` — device presets, LCD images and language files.
+  Seeded from the package on first start and preserved across rebuilds and
+  restarts (the seed uses `cp -n`, so user changes are never overwritten).
+
+## SCUF gamepad emulation {#module-services-openlinkhub-uinput}
+
+SCUF gamepad emulation requires the `uinput` kernel module. It is normally
+autoloaded on access via the shipped udev rule. If it is not, set:
+
+```nix
+{
+  boot.kernelModules = [ "uinput" ];
+}
+```
+
+## Direct device access {#module-services-openlinkhub-group}
+
+Users who need direct access to Corsair devices outside the daemon (for
+example for debugging) can be added to the `openlinkhub` group:
+
+```nix
+{
+  users.users.alice.extraGroups = [ "openlinkhub" ];
+}
+```
+
+## Limitations {#module-services-openlinkhub-limitations}
+
+- **No declarative configuration.** The daemon owns and rewrites
+  {file}`config.json` at runtime, so no NixOS options are provided beyond
+  enabling the service. Configure through the web UI.
+- **No Home Manager module.** OpenLinkHub's user-space installation still
+  requires system-level udev rules, a system group and adding the user to
+  it — all root operations. A pure Home Manager module cannot provide a
+  working setup on its own.
diff --git a/nixos/modules/services/hardware/openlinkhub.nix b/nixos/modules/services/hardware/openlinkhub.nix
index 3c8f5e1efd90..0832fe84394a 100644
--- a/nixos/modules/services/hardware/openlinkhub.nix
+++ b/nixos/modules/services/hardware/openlinkhub.nix
@@ -1,7 +1,15 @@
-{ config, lib, pkgs, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 let
   cfg = config.services.hardware.openlinkhub;
 
+  # Upstream sets OWNER="openlinkhub" in the udev rule, which requires the daemon
+  # to run as root to take ownership of device nodes. We replace it with
+  # GROUP="openlinkhub" so the daemon can run as an unprivileged system user.
   udevRulesPkg = pkgs.runCommand "openlinkhub-udev-rules" { } ''
     install -Dm 644 \
       ${cfg.package}/etc/udev/rules.d/99-openlinkhub.rules \
@@ -12,33 +20,7 @@ let
 in
 {
   options.services.hardware.openlinkhub = {
-    enable = lib.mkEnableOption ''
-      OpenLinkHub, an open-source controller daemon for Corsair iCUE LINK
-      hubs, AIOs and other supported HID/USB peripherals.
-
-      The daemon exposes a local web UI on `http://127.0.0.1:27003` by
-      default. Both `listenAddress` and `listenPort` are configurable in
-      `/var/lib/openlinkhub/config.json` via the web UI; if you expose the
-      UI on a non-loopback address, open the corresponding port in
-      `networking.firewall.allowedTCPPorts` yourself.
-
-      All runtime configuration is owned by the daemon and persisted in
-      `/var/lib/openlinkhub/config.json`, which is rewritten whenever
-      settings change in the web UI. No declarative configuration options
-      are provided; edit settings through the UI or by stopping the service
-      and editing the JSON file directly.
-
-      Device presets, LCD images and language files are seeded from the
-      package into `/var/lib/openlinkhub/database/` on first start and are
-      preserved across rebuilds.
-
-      SCUF gamepad emulation requires the `uinput` kernel module, which is
-      normally autoloaded on access via the shipped udev rule. If not, set
-      `boot.kernelModules = [ "uinput" ]`.
-
-      Users who need direct device access outside the daemon (e.g. for
-      debugging) can be added to the `openlinkhub` group
-    '';
+    enable = lib.mkEnableOption "OpenLinkHub, a controller daemon for Corsair iCUE LINK devices, AIOs and hubs";
 
     package = lib.mkPackageOption pkgs "openlinkhub" { };
   };
@@ -54,15 +36,19 @@ in
     services.udev.packages = [ udevRulesPkg ];
 
     systemd.services.openlinkhub = {
-      description = "OpenLinkHub — Corsair iCUE LINK / AIO / Hub controller";
+      description = "OpenLinkHub - Corsair iCUE LINK / AIO / Hub controller";
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
       wants = [ "dev-usb.device" ];
 
       preStart = ''
+        # web/ and static/ live in the read-only store; symlink them into the
+        # writable StateDirectory so the daemon can serve them at runtime.
         ln -sfnT ${cfg.package}/opt/OpenLinkHub/web web
         ln -sfnT ${cfg.package}/opt/OpenLinkHub/static static
         mkdir -p database
+        # Seed the database on first start. -n (no-clobber) preserves user data
+        # (device profiles, settings) on subsequent restarts and rebuilds.
         cp -rn --no-preserve=mode,ownership \
           ${cfg.package}/opt/OpenLinkHub/database/. database/
         chmod -R u+w database
@@ -76,6 +62,9 @@ in
         User = "openlinkhub";
         Group = "openlinkhub";
         SupplementaryGroups = [ "input" ];
+        # Restart=always handles the residual race between udev rule application
+        # and first device open: if the daemon starts before GROUP="openlinkhub"
+        # is applied to a device node, it fails and retries after RestartSec.
         Restart = "always";
         RestartSec = "5s";
 
@@ -114,5 +103,8 @@ in
     };
   };
 
-  meta.maintainers = [ ];
+  meta = {
+    maintainers = [ ];
+    doc = ./openlinkhub.md;
+  };
 }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5e7a1a12a29c..29d2525aa368 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1270,6 +1270,7 @@ in
   openbao = runTest ./openbao.nix;
   opencloud = runTest ./opencloud.nix;
   openldap = runTest ./openldap.nix;
+  openlinkhub = runTest ./openlinkhub.nix;
   openresty-lua = runTest ./openresty-lua.nix;
   opensearch = discoverTests (import ./opensearch.nix);
   opensmtpd = handleTest ./opensmtpd.nix { };
diff --git a/nixos/tests/openlinkhub.nix b/nixos/tests/openlinkhub.nix
new file mode 100644
index 000000000000..41e730fb5e5b
--- /dev/null
+++ b/nixos/tests/openlinkhub.nix
@@ -0,0 +1,21 @@
+{ pkgs, ... }:
+{
+  name = "openlinkhub";
+  meta.maintainers = [ ];
+
+  nodes.machine =
+    { ... }:
+    {
+      services.hardware.openlinkhub.enable = true;
+    };
+
+  testScript = ''
+    machine.wait_for_unit("openlinkhub.service")
+    machine.wait_for_open_port(27003)
+    machine.succeed("curl -sfL http://127.0.0.1:27003/ >/dev/null")
+    machine.succeed("test -d /var/lib/openlinkhub/database")
+    machine.succeed(
+        "systemctl show -p User --value openlinkhub.service | grep -x openlinkhub"
+    )
+  '';
+}
