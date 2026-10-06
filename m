From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/freshrss: add updater test
Date: Tue, 06 Oct 2026 22:23:08 +0000
Message-ID: <571089.patch.5d4c245da4e5@nixpkgs.nixlore.dev>
In-Reply-To: <571089@nixpkgs.nixlore.dev>
References: <571089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571089/commits/5d4c245da4e5a9a883119509ebb360dd87efbe98
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test that the feed updater actually fetches articles from a locally
hosted feed allowed via internalHostAllowlist.

Assisted-by: claude-opus-5-5
---
 nixos/tests/freshrss/default.nix |  1 +
 nixos/tests/freshrss/updater.nix | 84 ++++++++++++++++++++++++++++++++
 2 files changed, 85 insertions(+)
 create mode 100644 nixos/tests/freshrss/updater.nix

diff --git a/nixos/tests/freshrss/default.nix b/nixos/tests/freshrss/default.nix
index b5af365749df..707fb63b4a6f 100644
--- a/nixos/tests/freshrss/default.nix
+++ b/nixos/tests/freshrss/default.nix
@@ -7,4 +7,5 @@
   pgsql = runTest ./pgsql.nix;
   nginx-sqlite = runTest ./nginx-sqlite.nix;
   caddy-sqlite = runTest ./caddy-sqlite.nix;
+  updater = runTest ./updater.nix;
 }
diff --git a/nixos/tests/freshrss/updater.nix b/nixos/tests/freshrss/updater.nix
new file mode 100644
index 000000000000..e13c3c12b2c1
--- /dev/null
+++ b/nixos/tests/freshrss/updater.nix
@@ -0,0 +1,84 @@
+{ lib, ... }:
+let
+  feedPort = 8080;
+in
+{
+  name = "freshrss-updater";
+  meta.maintainers = with lib.maintainers; [
+    stunkymonkey
+  ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.freshrss = {
+        enable = true;
+        baseUrl = "http://localhost";
+        passwordFile = pkgs.writeText "password" "secret";
+        internalHostAllowlist = [ "127.0.0.1:${toString feedPort}" ];
+      };
+
+      # Serve a feed from the local host, which FreshRSS blocks unless allowlisted.
+      services.nginx.virtualHosts.feed = {
+        listen = [
+          {
+            addr = "127.0.0.1";
+            port = feedPort;
+          }
+        ];
+        root = pkgs.writeTextDir "feed.xml" ''
+          <?xml version="1.0" encoding="UTF-8"?>
+          <rss version="2.0">
+            <channel>
+              <title>Test feed</title>
+              <link>http://127.0.0.1:${toString feedPort}/</link>
+              <description>Test feed</description>
+              <item>
+                <title>Hello from the test feed</title>
+                <link>http://127.0.0.1:${toString feedPort}/hello</link>
+                <guid>hello</guid>
+                <description>Hello</description>
+              </item>
+            </channel>
+          </rss>
+        '';
+      };
+
+      environment.etc."freshrss-test.opml".text = ''
+        <?xml version="1.0" encoding="UTF-8"?>
+        <opml version="2.0">
+          <head><title>Test</title></head>
+          <body>
+            <outline text="Test feed" type="rss" xmlUrl="http://127.0.0.1:${toString feedPort}/feed.xml"/>
+          </body>
+        </opml>
+      '';
+
+      environment.systemPackages = [ pkgs.sqlite ];
+    };
+
+  testScript =
+    { nodes, ... }:
+    let
+      cfg = nodes.machine.services.freshrss;
+      db = "${cfg.dataDir}/users/${cfg.defaultUser}/db.sqlite";
+    in
+    ''
+      machine.wait_for_unit("multi-user.target")
+      machine.wait_for_unit("freshrss-config.service")
+      machine.wait_for_open_port(${toString feedPort})
+
+      machine.succeed(
+        "cd ${cfg.package} && sudo -u ${cfg.user} env DATA_PATH=${cfg.dataDir} "
+        + "./cli/import-for-user.php --user ${cfg.defaultUser} --filename /etc/freshrss-test.opml"
+      )
+      # The import already refreshes the feed; force the updater to fetch it again.
+      machine.succeed("sqlite3 ${db} 'DELETE FROM entry; UPDATE feed SET lastUpdate = 0'")
+
+      machine.succeed("systemctl start freshrss-updater.service")
+
+      machine.succeed(
+        "sqlite3 ${db} \"SELECT title FROM entry\" | grep 'Hello from the test feed'"
+      )
+    '';
+}
