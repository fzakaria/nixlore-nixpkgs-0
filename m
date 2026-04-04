From: "wetrustinprize" <me@wetrustinprize.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/audio-share: init module
Date: Sat, 04 Apr 2026 21:45:21 +0000
Message-ID: <506760.patch.c5f5eb248436@nixpkgs.nixlore.dev>
In-Reply-To: <506760@nixpkgs.nixlore.dev>
References: <506760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506760/commits/c5f5eb2484360fd74dd43c87371b29b97def8c76
X-GitHub-Login: wetrustinprize
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                |  1 +
 nixos/modules/services/audio/audio-share.nix | 55 ++++++++++++++++++++
 nixos/tests/all-tests.nix                    |  1 +
 nixos/tests/audio-share.nix                  | 36 +++++++++++++
 pkgs/by-name/au/audio-share/package.nix      |  6 +--
 5 files changed, 96 insertions(+), 3 deletions(-)
 create mode 100644 nixos/modules/services/audio/audio-share.nix
 create mode 100644 nixos/tests/audio-share.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 10d04094dd74..a00e1338b45b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -425,6 +425,7 @@
   ./services/amqp/activemq/default.nix
   ./services/amqp/rabbitmq.nix
   ./services/audio/alsa.nix
+  ./services/audio/audio-share.nix
   ./services/audio/botamusique.nix
   ./services/audio/gmediarender.nix
   ./services/audio/gonic.nix
diff --git a/nixos/modules/services/audio/audio-share.nix b/nixos/modules/services/audio/audio-share.nix
new file mode 100644
index 000000000000..eb605a1f4b88
--- /dev/null
+++ b/nixos/modules/services/audio/audio-share.nix
@@ -0,0 +1,55 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}: let
+  cfg = config.services.audio-share;
+  inherit
+    (lib)
+    maintainers
+    getExe
+    mkEnableOption
+    mkPackageOption
+    mkIf
+    mkOption
+    ;
+  inherit
+    (lib.types)
+    bool
+    listOf
+    str
+    ;
+in {
+  options.services.audio-share = {
+    enable = mkEnableOption "audio-share";
+    package = mkPackageOption pkgs "audio-share" {};
+    openFirewall = mkOption {
+      description = "Open port in the firewall.";
+      type = bool;
+      default = false;
+    };
+    extraArgs = mkOption {
+      type = listOf str;
+      default = [];
+      description = "Extra command-line arguments.";
+    };
+  };
+  config = mkIf cfg.enable {
+    environment.systemPackages = [cfg.package];
+    systemd.user.services."audio-share" = {
+      description = "audio-share";
+      after = ["pipewire.service" "sound.target"];
+      wants = ["sound.target"];
+      wantedBy = ["default.target"];
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = "${getExe cfg.package} -b";
+        Restart = "on-failure";
+      };
+    };
+    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [65530];
+    networking.firewall.allowedUDPPorts = mkIf cfg.openFirewall [65530];
+  };
+  meta.maintainers = with maintainers; [wetrustinprize];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 603f647f0402..2d818812d6ef 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -235,6 +235,7 @@ in
   attr = pkgs.callPackage ./attr.nix { };
   atuin = runTest ./atuin.nix;
   audiobookshelf = runTest ./audiobookshelf.nix;
+  audio-share = runTest ./audio-share.nix;
   audit = runTest ./audit.nix;
   audit-testsuite = runTest ./audit-testsuite.nix;
   auth-mysql = runTest ./auth-mysql.nix;
diff --git a/nixos/tests/audio-share.nix b/nixos/tests/audio-share.nix
new file mode 100644
index 000000000000..891288d3676f
--- /dev/null
+++ b/nixos/tests/audio-share.nix
@@ -0,0 +1,36 @@
+{lib, ...}: {
+  name = "audio-share";
+  nodes = {
+    machine_default = {...}: {
+      imports = [./common/x11.nix];
+
+      users.users.alice = {
+        isNormalUser = true;
+        extraGroups = ["audio" "video"];
+      };
+
+      services.pipewire = {
+        enable = true;
+        pulse.enable = true;
+        alsa.enable = true;
+      };
+
+      security.rtkit.enable = true;
+
+      services.audio-share.enable = true;
+    };
+  };
+  testScript = ''
+    machine_default.start()
+    machine_default.wait_for_x()
+
+    # Start a user session for alice so PipeWire has a session bus
+    machine_default.succeed("loginctl enable-linger alice")
+    machine_default.succeed("su - alice -c 'systemctl --user start pipewire pipewire-pulse'")
+    machine_default.wait_for_unit("pipewire.service", user="alice")
+
+    machine_default.wait_for_unit("audio-share.service")
+    machine_default.wait_for_open_port(65530)
+  '';
+  meta.maintainers = with lib.maintainers; [wetrustinprize];
+}
diff --git a/pkgs/by-name/au/audio-share/package.nix b/pkgs/by-name/au/audio-share/package.nix
index e7bf4f4a925c..a29a258543ac 100644
--- a/pkgs/by-name/au/audio-share/package.nix
+++ b/pkgs/by-name/au/audio-share/package.nix
@@ -21,8 +21,8 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p $out/bin
-    cp bin/as-cmd $out/bin/as-cmd
-    chmod +x $out/bin/as-cmd
+    cp bin/as-cmd $out/bin/audio-share
+    chmod +x $out/bin/audio-share
   '';
 
   meta = with lib; {
@@ -31,6 +31,6 @@ stdenv.mkDerivation rec {
     license = licenses.asl20;
     maintainers = with maintainers; [wetrustinprize];
     platforms = ["x86_64-linux"];
-    mainProgram = "as-cmd";
+    mainProgram = "audio-share";
   };
 }
