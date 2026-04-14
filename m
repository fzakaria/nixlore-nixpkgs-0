From: "Leu" <61083894+leuflatworm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/plasma6-mobile: add module
Date: Tue, 14 Apr 2026 17:12:10 +0000
Message-ID: <510025.patch.b25d8445d0f8@nixpkgs.nixlore.dev>
In-Reply-To: <510025@nixpkgs.nixlore.dev>
References: <510025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510025/commits/b25d8445d0f832113920d607fa505f8ca1966f5e
X-GitHub-Login: leuflatworm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add services.desktopManager.plasma6.mobile.enable option providing
the Plasma 6 Mobile shell as a session on top of plasma6.

The module:
- Enables Plasma 6 as a dependency
- Installs plasma-mobile and plasma-keyboard (required) plus the
  Plasma Mobile Gear application suite (opt-out via
  environment.plasma6.mobile.excludePackages)
- Sets plasma-mobile as the default display manager session
  (mkOverride 900 to defer to plasma6's mkDefault "plasma")
- Enables PipeWire + pulse bridge (plasmashell crashes without
  a PulseAudio-compatible sound server)
- Enables Bluetooth, NetworkManager, and IIO sensors for mobile
  hardware (all mkDefault, user-overridable)
- Warns if no PulseAudio-compatible sound server is configured

Replaces the stalled Plasma 5 mobile module removed in #430298.
Resolves the on-screen keyboard issue tracked in #432702.

Tested on Panasonic TOUGHBOOK FZ-G2 (touchscreen, Bluetooth,
accelerometer, WiFi) with NixOS unstable.
---
 .../manual/release-notes/rl-2605.section.md   |  4 +
 .../desktop-managers/plasma6-mobile.nix       | 94 +++++++++++++++++++
 .../services/x11/desktop-managers/default.nix |  1 +
 3 files changed, 99 insertions(+)
 create mode 100644 nixos/modules/services/desktop-managers/plasma6-mobile.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 1f9e5f780491..d724aabdf6c4 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -54,6 +54,10 @@
 
 - [knot-resolver](https://www.knot-resolver.cz/) in version 6. Available as `services.knot-resolver`. A module for knot-resolver 5 was already available as `services.kresd`.
 
+- [Plasma Mobile 6](https://plasma-mobile.org/), KDE's mobile shell
+  for smartphones and tablets, built on top of Plasma 6. Available as
+  [services.desktopManager.plasma6.mobile](#opt-services.desktopManager.plasma6.mobile.enable).
+
 - [ImmichFrame](https://immichframe.dev/), display your photos from Immich as a digital photo frame. Available as `services.immichframe`.
 
 - [PdfDing](https://www.pdfding.com/), manage, view and edit your PDFs seamlessly on all your devices wherever you are. Available as [services.pdfding](#opt-services.pdfding.enable).
diff --git a/nixos/modules/services/desktop-managers/plasma6-mobile.nix b/nixos/modules/services/desktop-managers/plasma6-mobile.nix
new file mode 100644
index 000000000000..0d786bfd18d6
--- /dev/null
+++ b/nixos/modules/services/desktop-managers/plasma6-mobile.nix
@@ -0,0 +1,94 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+
+let
+  cfg = config.services.desktopManager.plasma6.mobile;
+  inherit (lib)
+    mkDefault
+    mkEnableOption
+    mkIf
+    mkOption
+    types
+    ;
+  inherit (pkgs) kdePackages;
+in
+{
+  options.services.desktopManager.plasma6.mobile = {
+    enable = mkEnableOption "Plasma Mobile shell (Plasma 6)";
+  };
+
+  options.environment.plasma6.mobile.excludePackages = mkOption {
+    description = "List of Plasma Mobile packages to exclude from the default installation.";
+    type = types.listOf types.package;
+    default = [ ];
+    example = lib.literalExpression "[ pkgs.kdePackages.kclock ]";
+  };
+
+  config = mkIf cfg.enable {
+    services.desktopManager.plasma6.enable = mkDefault true;
+
+    # plasmashell crashes without a PulseAudio-compatible sound server.
+    warnings =
+      lib.optionals
+        (
+          !(
+            config.services.pulseaudio.enable
+            || (config.services.pipewire.enable && config.services.pipewire.pulse.enable)
+          )
+        )
+        [
+          ''
+            Plasma Mobile requires a PulseAudio-compatible sound server.
+            Without one, plasmashell will crash on startup.
+            Enable services.pipewire with services.pipewire.pulse.enable = true,
+            or enable services.pulseaudio.
+          ''
+        ];
+
+    services.pipewire.enable = mkDefault true;
+    services.pipewire.pulse.enable = mkDefault true;
+
+    environment.systemPackages =
+      let
+        requiredPackages = with kdePackages; [
+          plasma-mobile
+          plasma-keyboard # .desktop file referenced by envmanager's kwinrc InputMethod
+        ];
+        optionalPackages = with kdePackages; [
+          alligator
+          audiotube
+          calindori
+          kalk
+          kasts
+          kclock
+          keysmith
+          koko
+          kongress
+          krecorder
+          ktrip
+          kweather
+          plasma-dialer
+          qmlkonsole
+          spacebar
+        ];
+      in
+      requiredPackages
+      ++ utils.removePackagesByName optionalPackages config.environment.plasma6.mobile.excludePackages;
+
+    services.displayManager = {
+      sessionPackages = [ kdePackages.plasma-mobile ];
+      defaultSession = lib.mkOverride 900 "plasma-mobile";
+    };
+    services.displayManager.sddm.settings.General.InputMethod = mkDefault "qtvirtualkeyboard";
+
+    hardware.bluetooth.enable = mkDefault true;
+    networking.networkmanager.enable = mkDefault true;
+    hardware.sensor.iio.enable = mkDefault true;
+  };
+  meta.maintainers = with lib.maintainers; [ leuflatworm ];
+}
diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
index 7ff8cabe244a..55fab41b3895 100644
--- a/nixos/modules/services/x11/desktop-managers/default.nix
+++ b/nixos/modules/services/x11/desktop-managers/default.nix
@@ -27,6 +27,7 @@ in
     ./phosh.nix
     ./xfce.nix
     ../../desktop-managers/plasma6.nix
+    ../../desktop-managers/plasma6-mobile.nix
     ./lumina.nix
     ./lxqt.nix
     ./enlightenment.nix
