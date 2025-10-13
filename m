From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] initrd-network: add /etc/hosts to initrd as well
Date: Mon, 13 Oct 2025 23:19:35 +0000
Message-ID: <451813.patch.bf9075093ca8@nixpkgs.nixlore.dev>
In-Reply-To: <451813@nixpkgs.nixlore.dev>
References: <451813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451813/commits/bf9075093ca8977c8afe08f9cfcf66f7794b07e2
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Paul Haerle <hello@phaer.org>
---
 nixos/modules/system/boot/initrd-network.nix | 6 ++++++
 nixos/tests/systemd-initrd-networkd-ssh.nix  | 3 +++
 2 files changed, 9 insertions(+)

diff --git a/nixos/modules/system/boot/initrd-network.nix b/nixos/modules/system/boot/initrd-network.nix
index 179297619367..86418937b562 100644
--- a/nixos/modules/system/boot/initrd-network.nix
+++ b/nixos/modules/system/boot/initrd-network.nix
@@ -160,6 +160,12 @@ in
       )
     );
 
+    # Ensure that /etc/hosts is available like on the final system;
+    # this is useful especially for the test driver, where hosts
+    # entries are injected for the other nodes in the test network.
+    boot.initrd.systemd.contents."/etc/hosts".source = config.environment.etc.hosts.source;
+    boot.initrd.extraFiles."/etc/hosts".source = config.environment.etc.hosts.source;
+
     boot.initrd.postMountCommands =
       mkIf (cfg.flushBeforeStage2 && !config.boot.initrd.systemd.enable)
         ''
diff --git a/nixos/tests/systemd-initrd-networkd-ssh.nix b/nixos/tests/systemd-initrd-networkd-ssh.nix
index bf59c925875c..de303dde7bc4 100644
--- a/nixos/tests/systemd-initrd-networkd-ssh.nix
+++ b/nixos/tests/systemd-initrd-networkd-ssh.nix
@@ -10,6 +10,7 @@
         testing.initrdBackdoor = true;
         boot.initrd.systemd.enable = true;
         boot.initrd.systemd.contents."/etc/msg".text = "foo";
+        boot.initrd.systemd.extraBin.ping = "${pkgs.iputils}/bin/ping";
         boot.initrd.network = {
           enable = true;
           ssh = {
@@ -51,6 +52,8 @@
     with client.nested("waiting for SSH server to come up"):
         retry(ssh_is_up)
 
+    # Ensure that the server can resolve hosts in initrd
+    server.succeed("ping -c1 client")
     msg = client.succeed(
         "ssh -i /etc/sshKey -o UserKnownHostsFile=/etc/knownHosts server 'cat /etc/msg'"
     )
