From: "nkalupahana" <avishkank@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] postgresqlPackages.lead: init at 1.0.6-unstable-2026-10-08
Date: Fri, 20 Nov 2026 22:24:39 +0000
Message-ID: <591040.patch.e1e0c3930d7d@nixpkgs.nixlore.dev>
In-Reply-To: <591040@nixpkgs.nixlore.dev>
References: <591040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591040/commits/e1e0c3930d7d97872b32d34e38505875696eb5c5
X-GitHub-Login: nkalupahana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code, Opus 5.5
---
 pkgs/servers/sql/postgresql/ext/lead.nix | 67 ++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/lead.nix

diff --git a/pkgs/servers/sql/postgresql/ext/lead.nix b/pkgs/servers/sql/postgresql/ext/lead.nix
new file mode 100644
index 000000000000..ccec92698bd7
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/lead.nix
@@ -0,0 +1,67 @@
+{
+  buildPgrxExtension,
+  cargo-pgrx_0_19_1,
+  fetchFromGitHub,
+  lib,
+  postgresql,
+  postgresqlTestExtension,
+  unstableGitUpdater,
+}:
+
+buildPgrxExtension (finalAttrs: {
+  inherit postgresql;
+  cargo-pgrx = cargo-pgrx_0_19_1;
+
+  pname = "lead";
+  version = "1.0.6-unstable-2026-10-08";
+
+  src = fetchFromGitHub {
+    owner = "planetscale";
+    repo = "lead";
+    rev = "e3ed2f4ce1388167b0254a0c0c706a61d0a37d83";
+    hash = "sha256-cS9aeqzyaMlPA/2gfGy+D9HBWAg6O1WJRb3Fj2JlR7A=";
+  };
+
+  cargoHash = "sha256-6mPata6OToUzQfIRQOI3/KeaMOzNkdFQ+YH6mVu/l4E=";
+
+  cargoPgrxFlags = [
+    "--package"
+    "tin"
+  ];
+  buildFeatures = [ "pg${lib.versions.major postgresql.version}" ];
+
+  # pgrx tests try to install the extension into the postgresql nix store
+  doCheck = false;
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  passthru.tests.extension = postgresqlTestExtension {
+    inherit (finalAttrs) finalPackage;
+    sql = ''
+      CREATE EXTENSION tin;
+      CREATE TABLE docs (body text);
+      CREATE INDEX ON docs USING tin (body);
+      INSERT INTO docs VALUES ('hello world'), ('goodbye moon');
+    '';
+    asserts = [
+      {
+        query = "SELECT count(*) FROM docs WHERE body ==> 'hello'";
+        expected = "1";
+        description = "tin search matches a single document";
+      }
+    ];
+  };
+
+  meta = {
+    description = "Non-production Postgres text-search extension for using PlanetScale TIN in development";
+    homepage = "https://github.com/planetscale/lead";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ nkalupahana ];
+    platforms = postgresql.meta.platforms;
+    broken =
+      !(lib.elem (lib.versions.major postgresql.version) [
+        "17"
+        "18"
+      ]);
+  };
+})
