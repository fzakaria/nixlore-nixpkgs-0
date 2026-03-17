From: "Adam" <19240940+ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/litestream: use tmpfiles.settings, drop redundant interpolation
Date: Tue, 17 Mar 2026 02:41:07 +0000
Message-ID: <500605.patch.352d41c5d9af@nixpkgs.nixlore.dev>
In-Reply-To: <500605@nixpkgs.nixlore.dev>
References: <500605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500605/commits/352d41c5d9af8a62c282bfd00fe14bd2ad9e1f16
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/litestream.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/litestream.nix b/nixos/tests/litestream.nix
index 6161742b539e..f879226e6f56 100644
--- a/nixos/tests/litestream.nix
+++ b/nixos/tests/litestream.nix
@@ -17,7 +17,7 @@ in
         settings = {
           socket = {
             enabled = true;
-            path = "${socketPath}";
+            path = socketPath;
           };
           dbs = [
             {
@@ -34,10 +34,18 @@ in
       };
       # Litestream 0.5.x writes to the database (_litestream_seq table),
       # so grafana's data directory must be group-writable.
-      systemd.tmpfiles.rules = [
-        "d /var/lib/grafana 0750 grafana grafana -"
-        "d /var/lib/grafana/data 2770 grafana grafana -"
-      ];
+      systemd.tmpfiles.settings."10-litestream" = {
+        "/var/lib/grafana".d = {
+          mode = "0750";
+          user = "grafana";
+          group = "grafana";
+        };
+        "/var/lib/grafana/data".d = {
+          mode = "2770";
+          user = "grafana";
+          group = "grafana";
+        };
+      };
       systemd.services.grafana.serviceConfig = {
         ExecStartPre = lib.mkAfter "+${pkgs.sqlite}/bin/sqlite3 ${dbPath} 'PRAGMA journal_mode=WAL;'";
         UMask = lib.mkForce "0007";
