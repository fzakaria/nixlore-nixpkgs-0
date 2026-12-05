From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.openssh: verify nistp384 and mldsa44-ed25519 host keys
Date: Sat, 05 Dec 2026 20:54:03 +0000
Message-ID: <598101.patch.8a982ed14313@nixpkgs.nixlore.dev>
In-Reply-To: <598101@nixpkgs.nixlore.dev>
References: <598101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598101/commits/8a982ed143135fe928e4d79ac0e2c99eb7bc176d
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verify that sshd-keygen generates the ecdsa-sha2-nistp384 host key files, and that sshd serves ssh-mldsa44-ed25519 and ecdsa-sha2-nistp384 when requested via HostKeyAlgorithms.

Assisted-by: Antigravity 1.5.3 (Gemini 4 Neon)
---
 nixos/tests/openssh.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/tests/openssh.nix b/nixos/tests/openssh.nix
index 161191b6350c..66791a8d63eb 100644
--- a/nixos/tests/openssh.nix
+++ b/nixos/tests/openssh.nix
@@ -503,8 +503,17 @@ in
         server_no_sshd_with_key.succeed("test -e /etc/ssh/ssh_host_ed25519_key.pub")
         server_no_sshd_with_key.succeed("test -e /etc/ssh/ssh_host_mldsa44_ed25519_key")
         server_no_sshd_with_key.succeed("test -e /etc/ssh/ssh_host_mldsa44_ed25519_key.pub")
+        server_no_sshd_with_key.succeed("test -e /etc/ssh/ssh_host_ecdsa_nistp384_key")
+        server_no_sshd_with_key.succeed("test -e /etc/ssh/ssh_host_ecdsa_nistp384_key.pub")
         server_no_sshd_with_key.fail("pgrep sshd")
 
+        # Verify sshd serves the generated host keys.
+        for alg in ("ssh-mldsa44-ed25519", "ecdsa-sha2-nistp384"):
+            client.succeed(
+                f"ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no -o HostKeyAlgorithms={alg} -i privkey.snakeoil root@server true",
+                timeout=30,
+            )
+
         # Validate the above check for sshd using pgrep does pass on a server
         # that should have sshd running, just to prove it's a useful test.
         server.succeed("pgrep sshd")
