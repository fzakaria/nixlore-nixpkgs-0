From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/openbao: test Unix Socket listener customization
Date: Thu, 05 Mar 2026 08:38:27 +0000
Message-ID: <496820.patch.6746f1a41f3e@nixpkgs.nixlore.dev>
In-Reply-To: <496820@nixpkgs.nixlore.dev>
References: <496820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496820/commits/6746f1a41f3e8e5257e9cc8453b75726bb8b46c8
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://openbao.org/docs/configuration/listener/unix/
---
 nixos/tests/openbao.nix | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/openbao.nix b/nixos/tests/openbao.nix
index 94e1f0af7ec4..e5510f5bf2c1 100644
--- a/nixos/tests/openbao.nix
+++ b/nixos/tests/openbao.nix
@@ -33,6 +33,14 @@ in
             unix = {
               type = "unix";
             };
+
+            unix-custom = {
+              type = "unix";
+              address = "/run/openbao/world-accessible.sock";
+              socket_mode = "0222";
+              socket_user = "openbao";
+              socket_group = "openbao";
+            };
           };
 
           cluster_addr = "https://127.0.0.1:8201";
@@ -50,6 +58,9 @@ in
 
   testScript =
     { nodes, ... }:
+    let
+      inherit (nodes.machine.services.openbao.settings) listener;
+    in
     ''
       import json
 
@@ -58,7 +69,15 @@ in
       with subtest("Wait for OpenBao to start up"):
         machine.wait_for_unit("openbao.service")
         machine.wait_for_open_port(8200)
-        machine.wait_for_open_unix_socket("${nodes.machine.services.openbao.settings.listener.unix.address}")
+        machine.wait_for_open_unix_socket("${listener.unix.address}")
+        machine.wait_for_open_unix_socket("${listener.unix-custom.address}")
+
+      with subtest("Check Unix Socket listeners"):
+        t.assertEqual("srwx------ openbao:openbao", machine.succeed("stat --printf '%A %U:%G' ${listener.unix.address}"))
+        machine.fail("su -l nobody -s /bin/sh -c 'curl --fail --silent --unix-socket ${listener.unix.address} localhost'")
+
+        t.assertEqual("s-w--w--w- openbao:openbao", machine.succeed("stat --printf '%A %U:%G' ${listener.unix-custom.address}"))
+        machine.succeed("su -l nobody -s /bin/sh -c 'curl --fail --silent --unix-socket ${listener.unix-custom.address} localhost'")
 
       with subtest("Check that the web UI is being served"):
         machine.succeed("curl -L --fail --show-error --silent $BAO_ADDR | grep '<title>OpenBao</title>'")
