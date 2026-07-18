From: "Arian van Putten" <arian@arianvp.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/openssh: add test for SSH key provisioning via credentials
Date: Sat, 18 Jul 2026 21:48:51 +0000
Message-ID: <543333.patch.ea89c78c27de@nixpkgs.nixlore.dev>
In-Reply-To: <543333@nixpkgs.nixlore.dev>
References: <543333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543333/commits/ea89c78c27de4199e5a899fa8a848fbb48a9baac
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/openssh.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/nixos/tests/openssh.nix b/nixos/tests/openssh.nix
index c6b2f6d707d6..d4451a88b1ce 100644
--- a/nixos/tests/openssh.nix
+++ b/nixos/tests/openssh.nix
@@ -298,6 +298,13 @@ in
         ];
       };
 
+    server-provisioned-key =
+      { ... }:
+      {
+        services.openssh.enable = true;
+        virtualisation.credentials."ssh.authorized_keys.root".text = snakeOilPublicKey;
+      };
+
     client =
       { ... }:
       {
@@ -323,6 +330,7 @@ in
     server_null_pam.wait_for_unit("sshd", timeout=60)
     server_null_pam.fail("journalctl -u sshd.service | grep 'Unsupported option UsePAM'")
     server_sftp.wait_for_unit("sshd", timeout=60)
+    server_provisioned_key.wait_for_unit("sshd", timeout=60)
 
     server_lazy.wait_for_unit("sshd.socket", timeout=60)
     server_localhost_only_lazy.wait_for_unit("sshd.socket", timeout=60)
@@ -389,6 +397,16 @@ in
             timeout=30
         )
 
+    with subtest("provisioned-authkey"):
+        client.succeed(
+            "cat ${snakeOilPrivateKey} > privkey.snakeoil"
+        )
+        client.succeed("chmod 600 privkey.snakeoil")
+        client.succeed(
+            "ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no -i privkey.snakeoil server-provisioned-key true",
+            timeout=30
+        )
+
     with subtest("localhost-only"):
         server_localhost_only.succeed("ss -nlt | grep '127.0.0.1:22'")
         server_localhost_only_lazy.succeed("ss -nlt | grep '127.0.0.1:22'")
