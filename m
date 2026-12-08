From: "Gavriel-N6" <gavrinisim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/auto-upgrade: reject reboot windows with equal bounds
Date: Tue, 08 Dec 2026 12:11:27 +0000
Message-ID: <599213.patch.fa9b236fe472@nixpkgs.nixlore.dev>
In-Reply-To: <599213@nixpkgs.nixlore.dev>
References: <599213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599213/commits/fa9b236fe472c06c1173ca53f278ff9997faf5c9
X-GitHub-Login: Gavriel-N6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex 0.174.0-alpha.17 (gpt-6.2-sol)
---
 .../manual/release-notes/rl-2705.section.md   |  3 ++
 nixos/modules/tasks/auto-upgrade.nix          |  9 ++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/auto-upgrade-reboot-window.nix    | 46 +++++++++++++++++++
 4 files changed, 59 insertions(+)
 create mode 100644 nixos/tests/auto-upgrade-reboot-window.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f5dfe90c7fbb..95db07c049c9 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -24,6 +24,9 @@
 
 - `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
 
+- When automatic upgrades and [](#opt-system.autoUpgrade.allowReboot) are enabled, [](#opt-system.autoUpgrade.rebootWindow) now requires different lower and upper bounds.
+  Set `system.autoUpgrade.rebootWindow = null;` to allow reboots at any time, or specify two different times for a restricted window.
+
 - `services.prosody.muc.*.roomDefaultPublic` now defaults to `false` instead of `true` to match the upstream Prosody default (`muc_room_default_public`).
   Newly created MUC rooms will no longer be publicly listed by default unless explicitly configured.
   Set `roomDefaultPublic = true;` on your MUC component(s) to restore the previous behavior.
diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index a60fa6732406..5c54f03550e9 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -144,6 +144,7 @@ in
           immediately after the upgrade finishes.
 
           This option only has an effect when {option}`allowReboot` is enabled.
+          When it takes effect, the lower and upper bounds must be different.
           The default value of `null` means that reboots are allowed at any time.
 
           If the system should be rebooted but the time window is missed,
@@ -222,6 +223,14 @@ in
           The option 'system.autoUpgrade.runGarbageCollection = true' requires 'nix.enable = true'.
         '';
       }
+      {
+        assertion =
+          (cfg.allowReboot && cfg.rebootWindow != null) -> cfg.rebootWindow.lower != cfg.rebootWindow.upper;
+        message = ''
+          The lower and upper bounds of 'system.autoUpgrade.rebootWindow' must be different.
+          To allow reboots at any time, set 'system.autoUpgrade.rebootWindow' to null.
+        '';
+      }
     ];
 
     system.autoUpgrade.flags = (
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index af6ef0de25b8..ba8e8bf21509 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -312,6 +312,7 @@ in
   auth-mysql = runTest ./auth-mysql.nix;
   authelia = runTest ./authelia.nix;
   auto-cpufreq = runTest ./auto-cpufreq.nix;
+  auto-upgrade-reboot-window = import ./auto-upgrade-reboot-window.nix { inherit pkgs; };
   autobrr = runTest ./autobrr.nix;
   autofs = runTest ./autofs.nix;
   autopush-rs = runTest ./autopush-rs.nix;
diff --git a/nixos/tests/auto-upgrade-reboot-window.nix b/nixos/tests/auto-upgrade-reboot-window.nix
new file mode 100644
index 000000000000..c3c32d054814
--- /dev/null
+++ b/nixos/tests/auto-upgrade-reboot-window.nix
@@ -0,0 +1,46 @@
+{
+  pkgs,
+  lib ? pkgs.lib,
+}:
+
+let
+  failedAssertions =
+    rebootWindow: overrides:
+    let
+      system = pkgs.nixos {
+        boot.loader.grub.enable = false;
+        fileSystems."/" = {
+          device = "none";
+          fsType = "tmpfs";
+        };
+        system.stateVersion = lib.trivial.release;
+        system.autoUpgrade = {
+          enable = true;
+          allowReboot = true;
+          inherit rebootWindow;
+        }
+        // overrides;
+      };
+    in
+    map (entry: entry.message) (lib.filter (entry: !entry.assertion) system.config.assertions);
+
+  equalBounds = {
+    lower = "05:00";
+    upper = "05:00";
+  };
+in
+assert lib.any (lib.hasInfix "system.autoUpgrade.rebootWindow") (failedAssertions equalBounds { });
+assert failedAssertions equalBounds { allowReboot = false; } == [ ];
+assert failedAssertions equalBounds { enable = false; } == [ ];
+assert failedAssertions null { } == [ ];
+assert
+  failedAssertions {
+    lower = "01:00";
+    upper = "05:00";
+  } { } == [ ];
+assert
+  failedAssertions {
+    lower = "23:00";
+    upper = "05:00";
+  } { } == [ ];
+pkgs.emptyFile
