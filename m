From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mullvad{,vpn}: 2026.4 -> 2026.5, nixos/mullvad-vpn: update systemd services
Date: Sat, 19 Sep 2026 10:40:49 +0000
Message-ID: <564877.patch.f775148d43d4@nixpkgs.nixlore.dev>
In-Reply-To: <564877@nixpkgs.nixlore.dev>
References: <564877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564877/commits/f775148d43d4fcd13e6e5e53c5c663ccf3f2caa4
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../services/networking/mullvad-vpn.nix       | 30 ++++++++-----------
 pkgs/by-name/mu/mullvad-vpn/package.nix       |  2 +-
 pkgs/by-name/mu/mullvad/package.nix           |  6 ++--
 3 files changed, 16 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/services/networking/mullvad-vpn.nix b/nixos/modules/services/networking/mullvad-vpn.nix
index c904dd28aa17..13f49e626b94 100644
--- a/nixos/modules/services/networking/mullvad-vpn.nix
+++ b/nixos/modules/services/networking/mullvad-vpn.nix
@@ -65,50 +65,44 @@ in
     # Mullvad prefers systemd-resolved for setting up their DNS servers.
     services.resolved.enable = lib.mkDefault true;
 
-    # See https://github.com/mullvad/mullvadvpn-app/blob/2025.14/dist-assets/linux/mullvad-early-boot-blocking.service.
+    # See https://github.com/mullvad/mullvadvpn-app/blob/2026.05/dist-assets/linux/
     systemd.services = {
       mullvad-early-boot-blocking = mkIf cfg.enableEarlyBootBlocking {
         description = "Mullvad early boot network blocker";
         wantedBy = [ "mullvad-daemon.service" ];
         before = [
-          "basic.target"
+          "network-pre.target"
           "mullvad-daemon.service"
         ];
-        unitConfig = {
-          DefaultDependencies = "no";
-        };
+        after = [ "local-fs.target" ];
+        unitConfig.DefaultDependencies = "no";
         serviceConfig = {
           Type = "oneshot";
-          ExecStart = "${getExe' cfg.package "mullvad-daemon"} --initialize-early-boot-firewall";
+          ExecStart = "${getExe' cfg.package "mullvad-daemon"} -v --initialize-early-boot-firewall";
         };
       };
 
       mullvad-daemon = {
         description = "Mullvad VPN daemon";
         wantedBy = [ "multi-user.target" ];
-        wants = [
-          "network.target"
-          "network-online.target"
-        ];
+        before = [ "network-online.target" ];
         after = [
-          "network-online.target"
-          "NetworkManager.service"
-          "systemd-resolved.service"
+          "network.target"
         ]
         ++ optional cfg.enableEarlyBootBlocking "mullvad-early-boot-blocking.service";
-
+        startLimitBurst = 5;
+        startLimitIntervalSec = 20;
         path =
           # Necessary for certain obfuscation types (pre-v2026.4) and DAITA.
-          # TODO: Drop iproute2 once the dependency on the `ip` command is dropped upstream.
+          # TODO: Drop iproute2 once we update to 2026.06. (https://github.com/mullvad/mullvadvpn-app/pull/10794)
           singleton pkgs.iproute2
           # See https://github.com/NixOS/nixpkgs/issues/262681
           ++ optional config.networking.resolvconf.enable config.networking.resolvconf.package;
-        startLimitBurst = 5;
-        startLimitIntervalSec = 20;
         serviceConfig = {
-          ExecStart = "${getExe' cfg.package "mullvad-daemon"} -v --disable-stdout-timestamps";
+          ExecStart = "${getExe' cfg.package "mullvad-daemon"} -vv --disable-stdout-timestamps";
           Restart = "always";
           RestartSec = 1;
+          RestartKillSignal = "SIGUSR1";
         };
       };
     };
diff --git a/pkgs/by-name/mu/mullvad-vpn/package.nix b/pkgs/by-name/mu/mullvad-vpn/package.nix
index 7d74cd3bc1c1..08f9f2a9702f 100644
--- a/pkgs/by-name/mu/mullvad-vpn/package.nix
+++ b/pkgs/by-name/mu/mullvad-vpn/package.nix
@@ -18,7 +18,7 @@ buildNpmPackage (finalAttrs: {
   inherit (mullvad) src version;
 
   nodejs = nodejs_22;
-  npmDepsHash = "sha256-9IfPNfo3MJ7Ipvvlqm76iTh1d1RYFJfVZiKlh5ia8TM=";
+  npmDepsHash = "sha256-CKhPOV0Nd/YoTXqbTQOFrKp3QUacrTJ/B+oEkuFMWsM=";
 
   __structuredAttrs = true;
   strictDeps = true;
diff --git a/pkgs/by-name/mu/mullvad/package.nix b/pkgs/by-name/mu/mullvad/package.nix
index 5f884993d310..fc08d1ac5fbe 100644
--- a/pkgs/by-name/mu/mullvad/package.nix
+++ b/pkgs/by-name/mu/mullvad/package.nix
@@ -17,7 +17,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mullvad";
-  version = "2026.4";
+  version = "2026.5";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -27,10 +27,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     repo = "mullvadvpn-app";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-JEGxRNhPo4O7QJD2t1dMlmy/yo7y7TEpNz6EkpPb2U0=";
+    hash = "sha256-ZhXOzoAPIftwvdMskwC0kbwfjPTK3b+0pP9ZI/rNn4E=";
   };
 
-  cargoHash = "sha256-OZOoH6dgC9xU6l+2lt5m4+Pi4vWUumEK68v9S2o4IB4=";
+  cargoHash = "sha256-qOBCfswWGwP7pWvd0ZAKTX7kYSJTMeJ5z1jHYjHyWZs=";
 
   cargoBuildFlags =
     let
