From: "Cedric Prezelin" <cedric.prezelin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/nvbroadcast: init module
Date: Fri, 03 Jul 2026 14:44:42 +0000
Message-ID: <538136.patch.e45f1ae8a029@nixpkgs.nixlore.dev>
In-Reply-To: <538136@nixpkgs.nixlore.dev>
References: <538136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538136/commits/e45f1ae8a029dcd92d7dbf3e8f169a482080828b
X-GitHub-Login: Tenshock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 nixos/doc/manual/redirects.json               |   3 +
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/programs/nvbroadcast.md         |  38 ++++++
 nixos/modules/programs/nvbroadcast.nix        | 112 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/nvbroadcast.nix                   |  27 +++++
 7 files changed, 184 insertions(+)
 create mode 100644 nixos/modules/programs/nvbroadcast.md
 create mode 100644 nixos/modules/programs/nvbroadcast.nix
 create mode 100644 nixos/tests/nvbroadcast.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index f46a3c58de6c..09c36f0c1775 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1899,6 +1899,9 @@
   "module-program-plotinus": [
     "index.html#module-program-plotinus"
   ],
+  "module-program-nvbroadcast": [
+    "index.html#module-program-nvbroadcast"
+  ],
   "module-programs-digitalbitbox": [
     "index.html#module-programs-digitalbitbox"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index e853143ae804..adf34c6d78a5 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -32,6 +32,8 @@
 
 - [compsize](https://github.com/kilobyte/compsize), setcap wrapper for `compsize` package, a cli utility to to inspect compression type/ratio on BTRFS filesystems. Available as [programs.compsize](#opt-programs.compsize.enable)
 
+- [NV Broadcast](https://github.com/Hkshoonya/nvidia-broadcast-linux), an AI-powered virtual camera and microphone application with background removal and noise cancellation. Available as [programs.nvbroadcast](#opt-programs.nvbroadcast.enable).
+
 - [tranquil](https://tangled.org/tranquil.farm/tranquil-pds) is an ATProto PDS (personal data server) implementation in Rust. A featureful, spec conscious and community driven alternative to the Bluesky reference implementation PDS. Available as [services.tranquil-pds](#opt-services.tranquil-pds.enable).
 
 - [Zerobyte](https://github.com/nicotsx/zerobyte), backup automation for self-hosters built on top of restic, with a web interface to schedule, manage and monitor encrypted backups. Available as [services.zerobyte](#opt-services.zerobyte.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 330103917c7e..dd7c489c3cfe 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -297,6 +297,7 @@
   ./programs/npm.nix
   ./programs/ns-usbloader.nix
   ./programs/nushell.nix
+  ./programs/nvbroadcast.nix
   ./programs/nvrs.nix
   ./programs/nxdumpclient.nix
   ./programs/oblogout.nix
diff --git a/nixos/modules/programs/nvbroadcast.md b/nixos/modules/programs/nvbroadcast.md
new file mode 100644
index 000000000000..56a0a551aace
--- /dev/null
+++ b/nixos/modules/programs/nvbroadcast.md
@@ -0,0 +1,38 @@
+# Nvbroadcast {#module-program-nvbroadcast}
+
+_Source:_ {file}`modules/programs/nvbroadcast.nix`
+
+_Upstream documentation:_ <https://github.com/Hkshoonya/nvidia-broadcast-linux>
+
+NV Broadcast — Unofficial NVIDIA Broadcast for Linux and other OS.
+AI-powered virtual camera with background removal, blur, replacement,
+video enhancement, and noise cancellation. GPU accelerated. Open source.
+
+To enable Nvbroadcast, add the following to your {file}`configuration.nix`:
+
+```nix
+{
+  programs.nvbroadcast.enable = true;
+}
+```
+
+If your system does not already configure the NVIDIA driver, enable the module's
+basic NVIDIA defaults and choose whether to use the open kernel module:
+
+```nix
+{
+  hardware.nvidia.open = true;
+
+  programs.nvbroadcast = {
+    enable = true;
+    nvidia.enable = true;
+  };
+}
+```
+
+The {option}`programs.nvbroadcast.nvidia.enable` option defaults to `false`, so
+existing NVIDIA configurations are left untouched.
+
+CUDA and TensorRT modes use Nvbroadcast's GUI-managed optional runtime
+installer. Runtime wheels are installed into a user-writable directory below XDG
+data state, not into the immutable Nix store.
diff --git a/nixos/modules/programs/nvbroadcast.nix b/nixos/modules/programs/nvbroadcast.nix
new file mode 100644
index 000000000000..9491eb36af44
--- /dev/null
+++ b/nixos/modules/programs/nvbroadcast.nix
@@ -0,0 +1,112 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.nvbroadcast;
+  boolToString = value: if value then "1" else "0";
+  escapedCardLabel = lib.escape [ "\\" "\"" ] cfg.v4l2loopback.cardLabel;
+in
+{
+  options.programs.nvbroadcast = {
+    enable = lib.mkEnableOption "nvbroadcast, an AI-powered virtual camera and microphone application";
+
+    package = lib.mkPackageOption pkgs "nvbroadcast" { };
+
+    nvidia.enable = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      example = true;
+      description = ''
+        Whether to enable basic NVIDIA driver defaults for nvbroadcast.
+      '';
+    };
+
+    pipewire.enable = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      example = false;
+      description = ''
+        Whether to enable PipeWire and its PulseAudio-compatible server with
+        default priority.
+      '';
+    };
+
+    v4l2loopback = {
+      enable = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        example = false;
+        description = ''
+          Whether to load and configure v4l2loopback for nvbroadcast virtual
+          camera output.
+        '';
+      };
+
+      videoNr = lib.mkOption {
+        type = lib.types.ints.unsigned;
+        default = 10;
+        example = 42;
+        description = ''
+          Video device number for the v4l2loopback output device.
+        '';
+      };
+
+      cardLabel = lib.mkOption {
+        type = lib.types.str;
+        default = "NVbroadcast";
+        example = "NVIDIA Broadcast";
+        description = ''
+          Label for the v4l2loopback output device.
+        '';
+      };
+
+      exclusiveCaps = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        example = false;
+        description = ''
+          Whether to enable exclusive capabilities for the v4l2loopback output
+          device.
+        '';
+      };
+
+      maxBuffers = lib.mkOption {
+        type = lib.types.ints.positive;
+        default = 4;
+        example = 8;
+        description = ''
+          Maximum number of buffers for the v4l2loopback output device.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    services.pipewire = lib.mkIf cfg.pipewire.enable {
+      enable = lib.mkDefault true;
+      pulse.enable = lib.mkDefault true;
+    };
+
+    boot = lib.mkIf cfg.v4l2loopback.enable {
+      extraModulePackages = [ config.boot.kernelPackages.v4l2loopback ];
+      kernelModules = [ "v4l2loopback" ];
+      extraModprobeConfig = ''
+        options v4l2loopback devices=1 video_nr=${toString cfg.v4l2loopback.videoNr} card_label="${escapedCardLabel}" exclusive_caps=${boolToString cfg.v4l2loopback.exclusiveCaps} max_buffers=${toString cfg.v4l2loopback.maxBuffers}
+      '';
+    };
+
+    hardware.graphics.enable = lib.mkIf cfg.nvidia.enable (lib.mkDefault true);
+    services.xserver.videoDrivers = lib.mkIf cfg.nvidia.enable (lib.mkDefault [ "nvidia" ]);
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [ Tenshock ];
+    doc = ./nvbroadcast.md;
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 31dad18555d5..48a3bb37ed1a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1338,6 +1338,7 @@ in
   ntpd-rs = runTest ./ntpd-rs.nix;
   nullmailer = runTest ./nullmailer.nix;
   nushell = runTest ./nushell.nix;
+  nvbroadcast = runTest ./nvbroadcast.nix;
   nvidia-container-toolkit = runTest ./nvidia-container-toolkit.nix;
   nvme-rs = runTest ./nvme-rs.nix;
   nvmetcfg = runTest ./nvmetcfg.nix;
diff --git a/nixos/tests/nvbroadcast.nix b/nixos/tests/nvbroadcast.nix
new file mode 100644
index 000000000000..d0121542a868
--- /dev/null
+++ b/nixos/tests/nvbroadcast.nix
@@ -0,0 +1,27 @@
+{ ... }:
+{
+  name = "nvbroadcast";
+
+  meta.timeout = 600;
+
+  nodes.machine =
+    { ... }:
+
+    {
+      programs.nvbroadcast = {
+        enable = true;
+        nvidia.enable = false;
+        pipewire.enable = false;
+        v4l2loopback.enable = false;
+      };
+
+      environment.variables.NVBROADCAST_SKIP_REQUIREMENTS_CHECK = "1";
+    };
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+    machine.succeed("test -x /run/current-system/sw/bin/nvbroadcast")
+    machine.succeed("nvbroadcast --help")
+    machine.succeed("nvbroadcast-vcam --help")
+  '';
+}
