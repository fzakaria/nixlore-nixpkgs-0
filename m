From: "Jakob Mandery" <mandery@tuta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/pihole-ftl: add log deleter test
Date: Mon, 09 Nov 2026 20:49:58 +0000
Message-ID: <585685.patch.ed47001d7bfd@nixpkgs.nixlore.dev>
In-Reply-To: <585685@nixpkgs.nixlore.dev>
References: <585685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585685/commits/ed47001d7bfd569cea300d30d8374190f81f30c7
X-GitHub-Login: Axerox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Insert an old and a recent entry into the query log and check that
only the old one is removed by the log deleter, and that the deleter
does not create a missing database.

Assisted-by: Claude Code (claude-opus-5-5)
---
 nixos/tests/pihole-ftl/default.nix     |  1 +
 nixos/tests/pihole-ftl/log-deleter.nix | 67 ++++++++++++++++++++++++++
 2 files changed, 68 insertions(+)
 create mode 100644 nixos/tests/pihole-ftl/log-deleter.nix

diff --git a/nixos/tests/pihole-ftl/default.nix b/nixos/tests/pihole-ftl/default.nix
index 6277037013a3..cd8cdf43c6b4 100644
--- a/nixos/tests/pihole-ftl/default.nix
+++ b/nixos/tests/pihole-ftl/default.nix
@@ -3,4 +3,5 @@
 {
   basic = runTest ./basic.nix;
   dnsmasq = runTest ./dnsmasq.nix;
+  log-deleter = runTest ./log-deleter.nix;
 }
diff --git a/nixos/tests/pihole-ftl/log-deleter.nix b/nixos/tests/pihole-ftl/log-deleter.nix
new file mode 100644
index 000000000000..efc15b8d4275
--- /dev/null
+++ b/nixos/tests/pihole-ftl/log-deleter.nix
@@ -0,0 +1,67 @@
+# Check that the query log deleter removes old entries from the FTL database
+{
+  lib,
+  pkgs,
+  ...
+}:
+
+{
+  name = "pihole-ftl-log-deleter";
+  meta.maintainers = with lib.maintainers; [ averyvigolo ];
+
+  nodes.machine = {
+    services.pihole-ftl = {
+      enable = true;
+      queryLogDeleter = {
+        enable = true;
+        age = 90;
+      };
+    };
+  };
+
+  testScript =
+    { nodes, ... }:
+    let
+      cfg = nodes.machine.services.pihole-ftl;
+      db = cfg.settings.files.database;
+      sql = "runuser -u ${cfg.user} -- ${lib.getExe cfg.package} sqlite3 ${db}";
+
+      insertRows = pkgs.writeText "insert-rows.sql" ''
+        INSERT INTO query_storage (timestamp, type, status, domain, client)
+          VALUES (CAST(strftime('%s', 'now', '-100 days') AS INT), 1, 2, 'old.example', '127.0.0.1');
+        INSERT INTO query_storage (timestamp, type, status, domain, client)
+          VALUES (CAST(strftime('%s', 'now', '-1 day') AS INT), 1, 2, 'recent.example', '127.0.0.1');
+      '';
+      countRows = pkgs.writeText "count-rows.sql" ''
+        SELECT count(*) FROM query_storage WHERE domain IN ('old.example', 'recent.example');
+      '';
+      remainingRows = pkgs.writeText "remaining-rows.sql" ''
+        SELECT domain FROM query_storage WHERE domain IN ('old.example', 'recent.example');
+      '';
+    in
+    ''
+      machine.wait_for_unit("pihole-ftl.service")
+
+      # FTL creates the database asynchronously after startup
+      machine.wait_until_succeeds(
+        "${sql} \"SELECT name FROM sqlite_master WHERE type = 'table' AND name = 'query_storage'\" | grep -q query_storage"
+      )
+
+      # Stop FTL so that it does not write to the database concurrently
+      machine.systemctl("stop pihole-ftl.service")
+
+      with subtest("old query log entries are deleted"):
+        machine.succeed("${sql} < ${insertRows}")
+        assert machine.succeed("${sql} < ${countRows}").strip() == "2"
+
+        machine.succeed("systemctl start pihole-ftl-log-deleter.service")
+
+        remaining = machine.succeed("${sql} < ${remainingRows}").split()
+        assert remaining == ["recent.example"], f"expected only the recent entry to remain, got {remaining}"
+
+      with subtest("the deleter does not create a missing database"):
+        machine.succeed("mv ${db} ${db}.bak")
+        machine.succeed("systemctl start pihole-ftl-log-deleter.service")
+        machine.fail("test -e ${db}")
+    '';
+}
