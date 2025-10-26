From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/snapserver: migrate options per snapcast 0.33 changes
Date: Sun, 26 Oct 2025 21:16:22 +0000
Message-ID: <456004.patch.84881aecea36@nixpkgs.nixlore.dev>
In-Reply-To: <456004@nixpkgs.nixlore.dev>
References: <456004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456004/commits/84881aecea36bd65f3340a07fbda400eac743a86
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/snapserver.nix | 59 ++++++++++++---------
 nixos/tests/snapcast.nix                    | 11 ++--
 2 files changed, 41 insertions(+), 29 deletions(-)

diff --git a/nixos/modules/services/audio/snapserver.nix b/nixos/modules/services/audio/snapserver.nix
index 84904d920870..5f66948174ed 100644
--- a/nixos/modules/services/audio/snapserver.nix
+++ b/nixos/modules/services/audio/snapserver.nix
@@ -29,51 +29,50 @@ let
 in
 {
   imports = [
-    (mkRenamedOptionModule
-      [ "services" "snapserver" "controlPort" ]
-      [ "services" "snapserver" "tcp" "port" ]
-    )
-
     (mkRenamedOptionModule
       [ "services" "snapserver" "listenAddress" ]
-      [ "services" "snapserver" "settings" "stream" "bind_to_address" ]
+      [ "services" "snapserver" "settings" "tcp-streaming" "bind_to_address" ]
     )
     (mkRenamedOptionModule
       [ "services" "snapserver" "port" ]
-      [ "services" "snapserver" "settings" "stream" "port" ]
+      [ "services" "snapserver" "settings" "tcp-streaming" "port" ]
     )
     (mkRenamedOptionModule
       [ "services" "snapserver" "sampleFormat" ]
-      [ "services" "snapserver" "settings" "stream" "sampleformat" ]
+      [ "services" "snapserver" "settings" "tcp-streaming" "sampleformat" ]
     )
     (mkRenamedOptionModule
       [ "services" "snapserver" "codec" ]
-      [ "services" "snapserver" "settings" "stream" "codec" ]
+      [ "services" "snapserver" "settings" "tcp-streaming" "codec" ]
     )
     (mkRenamedOptionModule
       [ "services" "snapserver" "streamBuffer" ]
-      [ "services" "snapserver" "settings" "stream" "chunk_ms" ]
+      [ "services" "snapserver" "settings" "tcp-streaming" "chunk_ms" ]
     )
     (mkRenamedOptionModule
       [ "services" "snapserver" "buffer" ]
-      [ "services" "snapserver" "settings" "stream" "buffer" ]
+      [ "services" "snapserver" "settings" "tcp-streaming" "buffer" ]
     )
     (mkRenamedOptionModule
       [ "services" "snapserver" "send" ]
-      [ "services" "snapserver" "settings" "stream" "chunk_ms" ]
+      [ "services" "snapserver" "settings" "tcp-streaming" "chunk_ms" ]
     )
 
+    (mkRenamedOptionModule
+      [ "services" "snapserver" "controlPort" ]
+      [ "services" "snapserver" "settings" "tcp-control" "port" ]
+    )
     (mkRenamedOptionModule
       [ "services" "snapserver" "tcp" "enable" ]
-      [ "services" "snapserver" "settings" "tcp" "enabled" ]
+      [ "services" "snapserver" "settings" "tcp-control" "enabled" ]
     )
     (mkRenamedOptionModule
       [ "services" "snapserver" "tcp" "listenAddress" ]
-      [ "services" "snapserver" "settings" "tcp" "bind_to_address" ]
+      [ "services" "snapserver" "settings" "tcp-control" "bind_to_address" ]
     )
     (mkRenamedOptionModule
       [ "services" "snapserver" "tcp" "port" ]
-      [ "services" "snapserver" "settings" "tcp" "port" ]
+      [ "services" "snapserver" "settings" "tcp-control" "port" ]
     )
 
     (mkRenamedOptionModule
@@ -121,6 +120,20 @@ in
           freeformType = format.type;
           options = {
             stream = {
+              source = mkOption {
+                type = with types; either str (listOf str);
+                example = "pipe:///tmp/snapfifo?name=default";
+                description = ''
+                  One or multiple URIs to PCM input streams.
+                '';
+              };
+            };
+
+            tcp-streaming = {
+              enabled = mkEnableOption "streaming via TCP" // {
+                default = true;
+              };
+
               bind_to_address = mkOption {
                 default = "::";
                 description = ''
@@ -135,17 +148,9 @@ in
                   Port to listen on for snapclient connections.
                 '';
               };
-
-              source = mkOption {
-                type = with types; either str (listOf str);
-                example = "pipe:///tmp/snapfifo?name=default";
-                description = ''
-                  One or multiple URIs to PCM inpuit streams.
-                '';
-              };
             };
 
-            tcp = {
+            tcp-control = {
               enabled = mkEnableOption "the TCP JSON-RPC";
 
               bind_to_address = mkOption {
@@ -245,8 +250,10 @@ in
     };
 
     networking.firewall.allowedTCPPorts =
-      lib.optionals cfg.openFirewall [ cfg.settings.stream.port ]
-      ++ lib.optional (cfg.openFirewall && cfg.settings.tcp.enabled) cfg.settings.tcp.port
+      lib.optionals (cfg.openFirewall && cfg.settings.tcp-streaming.enabled) [
+        cfg.settings.tcp-streaming.port
+      ]
+      ++ lib.optional (cfg.openFirewall && cfg.settings.tcp-control.enabled) cfg.settings.tcp-control.port
       ++ lib.optional (cfg.openFirewall && cfg.settings.http.enabled) cfg.settings.http.port;
   };
 
diff --git a/nixos/tests/snapcast.nix b/nixos/tests/snapcast.nix
index 2856fc5515e5..b7b3ded22394 100644
--- a/nixos/tests/snapcast.nix
+++ b/nixos/tests/snapcast.nix
@@ -23,7 +23,6 @@ in
         enable = true;
         settings = {
           stream = {
-            port = port;
             source = [
               "pipe:///run/snapserver/mpd?name=mpd&mode=create"
               "pipe:///run/snapserver/bluetooth?name=bluetooth"
@@ -32,7 +31,11 @@ in
             ];
             buffer = bufferSize;
           };
-          tcp = {
+          tcp-streaming = {
+            enabled = true;
+            port = port;
+          };
+          tcp-control = {
             enabled = true;
             port = tcpPort;
           };
@@ -76,6 +79,8 @@ in
         )
 
     with subtest("test a ipv6 connection"):
+        # URI scheme does not support IPv6 literals
+        # https://github.com/snapcast/snapcast/issues/1472
         server.execute("systemd-run --unit=snapcast-local-client snapclient -h ::1 -p ${toString port}")
         server.wait_until_succeeds(
             "journalctl -o cat -u snapserver.service | grep -q 'Hello from'"
@@ -83,7 +88,7 @@ in
         server.wait_until_succeeds("journalctl -o cat -u snapcast-local-client | grep -q 'buffer: ${toString bufferSize}'")
 
     with subtest("test a connection"):
-        client.execute("systemd-run --unit=snapcast-client snapclient -h server -p ${toString port}")
+        client.execute("systemd-run --unit=snapcast-client snapclient 'tcp://server:${toString port}'")
         server.wait_until_succeeds(
             "journalctl -o cat -u snapserver.service | grep -q 'Hello from'"
         )
