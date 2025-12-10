From: "James Hollowell" <jamesthollowell@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] nixos/ersatztv: fix mismatch between environment type firewall port
Date: Wed, 10 Dec 2025 00:54:52 +0000
Message-ID: <469452.patch.9dcc54012380@nixpkgs.nixlore.dev>
In-Reply-To: <469452@nixpkgs.nixlore.dev>
References: <469452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469452/commits/9dcc5401238091d59a99ca2007b68f3ca630f92d
X-GitHub-Login: lafoush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

services.ersatztv.environment must not have number types, but networking.firewall.allowedTCPPorts must be an integer
Updates nixosTests.ersatztv to test setting new UI port

(cherry picked from commit 8a26a5c546a2172afef6888b03e2637f880e756c)
---
 nixos/modules/services/misc/ersatztv.nix |  6 ++++-
 nixos/tests/ersatztv.nix                 | 34 +++++++++++++++++++-----
 2 files changed, 33 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/misc/ersatztv.nix b/nixos/modules/services/misc/ersatztv.nix
index e32a224241f0..faba7cc1d8e6 100644
--- a/nixos/modules/services/misc/ersatztv.nix
+++ b/nixos/modules/services/misc/ersatztv.nix
@@ -20,12 +20,14 @@ let
     bool
     float
     int
+    package
     ;
   cfg = config.services.ersatztv;
   defaultEnv = {
     ETV_UI_PORT = 8409;
     ETV_BASE_URL = "/";
   };
+
 in
 {
   options = {
@@ -54,6 +56,8 @@ in
             int
             float
             bool
+            path
+            package
           ]);
         default = defaultEnv;
         example = {
@@ -108,7 +112,7 @@ in
           ETV_CONFIG_FOLDER = "/var/lib/ersatztv/config";
           ETV_TRANSCODE_FOLDER = "/var/lib/ersatztv/transcode";
         }
-        // cfg.environment;
+        // (lib.mapAttrs (_: s: if lib.isBool s then lib.boolToString s else toString s) cfg.environment);
       };
     };
 
diff --git a/nixos/tests/ersatztv.nix b/nixos/tests/ersatztv.nix
index 9bc179dfc697..12a41e19c9aa 100644
--- a/nixos/tests/ersatztv.nix
+++ b/nixos/tests/ersatztv.nix
@@ -4,16 +4,38 @@
   name = "ersatztv";
   meta.maintainers = with lib.maintainers; [ allout58 ];
 
-  nodes.machine =
+  nodes.basic =
     { ... }:
     {
       services.ersatztv.enable = true;
     };
+  nodes.reconfigured =
+    { ... }:
+    {
+      services.ersatztv.enable = true;
+      services.ersatztv.environment.ETV_UI_PORT = 8123;
+      services.ersatztv.openFirewall = true;
+    };
 
   # ErsatzTV doesn't really have an API to speak of currently, so just check if it responds at all
-  testScript = ''
-    machine.wait_for_unit("ersatztv.service")
-    machine.wait_for_open_port(8409)
-    machine.succeed("curl --fail http://localhost:8409/")
-  '';
+  testScript =
+    { nodes, ... }:
+    let
+      basicIp = (lib.head nodes.basic.networking.interfaces.eth1.ipv4.addresses).address;
+      reconfiguredIp = (lib.head nodes.reconfigured.networking.interfaces.eth1.ipv4.addresses).address;
+    in
+    ''
+      start_all()
+      basic.wait_for_unit("ersatztv.service")
+      basic.wait_for_open_port(8409)
+      basic.succeed("curl --fail http://localhost:8409/api/sessions")
+
+      reconfigured.wait_for_unit("ersatztv.service")
+      reconfigured.wait_for_open_port(8123)
+      reconfigured.succeed("curl --fail http://localhost:8123/api/sessions")
+
+      # Test that the firewall is open
+      reconfigured.fail("curl --fail --connect-timeout 5 http://${basicIp}:8409/api/sessions")
+      basic.succeed("curl --fail http://${reconfiguredIp}:8123/api/sessions")
+    '';
 }
