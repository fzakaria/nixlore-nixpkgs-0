From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/61] nixos/systemd-journal-gateway: fix `machine` usage deprecation
Date: Mon, 04 May 2026 20:33:26 +0000
Message-ID: <516623.patch.fe3c437b4a99@nixpkgs.nixlore.dev>
In-Reply-To: <516623@nixpkgs.nixlore.dev>
References: <516623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516623/commits/fe3c437b4a99a25d15c1af288c146190afa7c60d
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/systemd-journal-gateway.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/systemd-journal-gateway.nix b/nixos/tests/systemd-journal-gateway.nix
index e77501127ca2..52c45033113c 100644
--- a/nixos/tests/systemd-journal-gateway.nix
+++ b/nixos/tests/systemd-journal-gateway.nix
@@ -45,11 +45,11 @@
     client.wait_for_unit("multi-user.target")
 
     def copy_pem(file: str):
-      machine.copy_from_host(source=f"{tmpdir}/{file}", target=f"/run/secrets/{file}")
-      machine.succeed(f"chmod 600 /run/secrets/{file} && chown systemd-journal-gateway /run/secrets/{file}")
+      client.copy_from_host(source=f"{tmpdir}/{file}", target=f"/run/secrets/{file}")
+      client.succeed(f"chmod 600 /run/secrets/{file} && chown systemd-journal-gateway /run/secrets/{file}")
 
     with subtest("Copying keys and certificates"):
-      machine.succeed("mkdir -p /run/secrets/{client,server}")
+      client.succeed("mkdir -p /run/secrets/{client,server}")
       copy_pem("server/cert.pem")
       copy_pem("server/key.pem")
       copy_pem("client/cert.pem")
