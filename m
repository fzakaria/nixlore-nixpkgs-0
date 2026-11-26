From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixosTests.hister: rename to nixosTests.nogon
Date: Thu, 26 Nov 2026 13:22:53 +0000
Message-ID: <593627.patch.3e4919947c6d@nixpkgs.nixlore.dev>
In-Reply-To: <593627@nixpkgs.nixlore.dev>
References: <593627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593627/commits/3e4919947c6d1ab3ea8797912f13b2ae3b5d2ef4
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/tests/all-tests.nix |   2 +-
 nixos/tests/hister.nix    | 146 --------------------------------------
 nixos/tests/nogon.nix     | 146 ++++++++++++++++++++++++++++++++++++++
 3 files changed, 147 insertions(+), 147 deletions(-)
 delete mode 100644 nixos/tests/hister.nix
 create mode 100644 nixos/tests/nogon.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1a5790fe9cd5..3d7e7634f896 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -863,7 +863,6 @@ in
   # This test happens to work on x86_64-linux but not on other platforms.
   hibernate = handleTestOn [ "x86_64-linux" ] ./hibernate.nix { };
   hickory-dns = runTest ./hickory-dns.nix;
-  hister = runTest ./hister.nix;
   hitch = runTest ./hitch;
   hledger-web = runTest ./hledger-web.nix;
   hockeypuck = runTest ./hockeypuck.nix;
@@ -1307,6 +1306,7 @@ in
   nixseparatedebuginfod2 = runTest ./nixseparatedebuginfod2.nix;
   nmtrust = runTest ./nmtrust.nix;
   node-red = runTest ./node-red.nix;
+  nogon = runTest ./nogon.nix;
   nohang = runTest ./nohang.nix;
   nomad = runTest ./nomad.nix;
   nominatim = runTest ./nominatim.nix;
