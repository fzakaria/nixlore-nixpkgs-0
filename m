From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] nixos/tests/sshguard: init
Date: Sat, 18 Oct 2025 17:39:55 +0000
Message-ID: <453278.patch.f2eb6e998b3c@nixpkgs.nixlore.dev>
In-Reply-To: <453278@nixpkgs.nixlore.dev>
References: <453278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453278/commits/f2eb6e998b3c60bbb9c500e40d4511081f060961
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix            |   8 ++
 nixos/tests/sshguard.nix             | 136 +++++++++++++++++++++++++++
 pkgs/by-name/ss/sshguard/package.nix |   3 +
 3 files changed, 147 insertions(+)
 create mode 100644 nixos/tests/sshguard.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 93de2aeb2ded..5f1b4ccba170 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1594,6 +1594,14 @@ in
   squid = runTest ./squid.nix;
   ssh-agent-auth = runTest ./ssh-agent-auth.nix;
   ssh-audit = runTest ./ssh-audit.nix;
+  sshguard-iptables = runTest {
+    imports = [ ./sshguard.nix ];
+    _module.args.useNftables = false;
+  };
+  sshguard-nftables = runTest {
+    imports = [ ./sshguard.nix ];
+    _module.args.useNftables = true;
+  };
   sshwifty = runTest ./web-apps/sshwifty/default.nix;
   sslh = handleTest ./sslh.nix { };
   sssd-ldap = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./sssd-ldap.nix { };
diff --git a/nixos/tests/sshguard.nix b/nixos/tests/sshguard.nix
new file mode 100644
index 000000000000..e2686289530e
--- /dev/null
+++ b/nixos/tests/sshguard.nix
@@ -0,0 +1,136 @@
+{
+  pkgs,
+  lib,
+  useNftables,
+  ...
+}:
+{
+  name = "sshguard";
+  meta.maintainers = with lib.maintainers; [ h7x4 ];
+
+  nodes = {
+    server = {
+      imports = [ ./common/user-account.nix ];
+
+      virtualisation.vlans = [ 1 ];
+
+      networking = {
+        useNetworkd = true;
+        useDHCP = false;
+        nftables.enable = useNftables;
+      };
+
+      systemd.network.networks."01-eth1" = {
+        name = "eth1";
+        networkConfig.Address = "10.0.0.1/24";
+      };
+
+      services.openssh = {
+        enable = true;
+        # Exempt all machines from the builtin guard system
+        settings.PerSourcePenaltyExemptList = "10.0.0.0/24";
+      };
+
+      services.sshguard = {
+        enable = true;
+
+        # The attacker should be temporarily blocked after the first attack
+        attack_threshold = 10;
+        # Block the attacker for 1 second
+        blocktime = 1;
+        # After the second attack, the attacker should be permanently banned
+        blacklist_threshold = 20;
+
+        enableInspectableLogStream = true;
+      };
+
+      systemd.services.sshguard.environment.SSHGUARD_DEBUG = "1";
+
+      specialisation."socket-activated-ssh".configuration = {
+        services.openssh.startWhenNeeded = true;
+      };
+    };
+
+    client =
+      { pkgs, ... }:
+      {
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
+        environment.systemPackages = with pkgs; [ sshpass ];
+
+        programs.ssh.extraConfig = ''
+          StrictHostKeyChecking no
+          ConnectTimeout 10
+        '';
+      };
+
+    attacker =
+      { pkgs, ... }:
+      {
+        virtualisation.vlans = [ 1 ];
+
+        networking = {
+          useNetworkd = true;
+          useDHCP = false;
+        };
+
+        systemd.network.networks."01-eth1" = {
+          name = "eth1";
+          networkConfig.Address = "10.0.0.3/24";
+        };
+
+        environment.systemPackages = with pkgs; [ sshpass ];
+
+        programs.ssh.extraConfig = ''
+          StrictHostKeyChecking no
+          ConnectTimeout 10
+        '';
+      };
+  };
+
+  testScript = ''
+    start_all()
+
+    server.wait_for_unit("multi-user.target")
+    server.wait_for_unit("sshguard-logger.service")
+    server.wait_for_unit("sshguard.service")
+    server.wait_for_open_port(22)
+
+    def bantest():
+      with subtest("Ensure normal login works"):
+        client.succeed("sshpass -p foobar ssh alice@10.0.0.1 echo a")
+        attacker.succeed("sshpass -p foobar ssh -T alice@10.0.0.1 echo a")
+
+      with subtest("Ensure attacker gets banned"):
+        # Attack 1
+        attacker.fail("sshpass -p wrong ssh alice@10.0.0.1 echo a")
+
+        server.wait_for_console_text("10.0.0.3: unblocking")
+
+        # Attack 2
+        attacker.fail("sshpass -p wrong ssh alice@10.0.0.1 echo a")
+
+        server.wait_for_console_text("blacklist: added 10.0.0.3")
+        server.succeed("grep 10.0.0.3 /var/lib/sshguard/blacklist.db")
+
+      with subtest("Ensure normal login still works"):
+        client.succeed("sshpass -p foobar ssh alice@10.0.0.1 echo a")
+
+    bantest()
+
+    server.succeed("rm /var/lib/sshguard/blacklist.db")
+    server.succeed("/run/current-system/specialisation/socket-activated-ssh/bin/switch-to-configuration switch")
+
+    bantest()
+  '';
+}
diff --git a/pkgs/by-name/ss/sshguard/package.nix b/pkgs/by-name/ss/sshguard/package.nix
index 73502636a356..44fd09ba2d69 100644
--- a/pkgs/by-name/ss/sshguard/package.nix
+++ b/pkgs/by-name/ss/sshguard/package.nix
@@ -5,6 +5,7 @@
   autoreconfHook,
   bison,
   flex,
+  nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -26,6 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [ "--sysconfdir=/etc" ];
 
+  passthru.tests.nixos = nixosTests.sshguard;
+
   meta = {
     description = "Protects hosts from brute-force attacks";
     mainProgram = "sshguard";
