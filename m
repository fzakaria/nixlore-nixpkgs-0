From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests: add test for navidrome without any plugins
Date: Sat, 24 Oct 2026 02:14:26 +0000
Message-ID: <578132.patch.9e15e027900e@nixpkgs.nixlore.dev>
In-Reply-To: <578132@nixpkgs.nixlore.dev>
References: <578132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578132/commits/9e15e027900e9cb18f99d90d74e41f6f39bafb12
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/navidrome.nix | 46 ++++++++++++++++++++++++---------------
 1 file changed, 29 insertions(+), 17 deletions(-)

diff --git a/nixos/tests/navidrome.nix b/nixos/tests/navidrome.nix
index d5d8b0892c08..86e5654e8d73 100644
--- a/nixos/tests/navidrome.nix
+++ b/nixos/tests/navidrome.nix
@@ -1,27 +1,34 @@
 {
   name = "navidrome";
 
-  nodes.machine = { pkgs, ... }: {
-    services.navidrome = {
-      enable = true;
-      withPlugins = p: [
-        # uses bundleName instead of pname
-        p.apple-music
-        # rust plugin
-        p.lyrics-plugin
-      ];
+  nodes = {
+    machine = { pkgs, ... }: {
+      services.navidrome = {
+        enable = true;
+        withPlugins = p: [
+          # uses bundleName instead of pname
+          p.apple-music
+          # rust plugin
+          p.lyrics-plugin
+        ];
 
-      # Also makes sure that the migration works.
-      plugins = [
-        # basic go plugin
-        pkgs.pkgsCross.wasi32.navidromePlugins.listenbrainz-daily-playlist
-      ];
+        # Also makes sure that the migration works.
+        plugins = [
+          # basic go plugin
+          pkgs.pkgsCross.wasi32.navidromePlugins.listenbrainz-daily-playlist
+        ];
 
-      settings = {
-        # Disables all external network connections
-        EnableExternalServices = "false";
+        settings = {
+          # Disables all external network connections
+          EnableExternalServices = "false";
+        };
       };
     };
+
+    no_plugins.services.navidrome = {
+      enable = true;
+      settings.EnableExternalServices = "false";
+    };
   };
 
   testScript = ''
@@ -36,5 +43,10 @@
 
     # Make sure that the rust plugin loads
     assert "nd-lyrics" in machine.succeed("navidrome-cli plugin list")
+
+    # Make sure it works without any plugins
+    no_plugins.wait_for_unit("navidrome")
+    no_plugins.wait_for_open_port(4533)
+    no_plugins.wait_for_console_text("Navidrome server is ready!")
   '';
 }
