From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.pulseaudio-tcp: init
Date: Sun, 07 Dec 2025 11:35:49 +0000
Message-ID: <468655.patch.91ffd30ffd37@nixpkgs.nixlore.dev>
In-Reply-To: <468655@nixpkgs.nixlore.dev>
References: <468655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468655/commits/91ffd30ffd37e786033894a20138dfcbe81e7709
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix      |  1 +
 nixos/tests/pulseaudio-tcp.nix | 87 ++++++++++++++++++++++++++++++++++
 2 files changed, 88 insertions(+)
 create mode 100644 nixos/tests/pulseaudio-tcp.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 58bbf8c80a78..8d26c574c7cf 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1303,6 +1303,7 @@ in
   public-inbox = runTest ./public-inbox.nix;
   pufferpanel = runTest ./pufferpanel.nix;
   pulseaudio = discoverTests (import ./pulseaudio.nix);
+  pulseaudio-tcp = runTest ./pulseaudio-tcp.nix;
   pykms = runTest ./pykms.nix;
   pyload = runTest ./pyload.nix;
   qbittorrent = runTest ./qbittorrent.nix;
diff --git a/nixos/tests/pulseaudio-tcp.nix b/nixos/tests/pulseaudio-tcp.nix
new file mode 100644
index 000000000000..8dd352d3a198
--- /dev/null
+++ b/nixos/tests/pulseaudio-tcp.nix
@@ -0,0 +1,87 @@
+{ pkgs, lib, ... }:
+
+{
+  name = "pulseaudio-tcp";
+
+  meta.maintainers =
+    pkgs.pulseaudio.meta.maintainers
+    ++ (with lib.maintainers; [
+      aleksana
+      doronbehar
+    ]);
+
+  nodes = {
+    server = {
+      virtualisation.vlans = [ 1 ];
+
+      networking.useNetworkd = true;
+
+      systemd.network.networks."01-eth1" = {
+        name = "eth1";
+        networkConfig.Address = "10.0.0.1/24";
+      };
+
+      services.pulseaudio = {
+        enable = true;
+        tcp = {
+          enable = true;
+          port = 4713;
+          openFirewall = true;
+          anonymousClients.allowedIpRanges = [ "10.0.0.2" ];
+        };
+        systemWide = true;
+        extraConfig = ''
+          load-module module-pipe-sink file=/tmp/audio_check sink_name=virtual_server_sink
+          set-default-sink virtual_server_sink
+        '';
+      };
+
+      systemd.services.pulseaudio.wantedBy = [ "multi-user.target" ];
+    };
+    client = {
+      virtualisation.vlans = [ 1 ];
+
+      networking.useNetworkd = true;
+
+      systemd.network.networks."01-eth1" = {
+        name = "eth1";
+        networkConfig.Address = "10.0.0.2/24";
+      };
+
+      services.pulseaudio = {
+        enable = true;
+        extraClientConf = ''
+          default-server = tcp:10.0.0.1:4713
+        '';
+      };
+    };
+  };
+
+  testScript = # python
+    ''
+      start_all()
+      server.wait_for_unit("pulseaudio.service")
+
+      # port is open
+      server.wait_for_open_port(4713)
+      client.wait_for_open_port(4713, "10.0.0.1")
+
+      # client can see server
+      client.succeed('pactl info | grep "Server String" | grep -q "tcp"')
+      client.succeed('pactl list sinks short | grep -q "virtual_server_sink"')
+
+      # server sink pipe is in place
+      server.succeed('[ -e "/tmp/audio_check" ]')
+
+      # try to read something from it, it should not work as we haven't played anything
+      server.fail('timeout 1s head -c 1 /tmp/audio_check')
+
+      # client start to play something
+      client.execute("pacat -p --latency-msec=100 --channels=1 /dev/zero >/dev/null 2>&1 &")
+
+      server.sleep(1)
+
+      # server sink has received data now, in a normal setup it should be able to play
+      server.succeed('timeout 1s head -c 100 /tmp/audio_check')
+    '';
+}
