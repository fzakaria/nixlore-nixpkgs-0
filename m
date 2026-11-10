From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] go-migrate: modernize
Date: Tue, 10 Nov 2026 02:55:46 +0000
Message-ID: <585881.patch.2c155d3b4551@nixpkgs.nixlore.dev>
In-Reply-To: <585881@nixpkgs.nixlore.dev>
References: <585881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585881/commits/2c155d3b45517bf063eabf8b37efadc84e023d58
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- switch fetchFromGitHub to tag and hash (hash unchanged)
- add nix-update-script to passthru.updateScript
- add passthru.tests (sqlite migration and drivers CLI verification)
- add meta.changelog and refine meta.description

Assisted-by: Antigravity (gemini-3.8-flash)
---
 pkgs/by-name/go/go-migrate/package.nix | 70 ++++++++++++++++++++++++--
 1 file changed, 67 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-migrate/package.nix b/pkgs/by-name/go/go-migrate/package.nix
index 521cb2a032f6..4f8388adc9ef 100644
--- a/pkgs/by-name/go/go-migrate/package.nix
+++ b/pkgs/by-name/go/go-migrate/package.nix
@@ -2,6 +2,9 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
+  runCommand,
+  sqlite,
   versionCheckHook,
 }:
 
@@ -12,8 +15,8 @@ buildGoModule (finalAttrs: {
   src = fetchFromGitHub {
     owner = "golang-migrate";
     repo = "migrate";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-t65zqD0oQ/E3VxKOGkKIZRm6eFCT9ISnZ4vFzq5rNho=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-t65zqD0oQ/E3VxKOGkKIZRm6eFCT9ISnZ4vFzq5rNho=";
   };
 
   proxyVendor = true; # darwin/linux hash mismatch
@@ -58,9 +61,70 @@ buildGoModule (finalAttrs: {
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      sqlite =
+        runCommand "go-migrate-sqlite-test"
+          {
+            nativeBuildInputs = [
+              finalAttrs.finalPackage
+              sqlite
+            ];
+          }
+          ''
+            mkdir migrations
+            cat > migrations/1_init.up.sql <<'EOF'
+            CREATE TABLE test_table (id INTEGER PRIMARY KEY, name TEXT);
+            EOF
+            cat > migrations/1_init.down.sql <<'EOF'
+            DROP TABLE test_table;
+            EOF
+
+            migrate -path migrations -database "sqlite3://test.db" up
+            sqlite3 test.db ".schema test_table" | grep -q "test_table"
+
+            migrate -path migrations -database "sqlite3://test.db" down -all
+            if sqlite3 test.db ".schema test_table" | grep -q "test_table"; then
+              echo "test_table still exists after down migration" >&2
+              exit 1
+            fi
+
+            touch $out
+          '';
+      drivers =
+        runCommand "go-migrate-drivers-test"
+          {
+            nativeBuildInputs = [ finalAttrs.finalPackage ];
+          }
+          ''
+            help_output=$(migrate -help 2>&1)
+            source_drivers=$(sed -n 's/^Source drivers: //p' <<<"$help_output")
+            database_drivers=$(sed -n 's/^Database drivers: //p' <<<"$help_output")
+
+            for src in bitbucket file gcs github github-ee gitlab go-bindata godoc-vfs s3; do
+              if ! grep -Eq "(^| )''${src}(,|$)" <<<"$source_drivers"; then
+                echo "Missing source driver: $src" >&2
+                exit 1
+              fi
+            done
+
+            for db in clickhouse postgres postgresql sqlite3 spanner; do
+              if ! grep -Eq "(^| )''${db}(,|$)" <<<"$database_drivers"; then
+                echo "Missing database driver: $db" >&2
+                exit 1
+              fi
+            done
+
+            touch $out
+          '';
+    };
+  };
+
   meta = {
     homepage = "https://github.com/golang-migrate/migrate";
-    description = "Database migrations. CLI and Golang library";
+    changelog = "https://github.com/golang-migrate/migrate/releases/tag/${finalAttrs.src.tag}";
+    description = "CLI for database migrations";
     maintainers = with lib.maintainers; [ kleinbem ];
     license = lib.licenses.mit;
     mainProgram = "migrate";
