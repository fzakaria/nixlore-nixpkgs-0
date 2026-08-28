From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] nixos/tests/{jitsi-meet,jibri}: permit insecure jitsi-meet
Date: Fri, 28 Aug 2026 21:18:05 +0000
Message-ID: <557515.patch.cfdb39d0a54c@nixpkgs.nixlore.dev>
In-Reply-To: <557515@nixpkgs.nixlore.dev>
References: <557515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557515/commits/cfdb39d0a54cf9f6f8ab03c3bc6a02961d45523a
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/jibri.nix      | 9 +++++++--
 nixos/tests/jitsi-meet.nix | 7 ++++++-
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/jibri.nix b/nixos/tests/jibri.nix
index 9199f347fb2c..a2eda382a739 100644
--- a/nixos/tests/jibri.nix
+++ b/nixos/tests/jibri.nix
@@ -5,11 +5,16 @@
     maintainers = pkgs.lib.teams.jitsi.members;
   };
 
+  node.pkgsReadOnly = false;
+
   nodes.machine =
-    { config, pkgs, ... }:
+    { config, ... }:
     {
       virtualisation.memorySize = 5120;
 
+      # jitsi-meet inherits olm's known vulnerabilities
+      nixpkgs.config.permittedInsecurePackages = [ pkgs.jitsi-meet.name ];
+
       services.jitsi-meet = {
         enable = true;
         hostName = "machine";
@@ -54,7 +59,7 @@
     )
 
     assert '"busyStatus":"IDLE","health":{"healthStatus":"HEALTHY"' in machine.succeed(
-        "curl -X GET http://machine:2222/jibri/api/v1.0/health"
+        "curl -X GET http://localhost:2222/jibri/api/v1.0/health"
     )
     machine.succeed(
         """curl -H "Content-Type: application/json" -X POST http://localhost:2222/jibri/api/v1.0/startService -d '{"sessionId": "RecordTest","callParams":{"callUrlInfo":{"baseUrl": "https://machine","callName": "TestCall"}},"callLoginParams":{"domain": "recorder.machine", "username": "recorder", "password": "'"$(cat /var/lib/jitsi-meet/jibri-recorder-secret)"'" },"sinkType": "file"}'"""
diff --git a/nixos/tests/jitsi-meet.nix b/nixos/tests/jitsi-meet.nix
index 1237f442c24e..34b42a3752ed 100644
--- a/nixos/tests/jitsi-meet.nix
+++ b/nixos/tests/jitsi-meet.nix
@@ -5,14 +5,19 @@
     maintainers = pkgs.lib.teams.jitsi.members;
   };
 
+  node.pkgsReadOnly = false;
+
   nodes = {
     client =
       { nodes, pkgs, ... }:
       {
       };
     server =
-      { config, pkgs, ... }:
+      { config, ... }:
       {
+        # jitsi-meet inherits olm's known vulnerabilities
+        nixpkgs.config.permittedInsecurePackages = [ pkgs.jitsi-meet.name ];
+
         services.jitsi-meet = {
           enable = true;
           hostName = "server";
