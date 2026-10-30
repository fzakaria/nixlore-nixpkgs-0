From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] nixos/tests/lidarr: test ping and system status
Date: Fri, 30 Oct 2026 16:12:26 +0000
Message-ID: <581035.patch.2f84a8892ac8@nixpkgs.nixlore.dev>
In-Reply-To: <581035@nixpkgs.nixlore.dev>
References: <581035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581035/commits/2f84a8892ac8b47e7ce7b0406aa59b49dd3614e5
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/lidarr.nix | 40 ++++++++++++++++++++++++++--------------
 1 file changed, 26 insertions(+), 14 deletions(-)

diff --git a/nixos/tests/lidarr.nix b/nixos/tests/lidarr.nix
index 426030d07857..903b85cda1ba 100644
--- a/nixos/tests/lidarr.nix
+++ b/nixos/tests/lidarr.nix
@@ -1,20 +1,32 @@
-{ lib, ... }:
-
-{
+{ lib, ... }: {
   name = "lidarr";
-  meta.maintainers = [ ];
+  meta.maintainers = with lib.maintainers; [ connor-grady ];
 
-  nodes.machine =
-    { pkgs, ... }:
-    {
-      services.lidarr.enable = true;
+  nodes.machine = {
+    services.lidarr = {
+      enable = true;
+      settings.auth.apikey = "0123456789abcdef0123456789abcdef";
     };
+  };
+
+  testScript =
+    { nodes, ... }:
+    let
+      cfg = nodes.machine.services.lidarr;
+    in
+    ''
+      import json
+
+      machine.wait_for_unit("lidarr.service")
+      machine.wait_for_open_port(${toString cfg.settings.server.port})
+      machine.wait_until_succeeds("curl --fail http://localhost:${toString cfg.settings.server.port}/")
 
-  testScript = ''
-    start_all()
+      with subtest("ping reports a healthy database"):
+          ping = json.loads(machine.succeed("curl --fail http://localhost:${toString cfg.settings.server.port}/ping"))
+          assert ping["status"] == "OK", ping
 
-    machine.wait_for_unit("lidarr.service")
-    machine.wait_for_open_port(8686)
-    machine.succeed("curl --fail http://localhost:8686/")
-  '';
+      with subtest("system status reports the packaged version"):
+          status = json.loads(machine.succeed("curl --fail --header 'X-Api-Key: ${cfg.settings.auth.apikey}' http://localhost:${toString cfg.settings.server.port}/api/v1/system/status"))
+          assert status["version"] == "${cfg.package.versionForDotnet}", status
+    '';
 }
