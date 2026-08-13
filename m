From: "frectonz" <fraol0912@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pg_when: init at 0.1.10
Date: Thu, 13 Aug 2026 01:58:22 +0000
Message-ID: <552091.patch.664f0bbc6ca7@nixpkgs.nixlore.dev>
In-Reply-To: <552091@nixpkgs.nixlore.dev>
References: <552091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552091/commits/664f0bbc6ca79839bf3d88d3d00fd69aff6aaab4
X-GitHub-Login: frectonz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pg_when.nix | 67 +++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/pg_when.nix

diff --git a/pkgs/servers/sql/postgresql/ext/pg_when.nix b/pkgs/servers/sql/postgresql/ext/pg_when.nix
new file mode 100644
index 000000000000..2ddb805b6b66
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pg_when.nix
@@ -0,0 +1,67 @@
+{
+  buildPgrxExtension,
+  cargo-pgrx_0_18_0,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  postgresql,
+  postgresqlTestExtension,
+  tzdata,
+}:
+buildPgrxExtension (finalAttrs: {
+  inherit postgresql;
+  cargo-pgrx = cargo-pgrx_0_18_0;
+
+  pname = "pg_when";
+  version = "0.1.10";
+
+  src = fetchFromGitHub {
+    owner = "frectonz";
+    repo = "pg-when";
+    tag = finalAttrs.version;
+    hash = "sha256-2+YCxOB3Svl1DY4mNQg4giks8/fagHAXQ0K16PR96hM=";
+  };
+
+  cargoHash = "sha256-pHY71+egTX9AU8nNeDHCymmaFsz+2JYmRGqKq4uT7w4=";
+
+  # pgrx tests try to install the extension into the postgresql nix store
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  passthru.tests.extension = postgresqlTestExtension {
+    inherit (finalAttrs) finalPackage;
+
+    # timezone lookups need an IANA time zone database
+    env.TZDIR = "${tzdata}/share/zoneinfo";
+
+    sql = ''
+      CREATE EXTENSION pg_when;
+    '';
+    asserts = [
+      {
+        query = "when_is('December 31, 2026 at evening in Asia/Tokyo')";
+        expected = "TIMESTAMPTZ '2026-12-31 18:00:00+09'";
+        description = "exact date with a time keyword and a named timezone resolves correctly";
+      }
+      {
+        query = "seconds_at('January 1, 2000 at midnight in UTC+3')";
+        expected = "946674000";
+        description = "UNIX timestamp accounts for the UTC offset";
+      }
+      {
+        query = "millis_at('1970-01-01 at midnight')";
+        expected = "0";
+        description = "UNIX epoch is zero milliseconds";
+      }
+    ];
+  };
+
+  meta = {
+    description = "PostgreSQL extension for creating time values with natural language";
+    homepage = "https://github.com/frectonz/pg-when";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ frectonz ];
+    platforms = postgresql.meta.platforms;
+  };
+})
