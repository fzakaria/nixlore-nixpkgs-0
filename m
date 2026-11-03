From: "sjau" <no-replay@sjau.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/locate: use services.locate.output as plocate's default database
Date: Tue, 03 Nov 2026 15:46:05 +0000
Message-ID: <582728.patch.6354d4ad9572@nixpkgs.nixlore.dev>
In-Reply-To: <582728@nixpkgs.nixlore.dev>
References: <582728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582728/commits/6354d4ad9572adfb72704e6a4175c660ec68f7f1
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/locate.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/misc/locate.nix b/nixos/modules/misc/locate.nix
index f12ca95d6ea0..255b24783f88 100644
--- a/nixos/modules/misc/locate.nix
+++ b/nixos/modules/misc/locate.nix
@@ -10,6 +10,8 @@ let
   cfg = config.services.locate;
   isMLocate = lib.hasPrefix "mlocate" cfg.package.name;
   isPLocate = lib.hasPrefix "plocate" cfg.package.name;
+
+  package = if isPLocate then cfg.package.override { dbPath = cfg.output; } else cfg.package;
 in
 {
   imports = [
@@ -64,6 +66,9 @@ in
       default = "/var/cache/locatedb";
       description = ''
         The database file to build.
+
+        When using plocate, this is also compiled in as the default database
+        of {command}`updatedb` and {command}`locate`.
       '';
     };
 
@@ -214,11 +219,11 @@ in
         };
         mlocate = lib.mkIf isMLocate {
           group = "mlocate";
-          source = "${cfg.package}/bin/locate";
+          source = "${package}/bin/locate";
         };
         plocate = lib.mkIf isPLocate {
           group = "plocate";
-          source = "${cfg.package}/bin/plocate";
+          source = "${package}/bin/plocate";
         };
       in
       {
@@ -244,7 +249,7 @@ in
         PRUNE_BIND_MOUNTS="${lib.boolToYesNo cfg.pruneBindMounts}"
       '';
 
-      systemPackages = [ cfg.package ];
+      systemPackages = [ package ];
     };
 
     systemd.services.update-locatedb = {
@@ -269,7 +274,7 @@ in
           in
           utils.escapeSystemdExecArgs (
             [
-              (lib.getExe' cfg.package "updatedb")
+              (lib.getExe' package "updatedb")
               "--output"
               cfg.output
               "--prune-bind-mounts"
