From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.certmgr: fix race waiting for nginx restart
Date: Sun, 08 Nov 2026 02:09:41 +0000
Message-ID: <584795.patch.225bf930e4a3@nixpkgs.nixlore.dev>
In-Reply-To: <584795@nixpkgs.nixlore.dev>
References: <584795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584795/commits/225bf930e4a39dd89acd1e34c2ce0c3ea37de5d3
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

certmgr restarts nginx once it has issued the certificates, which can
happen after nginx.service is first active. The test asserted on the
restart immediately, so it failed intermittently on Hydra. Wait for the
restart instead.
---
 nixos/tests/certmgr.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/certmgr.nix b/nixos/tests/certmgr.nix
index 9f5cc2a1cb7c..fadc7cd5680e 100644
--- a/nixos/tests/certmgr.nix
+++ b/nixos/tests/certmgr.nix
@@ -208,7 +208,8 @@ in
       machine.wait_until_succeeds("ls /var/ssl/imp.example.org-key.pem")
       machine.wait_until_succeeds("ls /var/ssl/imp.example.org-cert.pem")
       machine.wait_for_unit("nginx.service")
-      assert 1 < int(machine.succeed('journalctl -u nginx | grep "Starting Nginx" | wc -l'))
+      # certmgr restarts nginx once the certificates are issued, which may happen after nginx is first up
+      machine.wait_until_succeeds('test "$(journalctl -u nginx | grep -c "Starting Nginx")" -gt 1')
       machine.succeed("curl --cacert /var/ssl/imp.example.org-ca.pem https://imp.example.org")
       machine.succeed(
           "curl --cacert /var/ssl/decl.example.org-ca.pem https://decl.example.org"
