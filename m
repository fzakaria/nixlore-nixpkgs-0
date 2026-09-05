From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixos/aerothemeplasma: init
Date: Sat, 05 Sep 2026 10:45:43 +0000
Message-ID: <560156.patch.54b5671bccc4@nixpkgs.nixlore.dev>
In-Reply-To: <560156@nixpkgs.nixlore.dev>
References: <560156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560156/commits/54b5671bccc4c3b34a1ff6c2a7c451d96b6e41c3
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/programs/aerothemeplasma.nix    | 104 +++++++++
 nixos/tests/aerothemeplasma.nix               | 216 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 pkgs/kde/default.nix                          |  19 +-
 6 files changed, 340 insertions(+), 3 deletions(-)
 create mode 100644 nixos/modules/programs/aerothemeplasma.nix
 create mode 100644 nixos/tests/aerothemeplasma.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 6776415f31da..1fd668603c6a 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -32,6 +32,8 @@
 
 - [compsize](https://github.com/kilobyte/compsize), setcap wrapper for `compsize` package, a cli utility to to inspect compression type/ratio on BTRFS filesystems. Available as [programs.compsize](#opt-programs.compsize.enable)
 
+- [AeroThemePlasma](https://gitgud.io/aeroshell/atp/aerothemeplasma), an alternative shell for KDE Plasma that aims to replicate the look and feel of Windows 7. Available as [programs.aerothemeplasma](#opt-programs.aerothemeplasma.enable).
+
 - [tranquil](https://tangled.org/tranquil.farm/tranquil-pds) is an ATProto PDS (personal data server) implementation in Rust. A featureful, spec conscious and community driven alternative to the Bluesky reference implementation PDS. Available as [services.tranquil-pds](#opt-services.tranquil-pds.enable).
 
 - [Cardwire](https://github.com/OpenGamingCollective/cardwire), a GPU manager for Linux that uses eBPF+LSM hooks to control GPUs. Available as [services.cardwired](#opt-services.cardwired.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e9931a91a6b2..16be95c70a6f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -163,6 +163,7 @@
   ./misc/wordlist.nix
   ./programs/_1password-gui.nix
   ./programs/_1password.nix
+  ./programs/aerothemeplasma.nix
   ./programs/alvr.nix
   ./programs/amnezia-vpn.nix
   ./programs/appgate-sdp.nix
diff --git a/nixos/modules/programs/aerothemeplasma.nix b/nixos/modules/programs/aerothemeplasma.nix
new file mode 100644
index 000000000000..cd089689b4e4
--- /dev/null
+++ b/nixos/modules/programs/aerothemeplasma.nix
@@ -0,0 +1,104 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.aerothemeplasma;
+
+  aeroKdePackages = pkgs.kdePackages.aerothemeplasmaPackages;
+in
+{
+  options.programs.aerothemeplasma = {
+    enable = lib.mkEnableOption null // {
+      description = ''
+        Whether to enable AeroThemePlasma.
+
+        This is a project which aims to recreate the look and feel of Windows 7
+        as much as possible on KDE Plasma, whilst adapting the design to fit in
+        with modern features provided by KDE Plasma and Linux.
+      '';
+    };
+
+    kwinComponents.enable = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = "Whether to install SMOD and the AeroShell KWin components.";
+    };
+
+    assets.enable = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = "Whether to install the unfree Windows 7 icon, cursor, and sound themes.";
+    };
+
+    uacAgent.enable = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = "Whether AeroThemePlasma sessions use the UAC Polkit Agent.";
+    };
+
+    sddm.enable = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = "Whether to use AeroThemePlasma's Windows 7 SDDM theme.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = config.services.desktopManager.plasma6.enable;
+        message = "programs.aerothemeplasma requires services.desktopManager.plasma6.enable = true.";
+      }
+    ];
+
+    environment.systemPackages = [
+      aeroKdePackages.aerothemeplasma
+      pkgs.kdePackages.qtstyleplugin-kvantum
+    ]
+    ++ lib.optionals cfg.kwinComponents.enable [
+      pkgs.kdePackages.smod
+      pkgs.kdePackages.aeroshell-kwin-components
+    ]
+    ++ lib.optionals cfg.assets.enable [
+      pkgs.kdePackages.aerothemeplasma-icons
+      pkgs.kdePackages.aerothemeplasma-sounds
+    ];
+
+    services.displayManager = {
+      sessionPackages = [ aeroKdePackages.aerothemeplasma ];
+
+      sddm = {
+        theme = lib.mkIf cfg.sddm.enable (
+          lib.mkOverride 900 "${aeroKdePackages.aerothemeplasma}/share/sddm/themes/sddm-theme-mod"
+        );
+
+        # The SDDM theme imports QtMultimedia, so add it to the greeter environment
+        extraPackages = lib.mkIf cfg.sddm.enable [ pkgs.kdePackages.qtmultimedia ];
+      };
+    };
+
+    # Stock sessions need stock libplasma, so select plasmashell by session
+    systemd.user.services.plasma-plasmashell = {
+      overrideStrategy = "asDropin";
+      serviceConfig.ExecStart = [
+        ""
+        ''/bin/sh -c "if [ \"$PLASMA_DEFAULT_SHELL\" = ${aeroKdePackages.aerothemeplasma.shellId} ]; then exec ${lib.getBin aeroKdePackages.plasma-workspace}/bin/plasmashell --no-respawn; else exec ${lib.getBin pkgs.kdePackages.plasma-workspace}/bin/plasmashell --no-respawn; fi"''
+      ];
+    };
+
+    # Stock sessions need KDE's agent, so select the polkit agent by session
+    systemd.user.services.plasma-polkit-agent = lib.mkIf cfg.uacAgent.enable {
+      overrideStrategy = "asDropin";
+      serviceConfig.ExecStart = [
+        ""
+        ''/bin/sh -c "if [ -n \"$USE_UAC_AGENT\" ]; then exec ${pkgs.kdePackages.aeroshell-uac-polkit-agent}/libexec/uac-polkit-agent; else exec ${pkgs.kdePackages.polkit-kde-agent-1}/libexec/polkit-kde-authentication-agent-1; fi"''
+      ];
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ aaravrav ];
+}
diff --git a/nixos/tests/aerothemeplasma.nix b/nixos/tests/aerothemeplasma.nix
new file mode 100644
index 000000000000..d73f7bd2d5bc
--- /dev/null
+++ b/nixos/tests/aerothemeplasma.nix
@@ -0,0 +1,216 @@
+# AeroThemePlasma "currently lacks full Wayland support", so test X11
+{ pkgs, ... }:
+
+let
+  evalModule =
+    {
+      enable,
+      plasma ? false,
+    }:
+    import ../lib/eval-config.nix {
+      system = null;
+      modules = [
+        {
+          boot.isContainer = true;
+          nixpkgs.config.allowUnfree = true;
+          nixpkgs.hostPlatform = "x86_64-linux";
+          system.stateVersion = "26.05";
+          programs.aerothemeplasma.enable = enable;
+          services.desktopManager.plasma6.enable = plasma;
+        }
+      ];
+    };
+
+  evaluates = args: (builtins.tryEval (evalModule args).config.system.build.toplevel.drvPath).success;
+
+  common =
+    { ... }:
+    {
+      imports = [ ./common/user-account.nix ];
+      nixpkgs.config.allowUnfree = true;
+      virtualisation.memorySize = 2047;
+      services.xserver.enable = true;
+      services.displayManager.sddm.enable = true;
+      services.desktopManager.plasma6.enable = true;
+      programs.aerothemeplasma.enable = true;
+    };
+
+  autoLogin = session: {
+    services.displayManager.defaultSession = session;
+    services.displayManager.autoLogin = {
+      enable = true;
+      user = "alice";
+    };
+  };
+in
+assert evaluates { enable = false; };
+assert !(evaluates { enable = true; });
+assert evaluates {
+  enable = true;
+  plasma = true;
+};
+{
+  name = "aerothemeplasma";
+  meta = {
+    maintainers = [ pkgs.lib.maintainers.aaravrav ];
+    # Hydra cannot build unfree assets, so disable this test there
+    hydraPlatforms = [ ];
+  };
+
+  enableOCR = true;
+
+  node.pkgsReadOnly = false;
+
+  nodes.machine =
+    { ... }:
+    {
+      imports = [
+        common
+        (autoLogin "aerothemeplasmax11")
+      ];
+      users.users.alice.extraGroups = [ "wheel" ];
+    };
+
+  nodes.stock =
+    { ... }:
+    {
+      imports = [
+        common
+        (autoLogin "plasmax11")
+      ];
+      programs.aerothemeplasma = {
+        assets.enable = false;
+        kwinComponents.enable = false;
+        sddm.enable = false;
+      };
+    };
+
+  # SDDM login automation is flaky, so test only the greeter
+  nodes.greeter =
+    { ... }:
+    {
+      imports = [ common ];
+      services.displayManager.defaultSession = "plasmax11";
+      programs.aerothemeplasma.uacAgent.enable = false;
+    };
+
+  testScript =
+    { nodes, ... }:
+    let
+      aeroPackage = pkgs.kdePackages.aerothemeplasmaPackages.aerothemeplasma;
+      aeroTheme = "${aeroPackage}/share/sddm/themes/sddm-theme-mod";
+      mismatchedLibplasma = pkgs.kdePackages.aerothemeplasma-libplasma.override {
+        libplasma = pkgs.kdePackages.libplasma.overrideAttrs {
+          version = "0";
+          __intentionallyOverridingVersion = true;
+        };
+      };
+      forkLibplasma = pkgs.kdePackages.aerothemeplasma-libplasma;
+      uacAgent = pkgs.kdePackages.aeroshell-uac-polkit-agent;
+      user = nodes.machine.users.users.alice;
+    in
+    assert !forkLibplasma.meta.broken;
+    assert mismatchedLibplasma.meta.broken;
+    assert builtins.hasAttr "plasma-polkit-agent" nodes.stock.systemd.user.services;
+    assert !(builtins.hasAttr "plasma-polkit-agent" nodes.greeter.systemd.user.services);
+    ''
+      def wait_for_shell(m):
+          m.wait_for_file("/run/user/1000/xauth_*")
+          m.wait_until_succeeds("test -s /run/user/1000/xauth_*")
+          m.succeed("xauth merge /run/user/1000/xauth_*")
+          m.succeed("su - ${user.name} -c 'xauth merge /run/user/1000/xauth_*'")
+          m.wait_until_succeeds("pgrep plasmashell")
+          m.wait_for_window("^Desktop ")
+
+      start_all()
+
+      with subtest("Wait for the AeroThemePlasma session"):
+          wait_for_shell(machine)
+
+      with subtest("Check plasmashell started with the AeroThemePlasma shell"):
+          machine.succeed(
+              "grep -z PLASMA_DEFAULT_SHELL=io.gitgud.wackyideas.desktop /proc/$(pgrep -o plasmashell)/environ"
+          )
+
+      with subtest("Check plasmashell loaded the forked libplasma"):
+          machine.succeed(
+              "grep -qF '${forkLibplasma}' /proc/$(pgrep -o plasmashell)/maps"
+          )
+
+      with subtest("Check packaged components and assets"):
+          machine.succeed(
+              "test -x '${aeroPackage}/bin/startatp-wayland'",
+              "test -x '${aeroPackage}/bin/atpootb-autostart'",
+              "test -f '${aeroPackage}/share/wayland-sessions/aerothemeplasma.desktop'",
+              "test -f '${aeroPackage}/lib/qt-6/qml/aeroshell/utils/qmldir'",
+              "grep -qxF 'Exec=${aeroPackage}/bin/atpootb-autostart' '${aeroPackage}/etc/xdg/autostart/x-atpootb.desktop'",
+              "grep -qxF 'Theme=Windows 7 Aero' '${aeroPackage}/etc/xdg/aerothemeplasma/kdeglobals'",
+              "grep -qxF 'Theme=Windows 7' '${aeroPackage}/etc/xdg/aerothemeplasma/kdeglobals'",
+              "grep -qxF 'cursorTheme=aero-drop' '${aeroPackage}/etc/xdg/aerothemeplasma/kcminputrc'",
+              "test -f '/run/current-system/sw/share/icons/Windows 7 Aero/index.theme'",
+              "test -f /run/current-system/sw/share/icons/aero-drop/index.theme",
+              "test -f '/run/current-system/sw/share/sounds/Windows 7/index.theme'",
+              "test -f '${uacAgent}/share/systemd/user/plasma-polkit-agent.service.d/uac-polkit-agent.conf'",
+          )
+
+      with subtest("Check KWin components are installed"):
+          machine.succeed(
+              "test -f /run/current-system/sw/lib/qt-6/plugins/org.kde.kdecoration3/org.smod.smod.so",
+              "test -f /run/current-system/sw/lib/qt-6/plugins/kwin/effects/plugins/aeroglassblur.so",
+              "test -f /run/current-system/sw/lib/plugins/kwin-x11/effects/plugins/aeroglassblur.so",
+          )
+
+      with subtest("Check the start menu and taskbar plasmoids loaded"):
+          machine.fail(
+              "journalctl -b | grep -E 'error loading (SevenStart|SevenTasks)|MenuRepresentation unavailable|Cannot assign to non-existent property'"
+          )
+
+      with subtest("Check the UAC agent registered as the session's polkit agent"):
+          machine.wait_until_succeeds("pgrep -f uac-polkit-agent")
+          machine.wait_until_succeeds(
+              "journalctl -b | grep -F 'uac-polkit-agent' | grep -q 'Listener online'"
+          )
+
+      with subtest("Check the AeroThemePlasma lock screen loads"):
+          machine.succeed(
+              "sudo -u alice env XDG_RUNTIME_DIR=/run/user/1000 DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/1000/bus busctl --user call org.freedesktop.ScreenSaver /ScreenSaver org.freedesktop.ScreenSaver Lock"
+          )
+          machine.wait_until_succeeds("pgrep -f kscreenlocker_greet")
+          machine.fail(
+              "journalctl -b | grep -F 'module \"aeroshell.utils\" is not installed'"
+          )
+
+      with subtest("Check the configured SDDM greeter renders"):
+          greeter.wait_until_succeeds("pgrep -f sddm-greeter")
+          greeter.succeed(
+              "grep -qxF 'Current=${aeroTheme}' /etc/sddm.conf.d/00-nixos.conf"
+          )
+          greeter.wait_for_text(r"(Password|alice|Alice)")
+          greeter.fail(
+              "journalctl -b | grep -iE 'could not load theme|module \"QtMultimedia\" is not installed'"
+          )
+
+      with subtest("Check the disabled options and stock session fallback"):
+          wait_for_shell(stock)
+          stock.fail(
+              "grep -qF '${forkLibplasma}' /proc/$(pgrep -o plasmashell)/maps"
+          )
+          stock.fail(
+              "grep -qxF 'Current=${aeroTheme}' /etc/sddm.conf.d/00-nixos.conf"
+          )
+          stock.fail(
+              "test -e /run/current-system/sw/lib/qt-6/plugins/org.kde.kdecoration3/org.smod.smod.so"
+          )
+          stock.fail(
+              "test -e /run/current-system/sw/lib/qt-6/plugins/kwin/effects/plugins/aeroglassblur.so"
+          )
+          stock.fail(
+              "test -e '/run/current-system/sw/share/icons/Windows 7 Aero/index.theme'"
+          )
+          stock.fail(
+              "test -e '/run/current-system/sw/share/sounds/Windows 7/index.theme'"
+          )
+          stock.wait_until_succeeds("pgrep -f polkit-kde-authentication-agent-1")
+          stock.fail("pgrep -f uac-polkit-agent")
+    '';
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 375c9bc60bc0..af9b4cb2f451 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -203,6 +203,7 @@ in
   activation-var = runTest ./activation/var.nix;
   actual = runTest ./actual.nix;
   adguardhome = runTest ./adguardhome.nix;
+  aerothemeplasma = runTestOn [ "x86_64-linux" ] ./aerothemeplasma.nix;
   aesmd = runTestOn [ "x86_64-linux" ] ./aesmd.nix;
   agate = runTest ./web-servers/agate.nix;
   agda = import ./agda {
diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index a93798925be7..8fc21461126c 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -97,6 +97,15 @@ let
         aerothemeplasma-icons = self.callPackage ./third-party/aerothemeplasma-icons { };
         aerothemeplasma-libplasma = self.callPackage ./third-party/aerothemeplasma-libplasma { };
         aerothemeplasma-sounds = self.callPackage ./third-party/aerothemeplasma-sounds { };
+
+        # Evaluators otherwise recurse through a second KDE package set, so hide the forked scope
+        aerothemeplasmaPackages = lib.dontRecurseIntoAttrs (
+          self.overrideScope (
+            _: _: {
+              libplasma = self.aerothemeplasma-libplasma;
+            }
+          )
+        );
         applet-window-buttons6 = self.callPackage ./third-party/applet-window-buttons6 { };
         dynamic-workspaces = self.callPackage ./third-party/dynamic-workspaces { };
         karousel = self.callPackage ./third-party/karousel { };
@@ -107,8 +116,12 @@ let
         wallpaper-engine-plugin = self.callPackage ./third-party/wallpaper-engine-plugin { };
       }
     );
+  scope = makeScopeWithSplicing' {
+    otherSplices = generateSplicesForMkScope "kdePackages";
+    f = allPackages;
+  };
 in
-makeScopeWithSplicing' {
-  otherSplices = generateSplicesForMkScope "kdePackages";
-  f = allPackages;
+scope
+// {
+  aerothemeplasma = scope.aerothemeplasmaPackages.aerothemeplasma;
 }
