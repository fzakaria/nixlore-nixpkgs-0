From: "Timo Schwarzer" <timo@schwarzer.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moodle: fix module and package for Moodle 5.1+
Date: Wed, 03 Jun 2026 09:42:53 +0000
Message-ID: <527493.patch.03538357108e@nixpkgs.nixlore.dev>
In-Reply-To: <527493@nixpkgs.nixlore.dev>
References: <527493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527493/commits/03538357108e9fd0ca00c27f1296453947ffc769
X-GitHub-Login: timoschwarzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/moodle.nix | 33 +++++++++++++---------
 nixos/tests/moodle.nix                     |  2 +-
 pkgs/by-name/mo/moodle/package.nix         |  4 +--
 3 files changed, 22 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/services/web-apps/moodle.nix b/nixos/modules/services/web-apps/moodle.nix
index 9eaffe3ef9b5..ea3e1fe753f1 100644
--- a/nixos/modules/services/web-apps/moodle.nix
+++ b/nixos/modules/services/web-apps/moodle.nix
@@ -325,20 +325,25 @@ in
       extraModules = [ "proxy_fcgi" ];
       virtualHosts.${cfg.virtualHost.hostName} = mkMerge [
         cfg.virtualHost
-        {
-          documentRoot = mkForce "${cfg.package}/share/moodle";
-          extraConfig = ''
-            <Directory "${cfg.package}/share/moodle">
-              <FilesMatch "\.php$">
-                <If "-f %{REQUEST_FILENAME}">
-                  SetHandler "proxy:unix:${fpm.socket}|fcgi://localhost/"
-                </If>
-              </FilesMatch>
-              Options -Indexes
-              DirectoryIndex index.php
-            </Directory>
-          '';
-        }
+        (
+          let
+            documentRoot = "${cfg.package}/share/moodle/public";
+          in
+          {
+            documentRoot = mkForce documentRoot;
+            extraConfig = ''
+              <Directory "${documentRoot}">
+                <FilesMatch "\.php$">
+                  <If "-f %{REQUEST_FILENAME}">
+                    SetHandler "proxy:unix:${fpm.socket}|fcgi://localhost/"
+                  </If>
+                </FilesMatch>
+                Options -Indexes
+                DirectoryIndex index.php
+              </Directory>
+            '';
+          }
+        )
       ];
     };
 
diff --git a/nixos/tests/moodle.nix b/nixos/tests/moodle.nix
index f3eee04b0d62..a9fd7e0a6dcf 100644
--- a/nixos/tests/moodle.nix
+++ b/nixos/tests/moodle.nix
@@ -19,6 +19,6 @@
   testScript = ''
     start_all()
     machine.wait_for_unit("phpfpm-moodle.service", timeout=1800)
-    machine.wait_until_succeeds("curl http://localhost/ | grep 'You are not logged in'")
+    machine.wait_until_succeeds("curl -f http://localhost/ | grep 'You are not logged in'")
   '';
 }
diff --git a/pkgs/by-name/mo/moodle/package.nix b/pkgs/by-name/mo/moodle/package.nix
index 1a25fa376dfd..0a233df7c0f0 100644
--- a/pkgs/by-name/mo/moodle/package.nix
+++ b/pkgs/by-name/mo/moodle/package.nix
@@ -129,8 +129,8 @@ stdenv.mkDerivation rec {
           # we have to copy it, because the plugins have refrences to .. inside
         in
         ''
-          mkdir -p $out/share/moodle/${dir}/${p.name}
-          cp -r ${p}/* $out/share/moodle/${dir}/${p.name}/
+          mkdir -p $out/share/moodle/public/${dir}/${p.name}
+          cp -r ${p}/* $out/share/moodle/public/${dir}/${p.name}/
         ''
       ) plugins
     )}
