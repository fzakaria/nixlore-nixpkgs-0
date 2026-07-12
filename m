From: "Sighery" <11218602+Sighery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/syncthing-relay: support private relays
Date: Sun, 12 Jul 2026 18:52:03 +0000
Message-ID: <541149.patch.71fc318ebca9@nixpkgs.nixlore.dev>
In-Reply-To: <541149@nixpkgs.nixlore.dev>
References: <541149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541149/commits/71fc318ebca90bb7d3d6dd210377c86cf23e68cb
X-GitHub-Login: Sighery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 1.22.1 you can specify a token, which will cause it to only allow
connections from peers with the same token. Sadly there doesn't seem to
be any way to have the relay binary read the token off a file, nor from
an environment variable. It must be passed through the CLI flag
`-token`.
https://docs.syncthing.net/users/strelaysrv.html#access-control-for-private-relays

Additionally, the `statusListenAddress` and `statusPort` are now
nullable. When both are set to `null`, it will disable the status API.
According to the documentation, the status API is just used to report
usage metrics to the pool servers. If we want to run a truly private
relay, it should also be possible to disable this functionality.
https://github.com/syncthing/syncthing/blob/527703390608d743788f464ada8d422bfa933993/cmd/strelaysrv/README.md
---
 .../services/networking/syncthing-relay.nix   | 47 ++++++++++++++++---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/syncthing/private-relay.nix       | 34 ++++++++++++++
 pkgs/by-name/sy/syncthing/package.nix         |  1 +
 4 files changed, 77 insertions(+), 6 deletions(-)
 create mode 100644 nixos/tests/syncthing/private-relay.nix

diff --git a/nixos/modules/services/networking/syncthing-relay.nix b/nixos/modules/services/networking/syncthing-relay.nix
index c6244e6aafcd..6f7f3eca6ea1 100644
--- a/nixos/modules/services/networking/syncthing-relay.nix
+++ b/nixos/modules/services/networking/syncthing-relay.nix
@@ -15,9 +15,12 @@ let
   relayOptions = [
     "--keys=${dataDirectory}"
     "--listen=${cfg.listenAddress}:${toString cfg.port}"
-    "--status-srv=${cfg.statusListenAddress}:${toString cfg.statusPort}"
     "--provided-by=${escapeShellArg cfg.providedBy}"
   ]
+  ++ optional (cfg.statusListenAddress == null && cfg.statusPort == null) "--status-srv="
+  ++ optional (
+    cfg.statusListenAddress != null || cfg.statusPort != null
+  ) "--status-srv=${toString cfg.statusListenAddress}:${toString cfg.statusPort}"
   ++ optional (cfg.pools != null) "--pools=${escapeShellArg (concatStringsSep "," cfg.pools)}"
   ++ optional (cfg.globalRateBps != null) "--global-rate=${toString cfg.globalRateBps}"
   ++ optional (cfg.perSessionRateBps != null) "--per-session-rate=${toString cfg.perSessionRateBps}"
@@ -29,6 +32,21 @@ in
   options.services.syncthing.relay = {
     enable = mkEnableOption "Syncthing relay service";
 
+    token = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      description = ''
+        Path to the file containing the token. This can be used to run private
+        relays.
+
+        ::: {.warning}
+        Since syncthing-relay doesn't support passing the token through a
+        file, the token value will be exposed in clear text in the process
+        list.
+        :::
+      '';
+    };
+
     listenAddress = mkOption {
       type = types.str;
       default = "";
@@ -43,25 +61,31 @@ in
       default = 22067;
       description = ''
         Port to listen on for relay traffic. This port should be added to
-        `networking.firewall.allowedTCPPorts`.
+        {option}`networking.firewall.allowedTCPPorts`.
       '';
     };
 
     statusListenAddress = mkOption {
-      type = types.str;
+      type = types.nullOr types.str;
       default = "";
       example = "1.2.3.4";
       description = ''
         Address to listen on for serving the relay status API.
+
+        Set {option}`statusPort` and {option}`statusListenAddress` to `null`
+        to disable the status API.
       '';
     };
 
     statusPort = mkOption {
-      type = types.port;
+      type = types.nullOr types.port;
       default = 22070;
       description = ''
         Port to listen on for serving the relay status API. This port should be
-        added to `networking.firewall.allowedTCPPorts`.
+        added to {option}`networking.firewall.allowedTCPPorts`.
+
+        Set {option}`statusPort` and {option}`statusListenAddress` to `null`
+        to disable the status API.
       '';
     };
 
