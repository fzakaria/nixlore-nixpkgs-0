From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/tests/navidrome: fix plugins warning
Date: Mon, 05 Oct 2026 23:21:29 +0000
Message-ID: <570661.patch.6085ae918de1@nixpkgs.nixlore.dev>
In-Reply-To: <570661@nixpkgs.nixlore.dev>
References: <570661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570661/commits/6085ae918de104dcc897f3869eae30a41c39470c
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/navidrome.nix | 41 ++++++++++++++++++++++-----------------
 1 file changed, 23 insertions(+), 18 deletions(-)

diff --git a/nixos/tests/navidrome.nix b/nixos/tests/navidrome.nix
index 999a4c270587..d5d8b0892c08 100644
--- a/nixos/tests/navidrome.nix
+++ b/nixos/tests/navidrome.nix
@@ -1,26 +1,28 @@
-{ ... }:
 {
   name = "navidrome";
 
-  nodes.machine =
-    { pkgs, ... }:
-    {
-      services.navidrome = {
-        enable = true;
-        plugins = with pkgs.pkgsCross.wasi32.navidromePlugins; [
-          # basic go plugin
-          listenbrainz-daily-playlist
-          # uses bundleName instead of pname
-          apple-music
-          # rust plugin
-          lyrics-plugin
-        ];
-        settings = {
-          # Disables all external network connections
-          EnableExternalServices = "false";
-        };
+  nodes.machine = { pkgs, ... }: {
+    services.navidrome = {
+      enable = true;
+      withPlugins = p: [
+        # uses bundleName instead of pname
+        p.apple-music
+        # rust plugin
+        p.lyrics-plugin
+      ];
+
+      # Also makes sure that the migration works.
+      plugins = [
+        # basic go plugin
+        pkgs.pkgsCross.wasi32.navidromePlugins.listenbrainz-daily-playlist
+      ];
+
+      settings = {
+        # Disables all external network connections
+        EnableExternalServices = "false";
       };
     };
+  };
 
   testScript = ''
     machine.wait_for_unit("navidrome")
@@ -31,5 +33,8 @@
     # Make sure the admin wrapper is working
     machine.succeed("cd ~")
     assert "--version" in machine.succeed("navidrome-cli --help")
+
+    # Make sure that the rust plugin loads
+    assert "nd-lyrics" in machine.succeed("navidrome-cli plugin list")
   '';
 }
