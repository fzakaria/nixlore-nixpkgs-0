From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/caddy: tests: Log `systemd-analyze` output
Date: Wed, 17 Dec 2025 13:39:14 +0000
Message-ID: <471670.patch.431ffa3fd2ec@nixpkgs.nixlore.dev>
In-Reply-To: <471670@nixpkgs.nixlore.dev>
References: <471670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471670/commits/431ffa3fd2ec82e8c62a1f56ca66a3eecb8c39f4
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/caddy.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/caddy.nix b/nixos/tests/caddy.nix
index 97658291d4e3..f17d0ef61510 100644
--- a/nixos/tests/caddy.nix
+++ b/nixos/tests/caddy.nix
@@ -148,5 +148,7 @@
           )
           webserver.wait_for_open_port(80)
           webserver.succeed("curl http://localhost | grep caddy")
+
+      webserver.log(webserver.succeed("systemd-analyze security caddy.service | grep -v '✓'"))
     '';
 }
