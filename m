From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixosTests.openssh: check for mldsa44-ed25519 host key
Date: Sun, 01 Nov 2026 05:50:29 +0000
Message-ID: <581658.patch.95632327dd33@nixpkgs.nixlore.dev>
In-Reply-To: <581658@nixpkgs.nixlore.dev>
References: <581658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581658/commits/95632327dd33237ac20d5d22b7103a2ae99b8920
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/openssh.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/openssh.nix b/nixos/tests/openssh.nix
index c6b2f6d707d6..161191b6350c 100644
--- a/nixos/tests/openssh.nix
+++ b/nixos/tests/openssh.nix
@@ -501,6 +501,8 @@ in
         )
         server_no_sshd_with_key.succeed("test -e /etc/ssh/ssh_host_ed25519_key")
         server_no_sshd_with_key.succeed("test -e /etc/ssh/ssh_host_ed25519_key.pub")
+        server_no_sshd_with_key.succeed("test -e /etc/ssh/ssh_host_mldsa44_ed25519_key")
+        server_no_sshd_with_key.succeed("test -e /etc/ssh/ssh_host_mldsa44_ed25519_key.pub")
         server_no_sshd_with_key.fail("pgrep sshd")
 
         # Validate the above check for sshd using pgrep does pass on a server
