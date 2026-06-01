From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cgit: serve assets below `...nginx.location`
Date: Mon, 01 Jun 2026 21:19:39 +0000
Message-ID: <526873.patch.ba893d1e4381@nixpkgs.nixlore.dev>
In-Reply-To: <526873@nixpkgs.nixlore.dev>
References: <526873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526873/commits/ba893d1e4381ae28cb8fab82b372c12c13d5f3f6
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/cgit.nix | 39 ++++++++++---
 nixos/tests/cgit.nix                       | 65 +++++++++++++++++-----
 2 files changed, 83 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/services/networking/cgit.nix b/nixos/modules/services/networking/cgit.nix
index 47ddbc2f9772..4e3b9daa37ab 100644
--- a/nixos/modules/services/networking/cgit.nix
+++ b/nixos/modules/services/networking/cgit.nix
@@ -94,7 +94,16 @@ let
       # global settings
       ${lib.concatStringsSep "\n" (
         lib.flatten (
-          lib.mapAttrsToList cgitrcEntry ({ virtual-root = cfg.nginx.location; } // cfg.settings)
+          lib.mapAttrsToList cgitrcEntry (
+            {
+              virtual-root = cfg.nginx.location;
+              css = "${stripLocation cfg}/cgit.css";
+              favicon = "${stripLocation cfg}/favicon.ico";
+              js = "${stripLocation cfg}/cgit.js";
+              logo = "${stripLocation cfg}/cgit.png";
+            }
+            // cfg.settings
+          )
         )
       )}
       ${lib.optionalString (cfg.scanPath != null) (cgitrcLine "scan-path" cfg.scanPath)}
@@ -300,12 +309,27 @@ in
       lib.mapAttrsToList (name: cfg: {
         ${cfg.nginx.virtualHost} = {
           locations =
-            (genAttrs' [ "cgit.css" "cgit.js" "cgit.png" "favicon.ico" "robots.txt" ] (
-              fileName:
-              lib.nameValuePair "= ${stripLocation cfg}/${fileName}" {
-                alias = lib.mkDefault "${cfg.package}/cgit/${fileName}";
-              }
-            ))
+            # alias cgit's default assets
+            lib.mapAttrs'
+              (
+                option: fileName:
+                lib.nameValuePair "= ${stripLocation cfg}/${fileName}" {
+                  alias = lib.mkDefault "${cfg.package}/cgit/${fileName}";
+                }
+              )
+              (
+                lib.filterAttrs (option: fileName: !cfg.settings ? ${option}) {
+                  css = "cgit.css";
+                  favicon = "favicon.ico";
+                  js = "cgit.js";
+                  logo = "cgit.png";
+                }
+              )
+            # robots.txt
+            // lib.optionalAttrs (cfg.nginx.location == "/") {
+              "= /robots.txt".alias = lib.mkDefault "${cfg.package}/cgit/robots.txt";
+            }
+            # Git HTTP backend
             // lib.optionalAttrs cfg.gitHttpBackend.enable {
               "~ ${regexLocation cfg}/.+/(info/refs|git-upload-pack)" = {
                 fastcgiParams = rec {
@@ -319,6 +343,7 @@ in
                 extraConfig = mkFastcgiPass name cfg;
               };
             }
+            # cgit
             // {
               "${stripLocation cfg}/" = {
                 fastcgiParams = {
diff --git a/nixos/tests/cgit.nix b/nixos/tests/cgit.nix
index a7839e24c4a4..179f0cf8f6dd 100644
--- a/nixos/tests/cgit.nix
+++ b/nixos/tests/cgit.nix
@@ -4,6 +4,20 @@ let
     User-agent: *
     Disallow: /
   '';
+
+  cgitJS = pkgs.writeText "cgit.js" ''
+    /* overridden cgit javascript */
+  '';
+
+  cgitRobots = pkgs.cgit.overrideAttrs (
+    { postInstall, ... }:
+    {
+      postInstall = ''
+        ${postInstall}
+        cp ${robotsTxt} "$out/cgit/robots.txt"
+      '';
+    }
+  );
 in
 {
   name = "cgit";
@@ -13,19 +27,11 @@ in
 
   nodes = {
     server =
-      { ... }:
+      { config, ... }:
       {
         services.cgit."localhost" = {
           enable = true;
-          package = pkgs.cgit.overrideAttrs (
-            { postInstall, ... }:
-            {
-              postInstall = ''
-                ${postInstall}
-                cp ${robotsTxt} "$out/cgit/robots.txt"
-              '';
-            }
-          );
+          package = cgitRobots;
           nginx.location = "/(c)git/";
           repos = {
             some-repo = {
@@ -41,8 +47,26 @@ in
           };
           gitHttpBackend.checkExportOkFiles = false;
         };
+        services.cgit."localhost2" = {
+          enable = true;
+          package = pkgs.cgit.overrideAttrs (
+            { postInstall, ... }:
+            {
+              postInstall = ''
+                ${postInstall}
+                cp ${cgitJS} "$out/cgit/cgit.js"
+                truncate -s 0  "$out/cgit/robots.txt"
+              '';
+            }
+          );
+          nginx.virtualHost = "localhost";
+          nginx.location = "/2/";
+          scanPath = pkgs.emptyDirectory;
+          gitHttpBackend.checkExportOkFiles = false;
+        };
         services.cgit."check.localhost" = {
           enable = true;
+          package = cgitRobots;
           scanPath = "/tmp/git";
           settings = {
             strict-export = "git-daemon-export-ok";
@@ -54,10 +78,18 @@ in
           scanPath = "/tmp/git";
           settings = {
             strict-export = "git-daemon-export-ok";
+            logo = "nix-snowflake.png";
           };
           gitHttpBackend.enable = false;
         };
 
+        assertions = [
+          {
+            assertion = !config.services.nginx.virtualHosts."localhost".locations ? "= /cgit.png";
+            message = "The cgit logo at localhost was not overridden properly.";
+          }
+        ];
+
         environment.systemPackages = [ pkgs.git ];
       };
   };
@@ -71,16 +103,21 @@ in
       server.wait_for_unit("network.target")
       server.wait_for_open_port(80)
 
+      # test assets
+      server.succeed("curl -fsS http://localhost/%28c%29git/ | grep -F '/(c)git/cgit.css'")
       server.succeed("curl -fsS http://localhost/%28c%29git/cgit.css")
-
-      server.succeed("curl -fsS http://localhost/%28c%29git/robots.txt | diff -u - ${robotsTxt}")
+      server.fail("curl -fsS http://localhost/cgit.css")
+      server.fail("curl -fsS http://localhost/cgit.js | diff -u - ${cgitJS}")
+      server.fail("curl -fsS http://localhost/%28c%29git/robots.txt")
+      server.fail("curl -fsS http://localhost/2/robots.txt")
+      server.succeed("curl -fsS http://localhost/2/cgit.js | diff -u - ${cgitJS}")
+      server.succeed("curl -fsS http://check.localhost/robots.txt | diff -u - ${robotsTxt}")
+      server.succeed("curl -sS http://no-git-http-backend.localhost/ | grep -F nix-snowflake.png")
 
       server.succeed(
           "curl -fsS http://localhost/%28c%29git/ | grep -F 'some-repo description'"
       )
 
-      server.fail("curl -fsS http://localhost/robots.txt")
-
       server.succeed("sudo -u cgit ${pkgs.writeShellScript "setup-cgit-test-repo" ''
         set -e
         git init --bare -b master /tmp/git/some-repo
