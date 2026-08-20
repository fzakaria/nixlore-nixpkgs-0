From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/deluge: add option to add custom plugins
Date: Thu, 20 Aug 2026 10:29:16 +0000
Message-ID: <554654.patch.35dcbcd87153@nixpkgs.nixlore.dev>
In-Reply-To: <554654@nixpkgs.nixlore.dev>
References: <554654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554654/commits/35dcbcd871533714a5f839cce8ef92eb4603a3ee
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/torrent/deluge.nix | 30 +++++++++---
 nixos/tests/deluge.nix                    | 56 +++++++++++++++++++++--
 2 files changed, 76 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
index de35f4919503..7f0d2311f365 100644
--- a/nixos/modules/services/torrent/deluge.nix
+++ b/nixos/modules/services/torrent/deluge.nix
@@ -7,7 +7,7 @@
 let
   cfg = config.services.deluge;
   cfg_web = config.services.deluge.web;
-  isDeluge1 = lib.versionOlder cfg.package.version "2.0.0";
+  isDeluge1 = lib.versionOlder package.version "2.0.0";
 
   openFilesLimit = 4096;
   listenPortsDefault = [
@@ -45,6 +45,10 @@ let
           rm ${declarativeLockFile}
         fi
       '';
+
+  package = cfg.package.override {
+    additionalPlugins = cfg.additionalPlugins;
+  };
 in
 {
   options = {
@@ -71,6 +75,7 @@ in
               allow_remote = true;
               daemon_port = 58846;
               listen_ports = [ ${toString listenPortsDefault} ];
+              enabled_plugins = [ "Label" "my_custom_plugin" ];
             }
           '';
           description = ''
@@ -80,6 +85,9 @@ in
             boolean values must not. See
             <https://git.deluge-torrent.org/deluge/tree/deluge/core/preferencesmanager.py#n41>
             for the available options.
+
+            To enable a built-in plugin, just give its name. To enable a custom plugin,
+            you also need to add it to (option)`services.deluge.additionalPlugins`.
           '';
         };
 
@@ -160,6 +168,16 @@ in
           '';
         };
 
+        additionalPlugins = lib.mkOption {
+          type = lib.types.listOf lib.types.package;
+          default = [ ];
+          description = ''
+            Additional plugins to be made available to Deluge. Each plugin can contain
+            one or multiple .egg files which will all be symlinked to into Deluge's
+            plugin folder.
+          '';
+        };
+
         package = lib.mkPackageOption pkgs "deluge-2_x" { };
       };
 
@@ -235,10 +253,10 @@ in
       after = [ "network.target" ];
       description = "Deluge BitTorrent Daemon";
       wantedBy = [ "multi-user.target" ];
-      path = [ cfg.package ] ++ cfg.extraPackages;
+      path = [ package ] ++ cfg.extraPackages;
       serviceConfig = {
         ExecStart = ''
-          ${cfg.package}/bin/deluged \
+          ${package}/bin/deluged \
             --do-not-daemonize \
             --config ${configDir}
         '';
@@ -261,10 +279,10 @@ in
       requires = [ "deluged.service" ];
       description = "Deluge BitTorrent WebUI";
       wantedBy = [ "multi-user.target" ];
-      path = [ cfg.package ];
+      path = [ package ];
       serviceConfig = {
         ExecStart = ''
-          ${cfg.package}/bin/deluge-web \
+          ${package}/bin/deluge-web \
             ${lib.optionalString (!isDeluge1) "--do-not-daemonize"} \
             --config ${configDir} \
             --port ${toString cfg.web.port}
@@ -284,7 +302,7 @@ in
       })
     ];
 
-    environment.systemPackages = [ cfg.package ];
+    environment.systemPackages = [ package ];
 
     users.users = lib.mkIf (cfg.user == "deluge") {
       deluge = {
diff --git a/nixos/tests/deluge.nix b/nixos/tests/deluge.nix
index b7385608a86c..db1b2f0b3549 100644
--- a/nixos/tests/deluge.nix
+++ b/nixos/tests/deluge.nix
@@ -1,4 +1,31 @@
 { pkgs, ... }:
+let
+  pluginName = "DefaultTrackers";
+  plugin = (
+    pkgs.callPackage (
+      { python3, fetchFromGitHub }:
+      python3.pkgs.buildPythonPackage {
+        name = "deluge-default-trackers";
+        version = "v0.6";
+        src = fetchFromGitHub {
+          owner = "stefantalpalaru/";
+          repo = "deluge-default-trackers";
+          rev = "v0.6";
+          sha256 = "sha256-4dii8OLobczEDXhD+TFUD2yCXHf1B4Ns51cRQJsGIvI=";
+        };
+        doCheck = false;
+        format = "other";
+        nativeBuildInputs = [ python3.pkgs.setuptools ];
+        buildPhase = ''
+          mkdir "$out"
+          python3 setup.py bdist_egg
+          cp dist/* "$out"
+        '';
+        doInstallPhase = false;
+      }
+    ) { }
+  );
+in
 {
   name = "deluge";
   meta = with pkgs.lib.maintainers; {
@@ -31,6 +58,7 @@
             6881
             6889
           ];
+          enabled_plugins = [ pluginName ];
         };
         web = {
           enable = true;
@@ -41,12 +69,25 @@
           andrew:password:10
           user3:anotherpass:5
         '';
+        additionalPlugins = [
+          plugin
+        ];
       };
     };
 
   };
 
   testScript = ''
+    def deluge_console(node, cmd):
+        out = node.succeed(f"deluge-console 'connect 127.0.0.1:58846 andrew password; {cmd}'")
+        print(f"{cmd}:\n{out}")
+        return out
+
+    def parse_plugin(out):
+        return [p.strip() for p in out.splitlines()[1:]]
+
+    pluginName = "${pluginName}"
+
     start_all()
 
     simple.wait_for_unit("deluged")
@@ -59,9 +100,16 @@
     declarative.wait_for_unit("delugeweb")
     declarative.wait_until_succeeds("curl --fail http://declarative:3142")
 
-    # deluge-console always exits with 1. https://dev.deluge-torrent.org/ticket/3291
-    declarative.succeed(
-        "(deluge-console 'connect 127.0.0.1:58846 andrew password; help' || true) | grep -q 'rm.*Remove a torrent'"
-    )
+    deluge_console(declarative, "help")
+
+    with subtest("Additional plugin found in available plugins list"):
+        available_plugins = parse_plugin(deluge_console(declarative, "plugin --list"))
+        if pluginName not in available_plugins:
+           raise Exception(f"Expected {pluginName} to be in available plugins list: {", ".join(available_plugins)}")
+
+    with subtest("Additional plugin found in enabled plugins list"):
+        enabled_plugins = parse_plugin(deluge_console(declarative, "plugin --show"))
+        if pluginName not in enabled_plugins:
+           raise Exception(f"Expected {pluginName} to be in enabled plugins list: {", ".join(enabled_plugins)}")
   '';
 }
