From: "Arian van Putten" <arian@arianvp.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/openssh: add test for SSH key provisioning via credentials
Date: Fri, 16 Jan 2026 20:51:43 +0000
Message-ID: <480807.patch.6932f19db85c@nixpkgs.nixlore.dev>
In-Reply-To: <480807@nixpkgs.nixlore.dev>
References: <480807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480807/commits/6932f19db85ca8eb0822f7530592348b39eee4d3
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/openssh.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/nixos/tests/openssh.nix b/nixos/tests/openssh.nix
index 97ed224b5afb..bc7db3e27854 100644
--- a/nixos/tests/openssh.nix
+++ b/nixos/tests/openssh.nix
@@ -276,6 +276,17 @@ in
         ];
       };
 
+    server-provisioned-key =
+      { ... }:
+      {
+        services.openssh.enable = true;
+        virtualisation.credentials = {
+          "ssh.authorized_keys.root" = {
+            text = snakeOilPublicKey;
+          };
+        };
+      };
+
     client =
       { ... }:
       {
@@ -299,6 +310,7 @@ in
     server_null_pam.wait_for_unit("sshd", timeout=60)
     server_null_pam.fail("journalctl -u sshd.service | grep 'Unsupported option UsePAM'")
     server_sftp.wait_for_unit("sshd", timeout=60)
+    server_provisioned_key.wait_for_unit("sshd", timeout=60)
 
     server_lazy.wait_for_unit("sshd.socket", timeout=60)
     server_localhost_only_lazy.wait_for_unit("sshd.socket", timeout=60)
@@ -365,6 +377,16 @@ in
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
