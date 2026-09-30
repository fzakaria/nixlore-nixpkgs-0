From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dnscache: Introduce "package" option
Date: Wed, 30 Sep 2026 21:06:48 +0000
Message-ID: <568782.patch.ff5ff35ae4bf@nixpkgs.nixlore.dev>
In-Reply-To: <568782@nixpkgs.nixlore.dev>
References: <568782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568782/commits/ff5ff35ae4bf17c20b07762ac0d285b98d245e3b
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/dnscache.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/dnscache.nix b/nixos/modules/services/networking/dnscache.nix
index 50e2fbd57921..e234597211db 100644
--- a/nixos/modules/services/networking/dnscache.nix
+++ b/nixos/modules/services/networking/dnscache.nix
@@ -28,7 +28,7 @@ let
     # so we have to ensure servers/@ exists ourselves.)
     if [ ! -e $out/servers/@ ]; then
       # symlink does not work here, due chroot
-      cp ${pkgs.djbdns}/etc/dnsroots.global $out/servers/@;
+      cp ${cfg.package}/etc/dnsroots.global $out/servers/@;
     fi
   '';
 
@@ -46,6 +46,8 @@ in
         description = "Whether to run the dnscache caching dns server.";
       };
 
+      package = lib.mkPackageOption pkgs "djbdns" { };
+
       ip = lib.mkOption {
         default = "0.0.0.0";
         type = lib.types.str;
@@ -93,7 +95,7 @@ in
   ###### implementation
 
   config = lib.mkIf config.services.dnscache.enable {
-    environment.systemPackages = [ pkgs.djbdns ];
+    environment.systemPackages = [ cfg.package ];
     users.users.dnscache = {
       isSystemUser = true;
       group = "dnscache";
@@ -106,14 +108,14 @@ in
       path = with pkgs; [
         bash
         daemontools
-        djbdns
+        cfg.package
       ];
       environment.FORWARDONLY = lib.mkIf cfg.forwardOnly "1";
       serviceConfig.StateDirectory = "dnscache";
       serviceConfig.WorkingDirectory = "/var/lib/dnscache";
       serviceConfig.ExecStartPre = [
         "${lib.getExe' pkgs.coreutils "rm"} -rf /var/lib/dnscache"
-        "${lib.getExe' pkgs.djbdns "dnscache-conf"} dnscache dnscache /var/lib/dnscache ${config.services.dnscache.ip}"
+        "${lib.getExe' cfg.package "dnscache-conf"} dnscache dnscache /var/lib/dnscache ${config.services.dnscache.ip}"
         "${lib.getExe' pkgs.coreutils "rm"} -rf /var/lib/dnscache/root"
         "${lib.getExe' pkgs.coreutils "ln"} -sf ${dnscache-root} /var/lib/dnscache/root"
       ];
