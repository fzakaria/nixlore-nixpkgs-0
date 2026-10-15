From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/dnscache: run under systemd natively without mutable state
Date: Thu, 15 Oct 2026 03:00:37 +0000
Message-ID: <574229.patch.ce0fa970c37a@nixpkgs.nixlore.dev>
In-Reply-To: <574229@nixpkgs.nixlore.dev>
References: <574229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574229/commits/ce0fa970c37ab1d53d75e77c33c4371b5328ed55
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 4.8)
---
 .../modules/services/networking/dnscache.nix  | 43 +++++++++++--------
 1 file changed, 24 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/services/networking/dnscache.nix b/nixos/modules/services/networking/dnscache.nix
index 15782f636593..23e0282b1fb2 100644
--- a/nixos/modules/services/networking/dnscache.nix
+++ b/nixos/modules/services/networking/dnscache.nix
@@ -22,10 +22,9 @@ let
       '') cfg.domainServers
     )}
 
-    # if a list of root servers was not provided in config, copy it
-    # over. (this is also done by dnscache-conf, but we 'rm -rf
-    # /var/lib/dnscache/root' below & replace it wholesale with this,
-    # so we have to ensure servers/@ exists ourselves.)
+    # dnscache chroots into this directory, so servers/@ (the list of root
+    # servers) must exist. If the config did not provide one, fall back to
+    # the packaged list.
     if [ ! -e $out/servers/@ ]; then
       # symlink does not work here, due chroot
       cp ${cfg.package}/etc/dnsroots.global $out/servers/@;
@@ -122,21 +121,27 @@ in
     systemd.services.dnscache = {
       description = "djbdns dnscache server";
       wantedBy = [ "multi-user.target" ];
-      path = with pkgs; [
-        bash
-        daemontools
-        cfg.package
-      ];
-      environment.FORWARDONLY = lib.mkIf cfg.forwardOnly "1";
-      serviceConfig.StateDirectory = "dnscache";
-      serviceConfig.WorkingDirectory = "/var/lib/dnscache";
-      serviceConfig.ExecStartPre = [
-        "${lib.getExe' pkgs.coreutils "rm"} -rf /var/lib/dnscache"
-        "${lib.getExe' cfg.package "dnscache-conf"} dnscache dnscache /var/lib/dnscache ${config.services.dnscache.ip}"
-        "${lib.getExe' pkgs.coreutils "rm"} -rf /var/lib/dnscache/root"
-        "${lib.getExe' pkgs.coreutils "ln"} -sf ${dnscache-root} /var/lib/dnscache/root"
-      ];
-      serviceConfig.ExecStart = "/var/lib/dnscache/run";
+
+      # dnscache needs no writable state: it binds :53, chroots into the
+      # read-only root from the store, drops privileges, and keeps its cache
+      # in memory. It does its own setgroups/setgid/setuid, so it must start
+      # as root; envuidgid passes it the dnscache uid/gid via $UID/$GID and it
+      # drops itself, ending unprivileged. The 128-byte RNG seed is read from
+      # stdin, which we feed from /dev/urandom.
+      environment = {
+        IP = cfg.ip;
+        IPSEND = "0.0.0.0";
+        CACHESIZE = "1000000";
+        ROOT = dnscache-root;
+        FORWARDONLY = lib.mkIf cfg.forwardOnly "1";
+      };
+      serviceConfig = {
+        StandardInput = "file:/dev/urandom";
+        # djbdns softlimit: -d DATALIMIT and -o250 open files.
+        LimitDATA = 3000000;
+        LimitNOFILE = 250;
+        ExecStart = "${lib.getExe' pkgs.daemontools "envuidgid"} dnscache ${lib.getExe' cfg.package "dnscache"}";
+      };
     };
   };
 }
