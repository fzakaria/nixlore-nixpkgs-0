From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/tests/oidentd: init
Date: Mon, 27 Oct 2025 08:27:30 +0000
Message-ID: <456126.patch.55e2fb85f7f1@nixpkgs.nixlore.dev>
In-Reply-To: <456126@nixpkgs.nixlore.dev>
References: <456126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456126/commits/55e2fb85f7f18e4848c6ce1198eb78818ebfe476
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix           |   1 +
 nixos/tests/oidentd.nix             | 144 ++++++++++++++++++++++++++++
 pkgs/by-name/oi/oidentd/package.nix |   3 +
 3 files changed, 148 insertions(+)
 create mode 100644 nixos/tests/oidentd.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1bda1b0f5236..9416ddc7012d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1257,6 +1257,7 @@ in
     _module.args.package = pkgs.odoo19;
   };
   oh-my-zsh = runTest ./oh-my-zsh.nix;
+  oidentd = runTest ./oidentd.nix;
   oku = runTest ./oku.nix;
   olivetin = runTest ./olivetin.nix;
   ollama = runTest ./ollama.nix;
diff --git a/nixos/tests/oidentd.nix b/nixos/tests/oidentd.nix
new file mode 100644
index 000000000000..0af0694c5627
--- /dev/null
+++ b/nixos/tests/oidentd.nix
@@ -0,0 +1,144 @@
+{ pkgs, lib, ... }:
+{
+  name = "oidentd";
+  meta.maintainers = with lib.maintainers; [ h7x4 ];
+
+  nodes = {
+    loginbox =
+      { pkgs, ... }:
+      {
+        imports = [ ./common/user-account.nix ];
+
+        users.users.bob.homeMode = "0755";
+
+        virtualisation.vlans = [ 1 ];
+
+        networking = {
+          useNetworkd = true;
+          useDHCP = false;
+        };
+
+        systemd.network.networks."01-eth1" = {
+          name = "eth1";
+          networkConfig.Address = "10.0.0.1/24";
+        };
+
+        services.oidentd = {
+          enable = true;
+          openFirewall = true;
+          extraFlags.debug = true;
+
+          settings = {
+            default.default.spoof = false;
+            users.bob.default.spoof = true;
+          };
+        };
+
+        specialisation = {
+          withHomeAccess.configuration = {
+            services.oidentd.grantHomeDirectoryAccess = true;
+          };
+        };
+      };
+
+    server =
+      { pkgs, ... }:
+      {
+        environment.systemPackages = with pkgs; [ netcat ];
+
+        virtualisation.vlans = [ 1 ];
+
+        networking = {
+          useNetworkd = true;
+          useDHCP = false;
+        };
+
+        systemd.network.networks."01-eth1" = {
+          name = "eth1";
+          networkConfig.Address = "10.0.0.2/24";
+        };
+
+        systemd.sockets.sleep-hello = {
+          wantedBy = [ "sockets.target" ];
+          socketConfig = {
+            ListenStream = 8080;
+            Accept = true;
+          };
+        };
+        systemd.services."sleep-hello@" = {
+          serviceConfig = {
+            Type = "simple";
+            StandardInput = "socket";
+            StandardOutput = "socket";
+            StandardError = "journal";
+
+            KillSignal = "USR1";
+            SendSIGHUP = false;
+          };
+          script = ''
+            read -r key
+
+            echo "Got connection with key $key, holding line" >&2
+
+            exitprog() {
+              echo "Exiting" >&2
+              exit 0
+            }
+
+            trap exitprog USR1
+
+            while true; do
+                sleep 1
+            done
+          '';
+        };
+
+        networking.firewall.allowedTCPPorts = [ 8080 ];
+      };
+  };
+
+  testScript =
+    { nodes }:
+    let
+      bobConfig = pkgs.writeText "nixos-test-oidentd-bob-config" ''
+        global {
+          reply "thingamabob"
+        }
+      '';
+    in
+    ''
+      start_all()
+
+      loginbox.wait_for_unit("oidentd.socket")
+      server.wait_for_unit("sleep-hello.socket")
+
+      with subtest("Basic connection"):
+        loginbox.execute("sudo -u alice -- nc 10.0.0.2 -p 63000 8080 <<<ALICE1 >&2 &")
+        server.wait_for_console_text("Got connection with key ALICE1, holding line")
+        server.succeed("nc 10.0.0.1 113 <<<'63000, 8080' | grep alice")
+        server.systemctl("stop sleep-hello@*")
+
+      with subtest("Root connection hidden"):
+        loginbox.execute("nc 10.0.0.2 -p 63000 8080 <<<ROOT1 >&2 &")
+        server.wait_for_console_text("Got connection with key ROOT1, holding line")
+        server.succeed("nc 10.0.0.1 113 <<<'63000, 8080' | grep HIDDEN-USER")
+        server.systemctl("stop sleep-hello@*")
+
+      loginbox.succeed("sudo -u bob -- install -Dm644 ${bobConfig} /home/bob/.config/oidentd.conf")
+
+      with subtest("Installed user config without home access"):
+        loginbox.execute("sudo -u bob -- nc 10.0.0.2 -p 63000 8080 <<<BOB1 >&2 &")
+        server.wait_for_console_text("Got connection with key BOB1, holding line")
+        server.succeed("nc 10.0.0.1 113 <<<'63000, 8080' | grep -v thingamabob")
+        server.systemctl("stop sleep-hello@*")
+
+      loginbox.succeed("/run/current-system/specialisation/withHomeAccess/bin/switch-to-configuration switch")
+      loginbox.wait_for_unit("oidentd.socket")
+
+      with subtest("Installed user config with home access"):
+        loginbox.execute("sudo -u bob -- nc 10.0.0.2 -p 63000 8080 <<<BOB2 >&2 &")
+        server.wait_for_console_text("Got connection with key BOB2, holding line")
+        server.succeed("nc 10.0.0.1 113 <<<'63000, 8080' | grep thingamabob")
+        server.systemctl("stop sleep-hello@*")
+    '';
+}
diff --git a/pkgs/by-name/oi/oidentd/package.nix b/pkgs/by-name/oi/oidentd/package.nix
index 14aa95f0070a..4d601b1e500c 100644
--- a/pkgs/by-name/oi/oidentd/package.nix
+++ b/pkgs/by-name/oi/oidentd/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   bison,
   flex,
+  nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -29,6 +30,8 @@ stdenv.mkDerivation (finalAttrs: {
         '#define CONFFILE${"\t\t"}"/etc/oidentd/oidentd.conf"'
   '';
 
+  passthru.tests.nixos = nixosTests.oidentd;
+
   meta = {
     description = "Configurable Ident protocol server";
     mainProgram = "oidentd";
