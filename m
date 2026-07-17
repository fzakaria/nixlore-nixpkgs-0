From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/prowlarr: verify PostgreSQL after restart
Date: Fri, 17 Jul 2026 13:28:59 +0000
Message-ID: <542950.patch.c916f86014d2@nixpkgs.nixlore.dev>
In-Reply-To: <542950@nixpkgs.nixlore.dev>
References: <542950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542950/commits/c916f86014d254da9054f590b7a58322ca685bcb
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 nixos/tests/prowlarr.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/prowlarr.nix b/nixos/tests/prowlarr.nix
index 4c2e74e60050..d082fbe5b194 100644
--- a/nixos/tests/prowlarr.nix
+++ b/nixos/tests/prowlarr.nix
@@ -62,6 +62,12 @@
       postgres.succeed("systemctl restart prowlarr.service")
       postgres.wait_for_unit("prowlarr.service")
       postgres.wait_for_open_port(9696)
-      postgres.succeed("curl --fail http://localhost:9696/")
+      postgres.succeed(
+          "test \"$(sudo -u postgres psql -tAc "
+          "\"select count(*) from pg_tables where schemaname = 'public'\" prowlarr-main)\" -gt 0",
+          "test \"$(sudo -u postgres psql -tAc "
+          "\"select count(*) from pg_tables where schemaname = 'public'\" prowlarr-log)\" -gt 0",
+          "curl --fail http://localhost:9696/",
+      )
   '';
 }
