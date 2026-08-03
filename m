From: "Zack Weinberg" <zack@owlfolio.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] services/chrony: new option `keyFile`
Date: Mon, 03 Aug 2026 18:54:04 +0000
Message-ID: <548902.patch.0dab382ee5cf@nixpkgs.nixlore.dev>
In-Reply-To: <548902@nixpkgs.nixlore.dev>
References: <548902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548902/commits/0dab382ee5cfa44f5f379e39d4fb9ff8f66f0e75
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For people who actually need it, this makes chrony’s symmetric packet
authentication feature usable.  For everyone else, it eliminates an
annoying warning message from chronyd on every boot.

Fixes #445035.
---
 .../manual/release-notes/rl-2611.section.md   |  4 ++++
 .../services/networking/ntp/chrony.nix        | 24 ++++++++++++++++---
 2 files changed, 25 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index e9def64cc19a..b35aa9bd47bc 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -537,6 +537,10 @@ The above example can be migrated via the following structured code block:
 - The implementation of [`services.btrfs.autoScrub`](#opt-services.btrfs.autoScrub.enable) has been refactored to use systemd templates.
   As part of this change, mountpoints to be scrubbed are now automatically mounted (if not already mounted) when the unit is started.
 
+- `services.chrony` now offers an option to control the location of the file containing symmetric packet authentication keys, [`services.chrony.keyFile`](#opt-services.chrony.keyFile).  By default, symmetric packet authentication is turned off (public NTP pools do not use this feature of the protocol) and regardless of how the option is set, the module will no longer create an empty keyfile.
+   If you manually added keys to the empty file that older versions of this module would create, you will need to set the option, or the keys will not be used.  You should also move the file to a more suitable location, and verify it has appropriate permissions; for security reasons, it’s not supposed to be inside the chrony state directory, and the chrony service user is not supposed to be able to modify it.
+   If the file [`${services.chrony.directory}`](#opt-services.chrony.directory)`/chrony.keys` (usually `/var/lib/chrony/chrony.keys`) exists and is empty, it is safe to delete it after the upgrade.
+
 - `services.plausible` can now again seed an initial admin user declaratively via [`services.plausible.adminUser.email`](#opt-services.plausible.adminUser.email).
   This makes fully declarative deployments safer: Otherwise the user needed to either accept Plausible's unauthenticated "first launch" setup wizard, which lets anyone reaching the instance create the first admin account, or do more work (deploying with NixOS's default binding to `localhost` without exposing it publicly, going through the wizard, and then deploying Plausible exposed to the Internet).
   This option was previously removed with NixOS 25.05 due to an upstream Plausible change making declarative admin creation more difficult, but this change re-implements the admin creation directly.
diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
index 628fb09ed156..62332974580c 100644
--- a/nixos/modules/services/networking/ntp/chrony.nix
+++ b/nixos/modules/services/networking/ntp/chrony.nix
@@ -11,7 +11,6 @@ let
 
   stateDir = cfg.directory;
   driftFile = "${stateDir}/chrony.drift";
-  keyFile = "${stateDir}/chrony.keys";
   rtcFile = "${stateDir}/chrony.rtc";
 
   configFile = pkgs.writeText "chrony.conf" ''
@@ -31,7 +30,7 @@ let
     ${lib.optionalString cfg.makestep.enable "makestep ${toString cfg.makestep.threshold} ${toString cfg.makestep.limit}"}
 
     driftfile ${driftFile}
-    keyfile ${keyFile}
+    ${lib.optionalString (cfg.keyFile != null && cfg.keyFile != "") "keyfile ${cfg.keyFile}"}
     ${lib.optionalString (cfg.enableRTCTrimming) "rtcfile ${rtcFile}"}
     ${lib.optionalString (cfg.enableNTS) "ntsdumpdir ${stateDir}"}
 
@@ -152,6 +151,26 @@ in
         '';
       };
 
+      keyFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        description = ''
+          Absolute pathname of a file containing NTP packet authentication keys.
+
+          Because these keys are shared secrets, chronyd requires this file to be owned by
+          root (*not* the chrony user), writable only by root, and readable only by root
+          and the chrony group.  Also, it should *not* be stored within chrony's state
+          directory ([](#opt-services.chrony.directory)), because the chrony user can
+          clobber any file in this directory, regardless of ownership.
+
+          ::: {.note}
+          Packet authentication keys have to be shared with all configured NTP servers.
+          If you're not running your own private NTP pool, you probably want the
+          [](#opt-services.chrony.enableNTS) option instead.
+          :::
+        '';
+      };
+
       initstepslew = {
         enabled = lib.mkOption {
           type = lib.types.bool;
@@ -271,7 +290,6 @@ in
     systemd.tmpfiles.rules = [
       "d ${stateDir} 0750 chrony chrony - -"
       "f ${driftFile} 0640 chrony chrony - -"
-      "f ${keyFile} 0640 root chrony - -"
     ]
     ++ lib.optionals cfg.enableRTCTrimming [
       "f ${rtcFile} 0640 chrony chrony - -"
