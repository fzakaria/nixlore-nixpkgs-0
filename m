From: "Bram Duvigneau" <bram@bramd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/brltty: add initrd support
Date: Tue, 21 Jul 2026 22:43:34 +0000
Message-ID: <544358.patch.4891f211dc2f@nixpkgs.nixlore.dev>
In-Reply-To: <544358@nixpkgs.nixlore.dev>
References: <544358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544358/commits/4891f211dc2f809760f8b468ad9801a3826ddfa0
X-GitHub-Login: bramd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds services.brltty.initrd.enable, which runs BRLTTY inside the initrd so a
braille display works during early boot and, more importantly, in the initrd
emergency shell — where a blind user otherwise has no way to see what went
wrong.

It defaults to enabled whenever services.brltty is, since a braille user
almost always wants access as early as possible.

Only bin/brltty, the drivers and the tables are copied in, and the default
package disables everything not needed there, so those files reference nothing
but glibc. A minimal initrd grows from 28M to 29M.

Four details are load-bearing:

  * /run is mounted nodev. /dev/bus/usb is not populated this early, so BRLTTY
    falls back to mounting its own usbfs and must be able to create device
    nodes; without a dev-capable submount it never reaches the display,
    regardless of how long it probes.

  * The service is also wanted by emergency.target and rescue.target.
    initrd.target is never reached when booting into those, which are exactly
    the cases this exists for.

  * BRLTTY is stopped with -C before switch-root, so the instance of the booted
    system can claim the display.

  * BRLTTY starts quietly. It only acts on SIGTERM once a message has left the
    display, so its 4 s start-up banner delayed switch-root, and a key press
    during it holds the message indefinitely. TimeoutStopSec caps the wait for
    any other held message.

Modelled on BRLTTY's own dracut module (Initramfs/Dracut in the source
tarball), including its choice of screen driver, disabling speech, enabling
braille keyboard input so the emergency shell can be typed at, and loading
uinput (which BRLTTY injects keystrokes through). Braille-display USB modules
cannot be left to boot.initrd.availableKernelModules: nixos-generate-config
only detects USB mass-storage and HID boot-keyboard devices, and a braille
display is neither.

