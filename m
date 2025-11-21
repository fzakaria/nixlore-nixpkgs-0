From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/gonic: ensure paths from config are writable
Date: Fri, 21 Nov 2025 20:03:55 +0000
Message-ID: <463848.patch.195c98390523@nixpkgs.nixlore.dev>
In-Reply-To: <463848@nixpkgs.nixlore.dev>
References: <463848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463848/commits/195c9839052350af6fe69196e1688c073d278192
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 nixos/tests/gonic.nix | 47 +++++++++++++++++++++++++++++++++++++++----
 1 file changed, 43 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/gonic.nix b/nixos/tests/gonic.nix
index 836e7167035f..93b7c6df5346 100644
--- a/nixos/tests/gonic.nix
+++ b/nixos/tests/gonic.nix
@@ -1,8 +1,42 @@
-{ pkgs, ... }:
+{ lib, pkgs, ... }:
 {
   name = "gonic";
 
-  nodes.machine =
+  nodes.default_cache_dir =
+    { config, ... }:
+    {
+      systemd.tmpfiles.settings = {
+        "10-gonic" = {
+          "/tmp/music"."d" = { };
+          "/tmp/podcast"."d" = { };
+          "/tmp/playlists"."d" = { };
+          "/tmp/secrets"."d" = { };
+        };
+      };
+      services.gonic = {
+        enable = true;
+        # Wrap gonic to check that the required paths are writable.
+        # This isn't necessarily checked by successful service startup.
+        package = pkgs.writeShellApplication {
+          name = "gonic-test-wrapper";
+          runtimeInputs = [ pkgs.gonic ];
+          text = ''
+            touch ${config.services.gonic.settings.cache-path}/foo && echo "cache dir writeable" >&2
+            touch /tmp/podcast/foo && echo "podcast dir writeable" >&2
+            touch /tmp/playlists/foo && echo "playlists dir writeable" >&2
+            touch /tmp/secrets/foo && echo "shouldn't be able to write /tmp/secrets" >&2 && exit 1
+            exec ${lib.getExe pkgs.gonic} "$@"
+          '';
+        };
+        settings = {
+          music-path = [ "/tmp/music" ];
+          podcast-path = "/tmp/podcast";
+          playlists-path = "/tmp/playlists";
+        };
+      };
+    };
+
+  nodes.custom_cache_dir =
     { ... }:
     {
       systemd.tmpfiles.settings = {
@@ -10,6 +44,7 @@
           "/tmp/music"."d" = { };
           "/tmp/podcast"."d" = { };
           "/tmp/playlists"."d" = { };
+          "/tmp/cache"."d" = { };
         };
       };
       services.gonic = {
@@ -18,12 +53,16 @@
           music-path = [ "/tmp/music" ];
           podcast-path = "/tmp/podcast";
           playlists-path = "/tmp/playlists";
+          cache-path = "/tmp/cache";
         };
       };
     };
 
   testScript = ''
-    machine.wait_for_unit("gonic")
-    machine.wait_for_open_port(4747)
+    default_cache_dir.wait_for_unit("gonic")
+    default_cache_dir.wait_for_open_port(4747)
+
+    custom_cache_dir.wait_for_unit("gonic")
+    custom_cache_dir.wait_for_open_port(4747)
   '';
 }
