From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/radarr: verify PostgreSQL after restart
Date: Thu, 16 Jul 2026 11:10:48 +0000
Message-ID: <542534.patch.dad8b4578b6d@nixpkgs.nixlore.dev>
In-Reply-To: <542534@nixpkgs.nixlore.dev>
References: <542534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542534/commits/dad8b4578b6d8cbd63757efd993402d71a93928c
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 nixos/tests/radarr.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/radarr.nix b/nixos/tests/radarr.nix
index 2033272711f4..1b07d11b8ef0 100644
--- a/nixos/tests/radarr.nix
+++ b/nixos/tests/radarr.nix
@@ -40,6 +40,12 @@
         postgres.succeed("systemctl restart radarr.service")
         postgres.wait_for_unit("radarr.service")
         postgres.wait_for_open_port(7878)
-        postgres.succeed("curl --fail http://localhost:7878/")
+        postgres.succeed(
+            "test \"$(sudo -u postgres psql -tAc "
+            "\"select count(*) from pg_tables where schemaname = 'public'\" radarr-main)\" -gt 0",
+            "test \"$(sudo -u postgres psql -tAc "
+            "\"select count(*) from pg_tables where schemaname = 'public'\" radarr-log)\" -gt 0",
+            "curl --fail http://localhost:7878/",
+        )
   '';
 }
