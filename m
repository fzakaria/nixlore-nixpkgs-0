From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pam: fix systemd-homed fscrypt integration
Date: Sat, 03 Oct 2026 17:39:22 +0000
Message-ID: <569901.patch.296de7046a9e@nixpkgs.nixlore.dev>
In-Reply-To: <569901@nixpkgs.nixlore.dev>
References: <569901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569901/commits/296de7046a9ef832fd5ea5747d50d78047f4950d
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This requires pam_keyinit in order to manage user keyring sessions for
fscrypt credentials. We don't read from
`config.security.pam.enableFscrypt` since the meaning of that option is
separate from the storage option that systemd-homed allows. We only
enable this for login sessions (i.e. when `setLoginUid` is enabled),
which is recommended by the pam_keyinit documentation.
---
 nixos/modules/security/pam.nix | 10 ++++++++++
 nixos/tests/systemd-homed.nix  | 14 ++++++++++++++
 2 files changed, 24 insertions(+)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index f79d7fdafea7..5fc67c1e0bf2 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -1571,6 +1571,16 @@ let
                 control = "optional";
                 modulePath = "${package}/lib/security/pam_umask.so";
               }
+              {
+                name = "keyinit";
+                enable = cfg.setLoginUid;
+                control = "optional";
+                modulePath = "${package}/lib/security/pam_keyinit.so";
+                settings = {
+                  force = true;
+                  revoke = true;
+                };
+              }
               {
                 name = "systemd_home";
                 enable = config.services.homed.enable;
diff --git a/nixos/tests/systemd-homed.nix b/nixos/tests/systemd-homed.nix
index f0a45f21d591..45a1275a6cfa 100644
--- a/nixos/tests/systemd-homed.nix
+++ b/nixos/tests/systemd-homed.nix
@@ -126,5 +126,19 @@ in
       assert "${username}" in machine.succeed("cat /tmp/5")
       sshClient.send_chars("exit\n") # ssh
       sshClient.send_chars("exit\n") # bash
+
+    with subtest("login as homed user with fscrypt storage"):
+      machine.succeed("tune2fs -O encrypt /dev/vda")
+      machine.succeed("NEWPASSWORD=${initialPassword} homectl create test-fscrypt-user --storage=fscrypt")
+      machine.send_chars("\n")
+      machine.wait_until_tty_matches("1", "login: ")
+      machine.send_chars("test-fscrypt-user\n")
+      machine.wait_until_tty_matches("1", "Password: ")
+      machine.send_chars("${initialPassword}\n")
+      machine.wait_until_succeeds("pgrep -u test-fscrypt-user -t tty1 bash")
+      # Would fail with ENOKEY if fscrypt was not working
+      machine.send_chars("echo hello > ~/file && cat ~/file > /tmp/6\n")
+      machine.wait_for_file("/tmp/6")
+      assert "hello" in machine.succeed("cat /tmp/6")
   '';
 }
