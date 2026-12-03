From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: remove hub file for test
Date: Thu, 03 Dec 2026 16:06:52 +0000
Message-ID: <596857.r6173536827@nixpkgs.nixlore.dev>
In-Reply-To: <596857@nixpkgs.nixlore.dev>
References: <596857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596857#pullrequestreview-6173536827
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for this at first, however I could confirm that this change actually breaks the test. Additionally we should not use `builtins.fetchurl` within Nixpkgs, as this runs within eval time, rather than at build-time.

I fixed it by replacing the (imo strange) tmpfiles mechanism with a standard derivation. Here's a diff

```diff
diff --git a/nixos/tests/crowdsec/full.nix b/nixos/tests/crowdsec/full.nix
index 6e9efa117b68..9b29cb0c9469 100644
--- a/nixos/tests/crowdsec/full.nix
+++ b/nixos/tests/crowdsec/full.nix
@@ -1,4 +1,4 @@
-{ lib, ... }:
+{ lib, pkgs, ... }:
 {
   name = "crowdsec-full";
   meta.maintainers = with lib.maintainers; [ tornax ];
@@ -7,7 +7,23 @@
     let
       hub-addr = "127.0.0.1";
       branch = "nixos-test";
-      hub-dir-path = "/tmp/hub";
+      hub-dir = pkgs.stdenv.mkDerivation {
+        pname = "crowdsec-hub-index";
+        version = "0";
+        src = pkgs.fetchurl {
+          # This is a custom fork of the crowdsecurity/hub that has changed URLs for cloudflare, GeoDB and various other URLs
+          # We could migrate to do this replacement ourself in a derivation.
+          url = "https://raw.githubusercontent.com/TornaxO7/hub/d8de539627ce0f9fd318ec3cde645eab2c054d6c/.index.json";
+          hash = "sha256-6dotUcIZRzGcNKo6FWpJ7UOOoQ6y5ZDQ3jgVx03dsjk=";
+        };
+        dontUnpack = true;
+        dontBuild = true;
+
+        installPhase = ''
+          mkdir -p $out
+          cp $src $out/.index.json
+        '';
+      };
     in
     {
       attacker = { ... }: { };
@@ -18,16 +34,6 @@
           # crowdsec needs the files from caddy
           systemd.services.crowdsec.after = [ "caddy.service" ];

-          systemd.tmpfiles.settings = {
-            hub-dir."${hub-dir-path}".d = {
-              mode = "0666";
-            };
-
-            hub-index-file."${hub-dir-path}/.index.json"."L+" = {
-              argument = "${builtins.fetchurl "https://raw.githubusercontent.com/TornaxO7/hub/refs/heads/master/.index.json"}";
-            };
-          };
-
           # to test auto completion for different shells
           programs = {
             fish.enable = true;
@@ -44,7 +50,7 @@
               virtualHosts = {
                 "http://${hub-addr}".extraConfig = ''
                   handle_path /${branch}/* {
-                    root ${hub-dir-path}
+                    root ${hub-dir}
                     file_server
                   }

diff --git a/nixos/tests/crowdsec/simple.nix b/nixos/tests/crowdsec/simple.nix
index 3205bf7bbf5e..ab22752803e6 100644
--- a/nixos/tests/crowdsec/simple.nix
+++ b/nixos/tests/crowdsec/simple.nix
@@ -1,4 +1,4 @@
-{ lib, ... }:
+{ lib, pkgs, ... }:
 {
   name = "crowdsec-simple";
   meta.maintainers = with lib.maintainers; [ tornax ];
@@ -8,23 +8,27 @@
       hub-addr = "127.0.0.1:49200";
       branch = "nixos-test";

-      hub-dir-path = "/tmp/hub";
+      hub-dir = pkgs.stdenv.mkDerivation {
+        pname = "crowdsec-hub-index";
+        version = "0";
+        src = pkgs.fetchurl {
+          # Commit from the `master` branch
+          url = "https://raw.githubusercontent.com/crowdsecurity/hub/8eb7264d4f6cee34c99db40d1632d71d009cf2ad/.index.json";
+          hash = "sha256-Th3xz71EYvmXns4S0Ay4Zp34CG/nNuy8sah1KLoF91A=";
+        };
+        dontUnpack = true;
+        dontBuild = true;
+
+        installPhase = ''
+          mkdir -p $out
+          cp $src $out/.index.json
+        '';
+      };
     in
     {
       crowdsec =
         { ... }:
         {
-
-          systemd.tmpfiles.settings = {
-            hub-dir."${hub-dir-path}".d = {
-              mode = "0666";
-            };
-
-            hub-index-file."${hub-dir-path}/.index.json"."L+" = {
-              argument = "${builtins.fetchurl "https://raw.githubusercontent.com/TornaxO7/hub/refs/heads/master/.index.json"}";
-            };
-          };
-
           services = {
             caddy = {
               enable = true;
@@ -33,7 +37,7 @@
               virtualHosts = {
                 "http://${hub-addr}".extraConfig = ''
                   handle_path /${branch}/* {
-                    root ${hub-dir-path}
+                    root ${hub-dir}
                     file_server
                   }
                 '';