@@ -118,9 +142,20 @@ in
         DynamicUser = true;
         StateDirectory = baseNameOf dataDirectory;
 
+        LoadCredential = optional (cfg.token != null) "token:${cfg.token}";
+
         Restart = "on-failure";
-        ExecStart = "${pkgs.syncthing-relay}/bin/strelaysrv ${concatStringsSep " " relayOptions}";
       };
+
+      script = ''
+        ${pkgs.syncthing-relay}/bin/strelaysrv \
+          ${optionalString (cfg.token != null) ''-token="$(cat $CREDENTIALS_DIRECTORY/token)"''} \
+          ${concatStringsSep " " relayOptions}
+      '';
     };
   };
+
+  meta.maintainers = with maintainers; [
+    Sighery
+  ];
 }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 8349e5fd6d7a..31dad18555d5 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1787,6 +1787,7 @@ in
   syncthing-init = runTest ./syncthing/init.nix;
   syncthing-many-devices = runTest ./syncthing/many-devices.nix;
   syncthing-no-settings = runTest ./syncthing/no-settings.nix;
+  syncthing-private-relay = runTest ./syncthing/private-relay.nix;
   syncthing-relay = runTest ./syncthing/relay.nix;
   sysfs = runTest ./sysfs.nix;
   sysinit-reactivation = runTest ./sysinit-reactivation.nix;
diff --git a/nixos/tests/syncthing/private-relay.nix b/nixos/tests/syncthing/private-relay.nix
new file mode 100644
index 000000000000..0cebd289bc0f
--- /dev/null
+++ b/nixos/tests/syncthing/private-relay.nix
@@ -0,0 +1,34 @@
+{ lib, pkgs, ... }:
+let
+  tokenFile = toString (pkgs.writeText "syncthing-relay-token" "private_token");
+in
+{
+  name = "syncthing-private-relay";
+  meta.maintainers = with lib.maintainers; [ Sighery ];
+
+  nodes.machine = {
+    environment.systemPackages = [ pkgs.jq ];
+    services.syncthing.relay = {
+      enable = true;
+      providedBy = "nixos-test";
+      pools = [ ]; # Don't connect to any pool while testing.
+      port = 12345;
+      statusListenAddress = null;
+      statusPort = null;
+      token = tokenFile;
+      extraOptions = [ "-debug" ];
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("syncthing-relay.service")
+    machine.wait_for_open_port(12345)
+
+    machine.succeed(
+      'journalctl -u syncthing-relay -e | grep -q -v "statusAddr="'
+    )
+    machine.succeed(
+      "grep -qF 'LoadCredential=token:${tokenFile}' /etc/systemd/system/syncthing-relay.service"
+    )
+  '';
+}
diff --git a/pkgs/by-name/sy/syncthing/package.nix b/pkgs/by-name/sy/syncthing/package.nix
index 47877bd5014d..f6edfba62925 100644
--- a/pkgs/by-name/sy/syncthing/package.nix
+++ b/pkgs/by-name/sy/syncthing/package.nix
@@ -105,6 +105,7 @@ buildGoModule (finalAttrs: {
         syncthing-guiPasswordFile
         syncthing-init
         syncthing-no-settings
+        syncthing-private-relay
         syncthing-relay
         ;
     };
