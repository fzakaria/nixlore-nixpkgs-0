From: "Maxim Bronnikov" <bronnikovmr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] postgresqlPackages.pg_local_cache: init at 3.1.0
Date: Sat, 10 Oct 2026 00:06:41 +0000
Message-ID: <572290.patch.57c7561307c3@nixpkgs.nixlore.dev>
In-Reply-To: <572290@nixpkgs.nixlore.dev>
References: <572290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572290/commits/57c7561307c38db8c31e5ab0c0e3fbe069a64899
X-GitHub-Login: maxbronnikov10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (gpt-6-luna)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../sql/postgresql/ext/pg_local_cache.nix     | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/pg_local_cache.nix

diff --git a/pkgs/servers/sql/postgresql/ext/pg_local_cache.nix b/pkgs/servers/sql/postgresql/ext/pg_local_cache.nix
new file mode 100644
index 000000000000..25f78ae06667
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pg_local_cache.nix
@@ -0,0 +1,30 @@
+{
+  fetchFromGitHub,
+  lib,
+  openssl,
+  postgresql,
+  postgresqlBuildExtension,
+}:
+
+postgresqlBuildExtension (finalAttrs: {
+  pname = "pg_local_cache";
+  version = "3.1.0";
+
+  src = fetchFromGitHub {
+    owner = "profundium";
+    repo = "pg_local_cache";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TZP9BtDUDMCQEUuttBu7PzgPL8rxc3hJQ+KfFwdM0yk=";
+  };
+
+  buildInputs = [ openssl ];
+
+  meta = {
+    description = "Transaction-aware PostgreSQL primary-key row cache served over RESP";
+    homepage = "https://github.com/profundium/pg_local_cache";
+    changelog = "https://github.com/profundium/pg_local_cache/releases/tag/v${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ maxbronnikov10 ];
+    platforms = postgresql.meta.platforms;
+    license = lib.licenses.mit;
+  };
+})
