From: "Simon Andrews" <simon-andrews@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] postgresqlPackages.pg_jsonschema: init at 0.3.4
Date: Tue, 01 Dec 2026 04:26:08 +0000
Message-ID: <595939.patch.e71c63cb66e3@nixpkgs.nixlore.dev>
In-Reply-To: <595939@nixpkgs.nixlore.dev>
References: <595939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595939/commits/e71c63cb66e3895209029ce4c67ac991e59c0b08
X-GitHub-Login: simon-andrews
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../sql/postgresql/ext/pg_jsonschema.nix      | 69 +++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/pg_jsonschema.nix

diff --git a/pkgs/servers/sql/postgresql/ext/pg_jsonschema.nix b/pkgs/servers/sql/postgresql/ext/pg_jsonschema.nix
new file mode 100644
index 000000000000..6a4c6a6575f1
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pg_jsonschema.nix
@@ -0,0 +1,69 @@
+{
+  buildPgrxExtension,
+  cargo-pgrx_0_16_1,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  postgresql,
+  postgresqlTestExtension,
+}:
+
+buildPgrxExtension (finalAttrs: {
+  inherit postgresql;
+  cargo-pgrx = cargo-pgrx_0_16_1;
+
+  pname = "pg_jsonschema";
+  version = "0.3.4";
+
+  src = fetchFromGitHub {
+    owner = "supabase";
+    repo = "pg_jsonschema";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tM8XEHvnmN5KlwXOOdPJHUZBj5+tKJge7hxdqqgWlE8=";
+  };
+
+  cargoHash = "sha256-oZR91U5AAXDjGrn7CSdSyJAIX0Lwt3Xn0hSbJrjGDuQ=";
+
+  # pgrx tests try to install the extension into postgresql nix store
+  doCheck = false;
+
+  passthru = {
+    updateScript = nix-update-script { };
+
+    tests.extension = postgresqlTestExtension {
+      inherit (finalAttrs) finalPackage;
+      sql = ''
+        CREATE EXTENSION pg_jsonschema;
+      '';
+      asserts = [
+        {
+          query = ''json_matches_schema('{"type": "object"}', '{"a": 1}')'';
+          expected = "true";
+          description = "json instance matching the schema is accepted";
+        }
+        {
+          query = ''jsonb_matches_schema('{"type": "object", "required": ["a"]}', '{}')'';
+          expected = "false";
+          description = "jsonb instance missing a required property is rejected";
+        }
+        {
+          query = ''jsonschema_is_valid('{"type": "not-a-type"}')'';
+          expected = "false";
+          description = "invalid schema is detected";
+        }
+      ];
+    };
+  };
+
+  meta = {
+    description = "JSON Schema validation functions for PostgreSQL";
+    homepage = "https://github.com/supabase/pg_jsonschema";
+    changelog = "https://github.com/supabase/pg_jsonschema/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ simon-andrews ];
+    # PostgreSQL 19 is not yet supported; check after next package update.
+    broken =
+      lib.warnIf (finalAttrs.version != "0.3.4") "Is postgresql19Packages.pg_jsonschema still broken?"
+        (lib.versionAtLeast postgresql.version "19");
+  };
+})
