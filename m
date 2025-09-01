From: "steve-chavez" <stevechavezast@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pg_csv: init at 1.0
Date: Mon, 01 Sep 2025 14:49:19 +0000
Message-ID: <439223.patch.73589bae9524@nixpkgs.nixlore.dev>
In-Reply-To: <439223@nixpkgs.nixlore.dev>
References: <439223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439223/commits/73589bae9524e6cd232b903f975546c38acd454a
X-GitHub-Login: steve-chavez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[pg_csv](https://github.com/PostgREST/pg_csv) offers flexible CSV
processing, with some advantages over the `COPY..CSV` command.
---
 pkgs/servers/sql/postgresql/ext/pg_csv.nix | 27 ++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/pg_csv.nix

diff --git a/pkgs/servers/sql/postgresql/ext/pg_csv.nix b/pkgs/servers/sql/postgresql/ext/pg_csv.nix
new file mode 100644
index 000000000000..89629c97b2f9
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pg_csv.nix
@@ -0,0 +1,27 @@
+{
+  fetchFromGitHub,
+  lib,
+  postgresql,
+  postgresqlBuildExtension,
+}:
+
+postgresqlBuildExtension (finalAttrs: {
+  pname = "pg_csv";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "PostgREST";
+    repo = "pg_csv";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Sw9eMpzz+suotJQ2KHgT0dQAF8OGFojJIhOC8tZ750o=";
+  };
+
+  meta = {
+    description = "Flexible CSV processing for Postgres";
+    homepage = "https://github.com/PostgREST/pg_csv";
+    changelog = "https://github.com/PostgREST/pg_csv/releases/tag/v${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ steve-chavez ];
+    platforms = postgresql.meta.platforms;
+    license = lib.licenses.mit;
+  };
+})
