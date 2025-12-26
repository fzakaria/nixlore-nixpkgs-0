From: =?utf-8?q?Micha=C5=82_K=C5=82eczek?= <michal@kleczek.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] postgresqlPackages.pg_background: init at 1.5
Date: Fri, 26 Dec 2025 18:42:20 +0000
Message-ID: <474396.patch.523f74efe1c8@nixpkgs.nixlore.dev>
In-Reply-To: <474396@nixpkgs.nixlore.dev>
References: <474396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474396/commits/523f74efe1c8f682bc7e7e6c40cc4b1180869dca
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add https://github.com/vibhorkum/pg_background, which allows you to execute arbitrary SQL commands in background worker processes within PostgreSQL (version >= 9.5). It provides a convenient way to offload long-running tasks, perform operations asynchronously, and implement autonomous transactions.
---
 .../sql/postgresql/ext/pg_background.nix      | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/pg_background.nix

diff --git a/pkgs/servers/sql/postgresql/ext/pg_background.nix b/pkgs/servers/sql/postgresql/ext/pg_background.nix
new file mode 100644
index 000000000000..0c1379331b05
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pg_background.nix
@@ -0,0 +1,30 @@
+{
+  fetchFromGitHub,
+  lib,
+  postgresql,
+  postgresqlBuildExtension,
+  openssl,
+}:
+
+postgresqlBuildExtension (finalAttrs: {
+  pname = "pg_background";
+  version = "1.5";
+
+  src = fetchFromGitHub {
+    owner = "vibhorkum";
+    repo = "pg_background";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9fW5wHdo9r5fLwU8zN2EEVSWxa+7q2qMjPpMo6iCavg=";
+  };
+
+  buildInputs = postgresql.buildInputs;
+
+  meta = {
+    description = "Run PostgreSQL Commands in Background Workers";
+    homepage = "https://github.com/vibhorkum/pg_background";
+    changelog = "https://github.com/vibhorkum/pg_background/releases/tag/v${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ mkleczek ];
+    platforms = postgresql.meta.platforms;
+    license = lib.licenses.gpl3Only;
+  };
+})