diff --git a/nixos/tests/hister.nix b/nixos/tests/hister.nix
deleted file mode 100644
index 9958581f180a..000000000000
--- a/nixos/tests/hister.nix
+++ /dev/null
@@ -1,146 +0,0 @@
-{ lib, pkgs, ... }:
-let
-  configPathConfig = pkgs.writeText "hister-config.yml" ''
-    app:
-      title: NixOS Hister Config Path
-      search_url: https://config.example.invalid/?q={query}
-    hotkeys:
-      web:
-        alt+c: open_query_in_search_engine
-  '';
-in
-{
-  name = "hister";
-
-  meta = {
-    maintainers = with lib.maintainers; [ _4evy ];
-  };
-
-  nodes.machine = {
-    environment.systemPackages = [ pkgs.jq ];
-
-    systemd.tmpfiles.settings."10-hister-env"."/run/hister.env"."f" = {
-      mode = "0600";
-      user = "root";
-      group = "root";
-      argument = "HISTER__APP__ACCESS_TOKEN=test-token";
-    };
-
-    specialisation = {
-      inline_settings.configuration.services.hister = {
-        enable = true;
-        port = 4433;
-        environmentFile = "/run/hister.env";
-        settings = {
-          app = {
-            log_level = "debug";
-            title = "NixOS Hister";
-            search_url = "https://search.example.invalid/?q={query}";
-            open_results_on_new_tab = true;
-          };
-          hotkeys.web."alt+n" = "open_query_in_search_engine";
-        };
-      };
-
-      config_file.configuration.services.hister = {
-        enable = true;
-        port = 4434;
-        configPath = configPathConfig;
-      };
-
-      custom_data_dir.configuration.services.hister = {
-        enable = true;
-        port = 4435;
-        dataDir = "/srv/hister-data";
-        settings.app.title = "NixOS Hister Custom Data";
-      };
-    };
-  };
-
-  testScript =
-    { nodes, ... }:
-    let
-      switchTo =
-        name:
-        "${nodes.machine.system.build.toplevel}/specialisation/${name}/bin/switch-to-configuration test";
-    in
-    ''
-      start_all()
-
-      with subtest("inline settings"):
-        machine.succeed("${switchTo "inline_settings"}")
-        machine.systemctl("restart hister.service")
-        machine.wait_for_unit("hister.service")
-        machine.wait_for_open_port(4433)
-        machine.succeed("curl -fsS http://localhost:4433/ | grep -F '<title>Hister</title>'")
-        machine.succeed("test $(stat -c %a /var/lib/hister) = 750")
-        machine.succeed("test $(stat -c %a /run/hister) = 750")
-        machine.succeed("test -s /run/hister/tui.yaml")
-        machine.succeed("test -s /var/lib/hister/db.sqlite3")
-        machine.succeed("test -s /var/lib/hister/.secret_key")
-        machine.succeed("test -s /var/lib/hister/rules.json")
-        machine.succeed(
-            "curl -fsS http://localhost:4433/api/config"
-            + " | jq -e "
-            + "'"
-            + '.baseUrl == "http://127.0.0.1:4433"'
-            + ' and .title == "NixOS Hister"'
-            + ' and .searchUrl == "https://search.example.invalid/?q={query}"'
-            + ' and .openResultsOnNewTab == true'
-            + ' and .hotkeys."alt+n" == "open_query_in_search_engine"'
-            + ' and .authMode == "token"'
-            + "'"
-        )
-        machine.fail("journalctl -u hister.service | grep -F 'Failed to create tui.yaml'")
-
-      with subtest("configPath"):
-        machine.succeed("${switchTo "config_file"}")
-        machine.systemctl("restart hister.service")
-        machine.wait_for_unit("hister.service")
-        machine.wait_for_open_port(4434)
-        machine.succeed("curl -fsS http://localhost:4434/ >/dev/null")
-        machine.succeed("test $(stat -c %a /run/hister) = 750")
-        machine.succeed("test -s /run/hister/tui.yaml")
-        machine.succeed("test -s /var/lib/hister/db.sqlite3")
-        machine.succeed("test -s /var/lib/hister/.secret_key")
-        machine.succeed("test -s /var/lib/hister/rules.json")
-        machine.succeed(
-            "curl -fsS http://localhost:4434/api/config"
-            + " | jq -e "
-            + "'"
-            + '.baseUrl == "http://127.0.0.1:4434"'
-            + ' and .title == "NixOS Hister Config Path"'
-            + ' and .searchUrl == "https://config.example.invalid/?q={query}"'
-            + ' and .hotkeys."alt+c" == "open_query_in_search_engine"'
-            + ' and .authMode == "none"'
-            + "'"
-        )
-        machine.fail("journalctl -u hister.service | grep -F 'Failed to create tui.yaml'")
-
-      with subtest("custom dataDir"):
-        machine.systemctl("stop hister.service")
-        machine.succeed("rm -rf /var/lib/hister")
-        machine.succeed("${switchTo "custom_data_dir"}")
-        machine.systemctl("restart hister.service")
-        machine.wait_for_unit("hister.service")
-        machine.wait_for_open_port(4435)
-        machine.succeed("curl -fsS http://localhost:4435/ >/dev/null")
-        machine.succeed("test $(stat -c %U:%G:%a /srv/hister-data) = hister:hister:750")
-        machine.succeed("test $(stat -c %a /run/hister) = 750")
-        machine.succeed("test -s /run/hister/tui.yaml")
-        machine.succeed("test -s /srv/hister-data/db.sqlite3")
-        machine.succeed("test -s /srv/hister-data/.secret_key")
-        machine.succeed("test -s /srv/hister-data/rules.json")
-        machine.succeed("test ! -e /var/lib/hister")
-        machine.succeed(
-            "curl -fsS http://localhost:4435/api/config"
-            + " | jq -e "
-            + "'"
-            + '.baseUrl == "http://127.0.0.1:4435"'
-            + ' and .title == "NixOS Hister Custom Data"'
-            + ' and .authMode == "none"'
-            + "'"
-        )
-        machine.fail("journalctl -u hister.service | grep -F 'Failed to create tui.yaml'")
-    '';
-}
diff --git a/nixos/tests/nogon.nix b/nixos/tests/nogon.nix
new file mode 100644
index 000000000000..c846602ce801
--- /dev/null
+++ b/nixos/tests/nogon.nix
@@ -0,0 +1,146 @@
+{ lib, pkgs, ... }:
+let
+  configPathConfig = pkgs.writeText "nogon-config.yml" ''
+    app:
+      title: NixOS Nogon Config Path
+      search_url: https://config.example.invalid/?q={query}
+    hotkeys:
+      web:
+        alt+c: open_query_in_search_engine
+  '';
+in
+{
+  name = "nogon";
+
+  meta = {
+    maintainers = with lib.maintainers; [ _4evy ];
+  };
+
+  nodes.machine = {
+    environment.systemPackages = [ pkgs.jq ];
+
+    systemd.tmpfiles.settings."10-nogon-env"."/run/nogon.env"."f" = {
+      mode = "0600";
+      user = "root";
+      group = "root";
+      argument = "NOGON__APP__ACCESS_TOKEN=test-token";
+    };
+
+    specialisation = {
+      inline_settings.configuration.services.nogon = {
+        enable = true;
+        port = 4433;
+        environmentFile = "/run/nogon.env";
+        settings = {
+          app = {
+            log_level = "debug";
+            title = "NixOS Nogon";
+            search_url = "https://search.example.invalid/?q={query}";
+            open_results_on_new_tab = true;
+          };
+          hotkeys.web."alt+n" = "open_query_in_search_engine";
+        };
+      };
+
+      config_file.configuration.services.nogon = {
+        enable = true;
+        port = 4434;
+        configPath = configPathConfig;
+      };
+
+      custom_data_dir.configuration.services.nogon = {
+        enable = true;
+        port = 4435;
+        dataDir = "/srv/nogon-data";
+        settings.app.title = "NixOS Nogon Custom Data";
+      };
+    };
+  };
+
+  testScript =
+    { nodes, ... }:
+    let
+      switchTo =
+        name:
+        "${nodes.machine.system.build.toplevel}/specialisation/${name}/bin/switch-to-configuration test";
+    in
+    ''
+      start_all()
+
+      with subtest("inline settings"):
+        machine.succeed("${switchTo "inline_settings"}")
+        machine.systemctl("restart nogon.service")
+        machine.wait_for_unit("nogon.service")
+        machine.wait_for_open_port(4433)
+        machine.succeed("curl -fsS http://localhost:4433/ | grep -F '<title>Nogon</title>'")
+        machine.succeed("test $(stat -c %a /var/lib/nogon) = 750")
+        machine.succeed("test $(stat -c %a /run/nogon) = 750")
+        machine.succeed("test -s /run/nogon/tui.yaml")
+        machine.succeed("test -s /var/lib/nogon/db.sqlite3")
+        machine.succeed("test -s /var/lib/nogon/.secret_key")
+        machine.succeed("test -s /var/lib/nogon/rules.json")
+        machine.succeed(
+            "curl -fsS http://localhost:4433/api/config"
+            + " | jq -e "
+            + "'"
+            + '.baseUrl == "http://127.0.0.1:4433"'
+            + ' and .title == "NixOS Nogon"'
+            + ' and .searchUrl == "https://search.example.invalid/?q={query}"'
+            + ' and .openResultsOnNewTab == true'
+            + ' and .hotkeys."alt+n" == "open_query_in_search_engine"'
+            + ' and .authMode == "token"'
+            + "'"
+        )
+        machine.fail("journalctl -u nogon.service | grep -F 'Failed to create tui.yaml'")
+
+      with subtest("configPath"):
+        machine.succeed("${switchTo "config_file"}")
+        machine.systemctl("restart nogon.service")
+        machine.wait_for_unit("nogon.service")
+        machine.wait_for_open_port(4434)
+        machine.succeed("curl -fsS http://localhost:4434/ >/dev/null")
+        machine.succeed("test $(stat -c %a /run/nogon) = 750")
+        machine.succeed("test -s /run/nogon/tui.yaml")
+        machine.succeed("test -s /var/lib/nogon/db.sqlite3")
+        machine.succeed("test -s /var/lib/nogon/.secret_key")
+        machine.succeed("test -s /var/lib/nogon/rules.json")
+        machine.succeed(
+            "curl -fsS http://localhost:4434/api/config"
+            + " | jq -e "
+            + "'"
+            + '.baseUrl == "http://127.0.0.1:4434"'
+            + ' and .title == "NixOS Nogon Config Path"'
+            + ' and .searchUrl == "https://config.example.invalid/?q={query}"'
+            + ' and .hotkeys."alt+c" == "open_query_in_search_engine"'
+            + ' and .authMode == "none"'
+            + "'"
+        )
+        machine.fail("journalctl -u nogon.service | grep -F 'Failed to create tui.yaml'")
+
+      with subtest("custom dataDir"):
+        machine.systemctl("stop nogon.service")
+        machine.succeed("rm -rf /var/lib/nogon")
+        machine.succeed("${switchTo "custom_data_dir"}")
+        machine.systemctl("restart nogon.service")
+        machine.wait_for_unit("nogon.service")
+        machine.wait_for_open_port(4435)
+        machine.succeed("curl -fsS http://localhost:4435/ >/dev/null")
+        machine.succeed("test $(stat -c %U:%G:%a /srv/nogon-data) = nogon:nogon:750")
+        machine.succeed("test $(stat -c %a /run/nogon) = 750")
+        machine.succeed("test -s /run/nogon/tui.yaml")
+        machine.succeed("test -s /srv/nogon-data/db.sqlite3")
+        machine.succeed("test -s /srv/nogon-data/.secret_key")
+        machine.succeed("test -s /srv/nogon-data/rules.json")
+        machine.succeed("test ! -e /var/lib/nogon")
+        machine.succeed(
+            "curl -fsS http://localhost:4435/api/config"
+            + " | jq -e "
+            + "'"
+            + '.baseUrl == "http://127.0.0.1:4435"'
+            + ' and .title == "NixOS Nogon Custom Data"'
+            + ' and .authMode == "none"'
+            + "'"
+        )
+        machine.fail("journalctl -u nogon.service | grep -F 'Failed to create tui.yaml'")
+    '';
+}
