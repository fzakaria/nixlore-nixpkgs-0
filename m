From: "Kirill Samoylenkov" <geekiot@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/ergohaven-entropy: init module
Date: Sat, 13 Jun 2026 14:54:10 +0000
Message-ID: <531390.patch.5807eb21eea2@nixpkgs.nixlore.dev>
In-Reply-To: <531390@nixpkgs.nixlore.dev>
References: <531390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531390/commits/5807eb21eea2313092ad4a7a3bcd6146db65f348
X-GitHub-Login: geekiot-hub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 ++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/ergohaven-entropy.nix  | 35 +++++++++++++++++++
 3 files changed, 38 insertions(+)
 create mode 100644 nixos/modules/programs/ergohaven-entropy.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 5636d1553b88..034b4a9dfd62 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -66,6 +66,8 @@
 
 - [LXMD](https://github.com/markqvist/LXMF), a universal, distributed and secure messaging protocol for Reticulum. Available as [services.lxmd](#opt-services.lxmd.enable).
 
+- [Entropy](https://github.com/ergohaven/entropy), a configurator for programmable keyboards and input devices running Vial-QMK/RMK firmware. Available as [programs.entropy](#opt-programs.entropy.enable).
+
 ## Backward Incompatibilities {#sec-release-26.11-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1f58ba9b39be..d02c711b11bd 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -210,6 +210,7 @@
   ./programs/ente-auth.nix
   ./programs/environment.nix
   ./programs/envision.nix
+  ./programs/ergohaven-entropy.nix
   ./programs/evince.nix
   ./programs/extra-container.nix
   ./programs/fcast-receiver.nix
diff --git a/nixos/modules/programs/ergohaven-entropy.nix b/nixos/modules/programs/ergohaven-entropy.nix
new file mode 100644
index 000000000000..45cd9026f536
--- /dev/null
+++ b/nixos/modules/programs/ergohaven-entropy.nix
@@ -0,0 +1,35 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.entropy;
+  inherit (lib) mkIf;
+in
+{
+  options.programs.entropy = {
+    enable = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Enables the Entropy keyboard configurator and sets up necessary
+        udev rules for Vial-QMK/RMK compatible devices.
+        This allows configuring programmable keyboards without root privileges.
+        Ensure your user is a member of the 'plugdev' group after enabling.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    users.groups.plugdev = { };
+
+    environment.systemPackages = [ pkgs.ergohaven-entropy ];
+
+    services.udev.packages = [ pkgs.ergohaven-entropy ];
+
+    i18n.inputMethod.ibus.engines = [ pkgs.ergohaven-entropy ];
+  };
+}
