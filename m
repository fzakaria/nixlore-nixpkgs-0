From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/sonarr: verify PostgreSQL after restart
Date: Fri, 17 Jul 2026 13:26:48 +0000
Message-ID: <542948.patch.ea8abc3fa36e@nixpkgs.nixlore.dev>
In-Reply-To: <542948@nixpkgs.nixlore.dev>
References: <542948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542948/commits/ea8abc3fa36e3c68ea0f6c3fc285073c7fd88c26
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 nixos/tests/sonarr.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/sonarr.nix b/nixos/tests/sonarr.nix
index 1c908c9212d8..3527f3636a2c 100644
--- a/nixos/tests/sonarr.nix
+++ b/nixos/tests/sonarr.nix
@@ -40,6 +40,12 @@
         postgres.succeed("systemctl restart sonarr.service")
         postgres.wait_for_unit("sonarr.service")
         postgres.wait_for_open_port(8989)
-        postgres.succeed("curl --fail http://localhost:8989/")
+        postgres.succeed(
+            "test \"$(sudo -u postgres psql -tAc "
+            "\"select count(*) from pg_tables where schemaname = 'public'\" sonarr-main)\" -gt 0",
+            "test \"$(sudo -u postgres psql -tAc "
+            "\"select count(*) from pg_tables where schemaname = 'public'\" sonarr-log)\" -gt 0",
+            "curl --fail http://localhost:8989/",
+        )
   '';
 }
