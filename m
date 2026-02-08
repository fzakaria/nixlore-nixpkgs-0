From: =?utf-8?q?Micha=C5=82_K=C5=82eczek?= <michal@kleczek.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pg_tracing: init at 0.1.3
Date: Sun, 08 Feb 2026 16:20:55 +0000
Message-ID: <488387.patch.ea7983fa06b9@nixpkgs.nixlore.dev>
In-Reply-To: <488387@nixpkgs.nixlore.dev>
References: <488387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488387/commits/ea7983fa06b95af2515b378b148f729738bc0f30
X-GitHub-Login: mkleczek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pg_tracing is a PostgreSQL extension that generates server-side spans for distributed tracing.
This extension enables end-to-end tracing with visibility into PostgreSQL query execution.
---
 .../servers/sql/postgresql/ext/pg_tracing.nix | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/pg_tracing.nix

diff --git a/pkgs/servers/sql/postgresql/ext/pg_tracing.nix b/pkgs/servers/sql/postgresql/ext/pg_tracing.nix
new file mode 100644
index 000000000000..4230e9971a4c
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pg_tracing.nix
@@ -0,0 +1,30 @@
+{
+  fetchFromGitHub,
+  lib,
+  postgresql,
+  postgresqlBuildExtension,
+  curl,
+}:
+
+postgresqlBuildExtension (finalAttrs: {
+  pname = "pg_tracing";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "DataDog";
+    repo = "pg_tracing";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5W1lOpY0RrBsYQPUSD8xKCedLktI+GGkn0xGlqJ0N6c=";
+  };
+
+  buildInputs = [ curl ];
+
+  meta = {
+    description = "PostgreSQL extension that generates server-side spans for distributed tracing";
+    homepage = "https://github.com/DataDog/pg_tracing";
+    changelog = "https://github.com/DataDog/pg_tracing/releases/tag/v${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ mkleczek ];
+    platforms = postgresql.meta.platforms;
+    license = lib.licenses.mit;
+  };
+})