Assisted-by: Claude Code (Claude Opus 4.8, claude-opus-4-8)
Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/services/hardware/brltty.nix    | 205 ++++++++++++++++--
 2 files changed, 185 insertions(+), 22 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 3f48d6958826..2cf4a2580b4a 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -677,6 +677,8 @@
 
 - The Xen Project Hypervisor has been [updated to version 4.22](https://wiki.xenproject.org/wiki/Xen_Project_4.22_Release_Notes), after [version 4.21](https://wiki.xenproject.org/wiki/Xen_Project_4.21_Release_Notes) was skipped in 26.05. The module now has a separate option to customise the OCaml-based Xen Store Daemon package, `virtualisation.xen.store.package`.
 
+- [services.brltty.initrd](#opt-services.brltty.initrd.enable) has been added, which runs BRLTTY inside the initrd so that a braille display is usable during early boot and in the initrd emergency shell. It is enabled by default whenever [services.brltty](#opt-services.brltty.enable) is enabled.
+
 - The `shell_interact()` function on interactive runs of NixOS VM tests has been deprecated. Use the SSH backdoor instead.
 
 - NixOS tests using `systemd-nspawn` containers now support graphical X11 applications, including keyboard input, screenshots, and OCR. The [interactive test driver](#sec-nixos-test-interactive-graphical) opens each container's default X11 display in TigerVNC for observation and input.
diff --git a/nixos/modules/services/hardware/brltty.nix b/nixos/modules/services/hardware/brltty.nix
index 95245d584d18..e438b84a5036 100644
--- a/nixos/modules/services/hardware/brltty.nix
+++ b/nixos/modules/services/hardware/brltty.nix
@@ -33,32 +33,193 @@ in
       description = "Whether to enable the BRLTTY daemon.";
     };
 
-  };
+    services.brltty.initrd = {
 
-  config = lib.mkIf cfg.enable {
-    users.users.brltty = {
-      description = "BRLTTY daemon user";
-      group = "brltty";
-      isSystemUser = true;
-    };
-    users.groups = {
-      brltty = { };
-      brlapi = { };
-    };
+      enable = lib.mkOption {
+        type = lib.types.bool;
+        default = cfg.enable;
+        defaultText = lib.literalExpression "config.services.brltty.enable";
+        description = ''
+          Whether to run BRLTTY in the initrd, so that a braille display is
+          usable during early boot and in the initrd emergency shell.
 
-    systemd.services."brltty@".serviceConfig = {
-      ExecStartPre = "!${genApiKey}";
-    };
+          Defaults to enabled whenever BRLTTY is, since a braille user almost
+          always wants access as early as possible.
+        '';
+      };
+
+      package = lib.mkOption {
+        type = lib.types.package;
+        default = pkgs.brltty.override {
+          alsaSupport = false;
+          bluetoothSupport = false;
+          polkitSupport = false;
+          pythonSupport = false;
+          systemdSupport = false;
+          tclSupport = false;
+        };
+        defaultText = lib.literalExpression ''
+          pkgs.brltty.override {
+            alsaSupport = false;
+            bluetoothSupport = false;
+            polkitSupport = false;
+            pythonSupport = false;
+            systemdSupport = false;
+            tclSupport = false;
+          }
+        '';
+        description = ''
+          The BRLTTY package to use in the initrd.
+
+          The default disables everything that is not needed to drive a display
+          there. Only `bin/brltty`, the drivers and the tables are copied into
+          the initrd, and with these options those reference nothing but glibc,
+          so the initrd grows by a few megabytes rather than by BRLTTY's full
+          closure.
+
+          Note that Bluetooth is disabled: supporting it in the initrd would
+          require copying the link keys of all paired devices into the image.
+        '';
+      };
 
-    # Install all upstream-provided files
-    systemd.packages = [ pkgs.brltty ];
-    systemd.tmpfiles.packages = [ pkgs.brltty ];
-    services.udev.packages = [ pkgs.brltty ];
-    environment.systemPackages = [ pkgs.brltty ];
+      kernelModules = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
+        default = [ "uinput" ];
+        example = [
+          "ftdi_sio"
+          "cp210x"
+        ];
+        description = ''
+          Kernel modules to load in the initrd.
+
+          `uinput` is what BRLTTY uses to inject keystrokes, so it is required
+          for typing on the braille display's own keyboard.
+
+          USB displays, HID ones included, need no extra module with the
+          default package: it is built without udev, and therefore without
+          BRLTTY's hidraw support, so BRLTTY drives them directly through
+          usbfs. Only if you override the package with `systemdSupport = true`
+          do HID displays go through hidraw, which needs `usbhid` and
+          `hid_generic` here.
+
+          These cannot be left to [](#opt-boot.initrd.availableKernelModules):
+          `nixos-generate-config` only adds a USB device's driver there if it is
+          mass storage or a HID *boot keyboard*, and a braille display is
+          neither, so its module is generally not detected at install time.
+
+          A **USB-serial display** (still common) instead needs its USB-serial
+          converter's driver, and it must be added here explicitly — the same
+          detection gap applies. Which driver depends on the converter, e.g.
+          `ftdi_sio`, `cp210x`, `ch341` or `pl2303`; `lsusb`/`dmesg` with the
+          display plugged in on a running system will show which one binds. Old
+          real RS-232 (`/dev/ttyS*`) displays need no extra module.
+
+          `pcspkr` is not included by default because it only provides BRLTTY's
+          alert tones and many machines have no PC speaker; add it here if you
+          want them.
+        '';
+      };
+
+    };
 
-    # Add missing WantedBys (see issue #81138)
-    systemd.paths.brltty.wantedBy = targets;
-    systemd.paths."brltty@".wantedBy = targets;
   };
 
+  config = lib.mkMerge [
+
+    (lib.mkIf cfg.enable {
+      users.users.brltty = {
+        description = "BRLTTY daemon user";
+        group = "brltty";
+        isSystemUser = true;
+      };
+      users.groups = {
+        brltty = { };
+        brlapi = { };
+      };
+
+      systemd.services."brltty@".serviceConfig = {
+        ExecStartPre = "!${genApiKey}";
+      };
+
+      # Install all upstream-provided files
+      systemd.packages = [ pkgs.brltty ];
+      systemd.tmpfiles.packages = [ pkgs.brltty ];
+      services.udev.packages = [ pkgs.brltty ];
+      environment.systemPackages = [ pkgs.brltty ];
+
+      # Add missing WantedBys (see issue #81138)
+      systemd.paths.brltty.wantedBy = targets;
+      systemd.paths."brltty@".wantedBy = targets;
+    })
+
+    (lib.mkIf cfg.initrd.enable {
+      boot.initrd.kernelModules = cfg.initrd.kernelModules;
+
+      boot.initrd.systemd.storePaths = [
+        "${cfg.initrd.package}/bin/brltty"
+        "${cfg.initrd.package}/lib/brltty"
+        "${cfg.initrd.package}/etc/brltty"
+      ];
+
+      # /dev/bus/usb is not populated this early, so BRLTTY falls back to
+      # mounting its own usbfs and needs somewhere it is allowed to create
+      # device nodes. /run is mounted nodev, but a submount need not be.
+      boot.initrd.systemd.mounts = [
+        {
+          what = "tmpfs";
+          where = "/run/brltty";
+          type = "tmpfs";
+          options = "dev,mode=755";
+          unitConfig.DefaultDependencies = false;
+        }
+      ];
+
+      boot.initrd.systemd.services.brltty = {
+        description = "Braille Device Support (initrd)";
+        # Also emergency and rescue: initrd.target is never reached when
+        # booting into those, which are precisely the situations where a
+        # braille display is needed most.
+        wantedBy = [
+          "initrd.target"
+          "emergency.target"
+          "rescue.target"
+        ];
+        after = [
+          "systemd-udevd.service"
+          "run-brltty.mount"
+        ];
+        requires = [ "run-brltty.mount" ];
+        unitConfig.DefaultDependencies = false;
+        environment = {
+          # The Linux console screen driver; nothing else is usable here.
+          BRLTTY_SCREEN_DRIVER = "lx";
+          # Speech drivers behave poorly in an initrd, and this build has no
+          # sound support anyway.
+          BRLTTY_SPEECH_DRIVER = "no";
+          # Allow typing on the display's own keyboard, so the initrd
+          # emergency shell can actually be used.
+          BRLTTY_OVERRIDE_PREFERENCE = "braille-keyboard-enabled=yes,braille-input-mode=text";
+          BRLTTY_WRITABLE_DIRECTORY = "/run/brltty";
+          BRLTTY_PID_FILE = "/run/brltty/brltty.pid";
+          # Skip the start-up banner: BRLTTY only acts on SIGTERM once a message
+          # has left the display, so the banner would delay switch-root.
+          BRLTTY_QUIET = "yes";
+        };
+        serviceConfig = {
+          Type = "simple";
+          # -E: honour the environment above. -n: stay in the foreground.
+          ExecStart = "${cfg.initrd.package}/bin/brltty -E -n";
+          # Release the display before switch-root so that the BRLTTY instance
+          # of the booted system can claim it.
+          ExecStop = "${cfg.initrd.package}/bin/brltty -E -C";
+          Restart = "no";
+          # Any other message held on the display (e.g. after a key press)
+          # would otherwise block switch-root for the default stop timeout.
+          TimeoutStopSec = "5s";
+        };
+      };
+    })
+
+  ];
+
 }
