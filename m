From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: use mkEnableOption for nixos options that manually do basically the same (2)
Date: Fri, 13 Nov 2026 19:52:30 +0000
Message-ID: <587816.patch.3ca1f51affb1@nixpkgs.nixlore.dev>
In-Reply-To: <587816@nixpkgs.nixlore.dev>
References: <587816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587816/commits/3ca1f51affb152245b334628e558dd81ed6bea9b
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the only changes these have are:
- getting an example value of true
- potentially a . added to the end of the description

reproduce with:
```fish
for file in (rg -U 'mkOption \{\s+(\s*(type = ((with )?(lib\.)?types(\.|; ))bool;|default = false;|example = true;|description = "Whether to enable [^"]*";)){3}\s+\}' nixos/modules --files-with-matches)
    sd -A 'mkOption \{\s+(\s*(type = ((with )?(lib\.)?types(\.|; ))bool;|default = false;|example = true;|description = "Whether to enable ([^"]*)";)){3}\s+\}' 'mkEnableOption "$7"' $file
    sd 'mkEnableOption "(.*[^.]+)\."' 'mkEnableOption "$1"' $file
end
```
---
 .../buildbot/master.nix                       |  6 +---
 .../buildbot/worker.nix                       |  6 +---
 nixos/modules/services/databases/etcd.nix     |  6 +---
 nixos/modules/services/databases/openldap.nix |  6 +---
 nixos/modules/services/hardware/brltty.nix    |  6 +---
 .../services/hardware/interception-tools.nix  |  6 +---
 nixos/modules/services/hardware/tlp.nix       |  6 +---
 nixos/modules/services/mail/exim.nix          |  6 +---
 nixos/modules/services/mail/nullmailer.nix    |  6 +---
 nixos/modules/services/mail/opensmtpd.nix     |  6 +---
 nixos/modules/services/mail/rss2email.nix     |  6 +---
 nixos/modules/services/misc/canto-daemon.nix  |  6 +---
 nixos/modules/services/misc/dysnomia.nix      |  6 +---
 nixos/modules/services/misc/headphones.nix    |  6 +---
 nixos/modules/services/misc/irkerd.nix        |  6 +---
 nixos/modules/services/misc/nix-ssh-serve.nix | 12 ++------
 nixos/modules/services/misc/pykms.nix         |  6 +---
 nixos/modules/services/misc/svnserve.nix      |  6 +---
 nixos/modules/services/misc/tdarr/server.nix  |  6 +---
 nixos/modules/services/misc/uhub.nix          |  6 +---
 nixos/modules/services/monitoring/grafana.nix |  6 +---
 .../modules/services/monitoring/graphite.nix  | 30 ++++---------------
 .../network-filesystems/cachefilesd.nix       |  6 +---
 .../services/network-filesystems/diod.nix     |  6 +---
 .../services/network-filesystems/kubo.nix     |  6 +---
 .../network-filesystems/openafs/client.nix    |  6 +---
 .../modules/services/networking/ejabberd.nix  |  6 +---
 nixos/modules/services/networking/nextdns.nix |  6 +---
 nixos/modules/services/networking/prosody.nix | 12 ++------
 .../modules/services/networking/redsocks.nix  |  6 +---
 nixos/modules/services/networking/stunnel.nix |  6 +---
 .../services/networking/websockify.nix        |  8 +----
 nixos/modules/services/scheduling/cron.nix    |  6 +---
 nixos/modules/services/scheduling/fcron.nix   |  6 +---
 .../modules/services/search/elasticsearch.nix |  6 +---
 .../services/security/hologram-agent.nix      |  6 +---
 .../services/security/hologram-server.nix     |  6 +---
 .../services/security/shibboleth-sp.nix       |  6 +---
 nixos/modules/services/security/sshguard.nix  |  6 +---
 nixos/modules/services/torrent/peerflix.nix   |  6 +---
 nixos/modules/services/web-apps/glitchtip.nix | 18 ++---------
 .../apache-httpd/vhost-options.nix            |  6 +---
 .../services/web-servers/jboss/default.nix    |  6 +---
 nixos/modules/services/web-servers/tomcat.nix |  6 +---
 .../services/x11/display-managers/xpra.nix    |  6 +---
 .../services/x11/hardware/synaptics.nix       | 18 ++---------
 nixos/modules/services/x11/xfs.nix            |  6 +---
 nixos/modules/tasks/network-interfaces.nix    |  6 +---
 .../virtualisation/qemu-guest-agent.nix       |  6 +---
 .../virtualisation/virtualbox-guest.nix       |  6 +---
 50 files changed, 60 insertions(+), 302 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/buildbot/master.nix b/nixos/modules/services/continuous-integration/buildbot/master.nix
index 1cf585604b5e..426f2df4560b 100644
--- a/nixos/modules/services/continuous-integration/buildbot/master.nix
+++ b/nixos/modules/services/continuous-integration/buildbot/master.nix
@@ -93,11 +93,7 @@ in
         ];
       };
 
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Whether to enable the Buildbot continuous integration server.";
-      };
+      enable = lib.mkEnableOption "the Buildbot continuous integration server";
 
       extraConfig = lib.mkOption {
         type = lib.types.lines;
diff --git a/nixos/modules/services/continuous-integration/buildbot/worker.nix b/nixos/modules/services/continuous-integration/buildbot/worker.nix
index c16720b0bf67..0366357a40e7 100644
--- a/nixos/modules/services/continuous-integration/buildbot/worker.nix
+++ b/nixos/modules/services/continuous-integration/buildbot/worker.nix
@@ -50,11 +50,7 @@ in
   options = {
     services.buildbot-worker = {
 
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Whether to enable the Buildbot Worker.";
-      };
+      enable = lib.mkEnableOption "the Buildbot Worker";
 
       user = lib.mkOption {
         default = "bbworker";
diff --git a/nixos/modules/services/databases/etcd.nix b/nixos/modules/services/databases/etcd.nix
index 821edfc6ae59..9fe547908047 100644
--- a/nixos/modules/services/databases/etcd.nix
+++ b/nixos/modules/services/databases/etcd.nix
@@ -13,11 +13,7 @@ in
 {
 
   options.services.etcd = {
-    enable = lib.mkOption {
-      description = "Whether to enable etcd.";
-      default = false;
-      type = lib.types.bool;
-    };
+    enable = lib.mkEnableOption "etcd";
 
     package = lib.mkPackageOption pkgs "etcd" { };
 
diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
index 1fc1ede6313c..d1c449089f2a 100644
--- a/nixos/modules/services/databases/openldap.nix
+++ b/nixos/modules/services/databases/openldap.nix
@@ -107,11 +107,7 @@ in
 {
   options = {
     services.openldap = {
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Whether to enable the ldap server.";
-      };
+      enable = lib.mkEnableOption "the ldap server";
 
       package = lib.mkPackageOption pkgs "openldap" {
         extraDescription = ''
diff --git a/nixos/modules/services/hardware/brltty.nix b/nixos/modules/services/hardware/brltty.nix
index 95245d584d18..3457b2a5906c 100644
--- a/nixos/modules/services/hardware/brltty.nix
+++ b/nixos/modules/services/hardware/brltty.nix
@@ -27,11 +27,7 @@ in
 
   options = {
 
-    services.brltty.enable = lib.mkOption {
-      type = lib.types.bool;
-      default = false;
-      description = "Whether to enable the BRLTTY daemon.";
-    };
+    services.brltty.enable = lib.mkEnableOption "the BRLTTY daemon";
 
   };
 
diff --git a/nixos/modules/services/hardware/interception-tools.nix b/nixos/modules/services/hardware/interception-tools.nix
index a8ae4f94b8df..ac830379b9c3 100644
--- a/nixos/modules/services/hardware/interception-tools.nix
+++ b/nixos/modules/services/hardware/interception-tools.nix
@@ -9,11 +9,7 @@ let
 in
 {
   options.services.interception-tools = {
-    enable = lib.mkOption {
-      type = lib.types.bool;
-      default = false;
-      description = "Whether to enable the interception tools service.";
-    };
+    enable = lib.mkEnableOption "the interception tools service";
 
     plugins = lib.mkOption {
       type = lib.types.listOf lib.types.package;
diff --git a/nixos/modules/services/hardware/tlp.nix b/nixos/modules/services/hardware/tlp.nix
index faf4d18b503e..1c66c44b229d 100644
--- a/nixos/modules/services/hardware/tlp.nix
+++ b/nixos/modules/services/hardware/tlp.nix
@@ -20,11 +20,7 @@ in
   ###### interface
   options = {
     services.tlp = {
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Whether to enable the TLP power management daemon.";
-      };
+      enable = lib.mkEnableOption "the TLP power management daemon";
 
       pd = {
         enable = lib.mkEnableOption "the power-profiles-daemon like DBus interface for TLP";
diff --git a/nixos/modules/services/mail/exim.nix b/nixos/modules/services/mail/exim.nix
index 572c5a4bb324..a6e4011db42c 100644
--- a/nixos/modules/services/mail/exim.nix
+++ b/nixos/modules/services/mail/exim.nix
@@ -24,11 +24,7 @@ in
 
     services.exim = {
 
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Whether to enable the Exim mail transfer agent.";
-      };
+      enable = lib.mkEnableOption "the Exim mail transfer agent";
 
       config = mkOption {
         type = types.lines;
diff --git a/nixos/modules/services/mail/nullmailer.nix b/nixos/modules/services/mail/nullmailer.nix
index a8b1cf76f351..52c70a232fa6 100644
--- a/nixos/modules/services/mail/nullmailer.nix
+++ b/nixos/modules/services/mail/nullmailer.nix
@@ -9,11 +9,7 @@
   options = {
 
     services.nullmailer = {
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Whether to enable nullmailer daemon.";
-      };
+      enable = lib.mkEnableOption "nullmailer daemon";
 
       user = lib.mkOption {
         type = lib.types.str;
diff --git a/nixos/modules/services/mail/opensmtpd.nix b/nixos/modules/services/mail/opensmtpd.nix
index 4ec30ce09dae..dc1d1dc1ad46 100644
--- a/nixos/modules/services/mail/opensmtpd.nix
+++ b/nixos/modules/services/mail/opensmtpd.nix
@@ -31,11 +31,7 @@ in
 
     services.opensmtpd = {
 
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Whether to enable the OpenSMTPD server.";
-      };
+      enable = lib.mkEnableOption "the OpenSMTPD server";
 
       package = lib.mkPackageOption pkgs "opensmtpd" { };
 
diff --git a/nixos/modules/services/mail/rss2email.nix b/nixos/modules/services/mail/rss2email.nix
index 57f62bcfccfe..7b17b0be60ba 100644
--- a/nixos/modules/services/mail/rss2email.nix
+++ b/nixos/modules/services/mail/rss2email.nix
@@ -15,11 +15,7 @@ in
 
     services.rss2email = {
 
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Whether to enable rss2email.";
-      };
+      enable = lib.mkEnableOption "rss2email";
 
       to = lib.mkOption {
         type = lib.types.str;
diff --git a/nixos/modules/services/misc/canto-daemon.nix b/nixos/modules/services/misc/canto-daemon.nix
index 1fc4e3d0944f..084abe62cdea 100644
--- a/nixos/modules/services/misc/canto-daemon.nix
+++ b/nixos/modules/services/misc/canto-daemon.nix
@@ -16,11 +16,7 @@ in
   options = {
 
     services.canto-daemon = {
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Whether to enable the canto RSS daemon.";
-      };
+      enable = lib.mkEnableOption "the canto RSS daemon";
     };
 
   };
diff --git a/nixos/modules/services/misc/dysnomia.nix b/nixos/modules/services/misc/dysnomia.nix
index 2d25c974296b..01fbfa34b1fd 100644
--- a/nixos/modules/services/misc/dysnomia.nix
+++ b/nixos/modules/services/misc/dysnomia.nix
@@ -95,11 +95,7 @@ in
   options = {
     services.dysnomia = {
 
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Whether to enable Dysnomia";
-      };
+      enable = lib.mkEnableOption "Dysnomia";
 
       enableAuthentication = lib.mkOption {
         type = lib.types.bool;
diff --git a/nixos/modules/services/misc/headphones.nix b/nixos/modules/services/misc/headphones.nix
index d637acb292bd..969c036347c3 100644
--- a/nixos/modules/services/misc/headphones.nix
+++ b/nixos/modules/services/misc/headphones.nix
@@ -20,11 +20,7 @@ in
 
   options = {
     services.headphones = {
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Whether to enable the headphones server.";
-      };
+      enable = lib.mkEnableOption "the headphones server";
       dataDir = lib.mkOption {
         type = lib.types.path;
         default = "/var/lib/${name}";
diff --git a/nixos/modules/services/misc/irkerd.nix b/nixos/modules/services/misc/irkerd.nix
index ed99fcd871da..49f0f0978f1e 100644
--- a/nixos/modules/services/misc/irkerd.nix
+++ b/nixos/modules/services/misc/irkerd.nix
@@ -10,11 +10,7 @@ let
 in
 {
   options.services.irkerd = {
-    enable = lib.mkOption {
-      description = "Whether to enable irker, an IRC notification daemon.";
-      default = false;
-      type = lib.types.bool;
-    };
+    enable = lib.mkEnableOption "irker, an IRC notification daemon";
 
     openPorts = lib.mkOption {
       description = "Open ports in the firewall for irkerd";
diff --git a/nixos/modules/services/misc/nix-ssh-serve.nix b/nixos/modules/services/misc/nix-ssh-serve.nix
index 3b09ca0f1be0..8eb40cba9f33 100644
--- a/nixos/modules/services/misc/nix-ssh-serve.nix
+++ b/nixos/modules/services/misc/nix-ssh-serve.nix
@@ -17,17 +17,9 @@ in
 
     nix.sshServe = {
 
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Whether to enable serving the Nix store as a remote store via SSH.";
-      };
+      enable = lib.mkEnableOption "serving the Nix store as a remote store via SSH";
 
-      write = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Whether to enable writing to the Nix store as a remote store via SSH. Note: by default, the sshServe user is named nix-ssh and is not a trusted-user. nix-ssh should be added to the {option}`nix.sshServe.trusted` option in most use cases, such as allowing remote building of derivations to anonymous people based on ssh key";
-      };
+      write = lib.mkEnableOption "writing to the Nix store as a remote store via SSH. Note: by default, the sshServe user is named nix-ssh and is not a trusted-user. nix-ssh should be added to the {option}`nix.sshServe.trusted` option in most use cases, such as allowing remote building of derivations to anonymous people based on ssh key";
 
       trusted = lib.mkOption {
         type = lib.types.bool;
diff --git a/nixos/modules/services/misc/pykms.nix b/nixos/modules/services/misc/pykms.nix
index a8f08e5ab186..bf49daa6a0a7 100644
--- a/nixos/modules/services/misc/pykms.nix
+++ b/nixos/modules/services/misc/pykms.nix
@@ -18,11 +18,7 @@ in
 
   options = {
     services.pykms = {
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Whether to enable the PyKMS service.";
-      };
+      enable = lib.mkEnableOption "the PyKMS service";
 
       package = lib.mkPackageOption pkgs "pykms" { };
 
diff --git a/nixos/modules/services/misc/svnserve.nix b/nixos/modules/services/misc/svnserve.nix
index b72e6186c1cd..927b3818e49b 100644
--- a/nixos/modules/services/misc/svnserve.nix
+++ b/nixos/modules/services/misc/svnserve.nix
@@ -19,11 +19,7 @@ in
 
     services.svnserve = {
 
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Whether to enable svnserve to serve Subversion repositories through the SVN protocol.";
-      };
+      enable = lib.mkEnableOption "svnserve to serve Subversion repositories through the SVN protocol";
 
       svnBaseDir = lib.mkOption {
         type = lib.types.str;
diff --git a/nixos/modules/services/misc/tdarr/server.nix b/nixos/modules/services/misc/tdarr/server.nix
index 1449a9543bdb..56d4fc966a37 100644
--- a/nixos/modules/services/misc/tdarr/server.nix
+++ b/nixos/modules/services/misc/tdarr/server.nix
@@ -68,11 +68,7 @@ in
       example = "0 2 * * *";
     };
 
-    auth.enable = lib.mkOption {
-      type = lib.types.bool;
-      default = false;
-      description = "Whether to enable authentication for the Tdarr web UI and API.";
-    };
+    auth.enable = lib.mkEnableOption "authentication for the Tdarr web UI and API";
 
     environmentFile = lib.mkOption {
       type = lib.types.nullOr lib.types.path;
diff --git a/nixos/modules/services/misc/uhub.nix b/nixos/modules/services/misc/uhub.nix
index 7e9130c8ff4d..bb614d9ffbdb 100644
--- a/nixos/modules/services/misc/uhub.nix
+++ b/nixos/modules/services/misc/uhub.nix
@@ -36,11 +36,7 @@ in
               default = true;
             };
 
-            enableTLS = lib.mkOption {
-              type = lib.types.bool;
-              default = false;
-              description = "Whether to enable TLS support.";
-            };
+            enableTLS = lib.mkEnableOption "TLS support";
 
             settings = lib.mkOption {
               inherit (settingsFormat) type;
diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
index 8cc904869e24..5e42aafc3c03 100644
--- a/nixos/modules/services/monitoring/grafana.nix
+++ b/nixos/modules/services/monitoring/grafana.nix
@@ -1067,11 +1067,7 @@ in
           };
 
           smtp = {
-            enabled = mkOption {
-              description = "Whether to enable SMTP.";
-              default = false;
-              type = types.bool;
-            };
+            enabled = lib.mkEnableOption "SMTP";
 
             host = mkOption {
               description = "Host to connect to.";
diff --git a/nixos/modules/services/monitoring/graphite.nix b/nixos/modules/services/monitoring/graphite.nix
index bc42740bda44..17b48187e9a0 100644
--- a/nixos/modules/services/monitoring/graphite.nix
+++ b/nixos/modules/services/monitoring/graphite.nix
@@ -89,11 +89,7 @@ in
     };
 
     web = {
-      enable = lib.mkOption {
-        description = "Whether to enable graphite web frontend.";
-        default = false;
-        type = lib.types.bool;
-      };
+      enable = lib.mkEnableOption "graphite web frontend";
 
       listenAddress = lib.mkOption {
         description = "Graphite web frontend listen address.";
@@ -134,11 +130,7 @@ in
         type = lib.types.str;
       };
 
-      enableCache = lib.mkOption {
-        description = "Whether to enable carbon cache, the graphite storage daemon.";
-        default = false;
-        type = lib.types.bool;
-      };
+      enableCache = lib.mkEnableOption "carbon cache, the graphite storage daemon";
 
       storageAggregation = lib.mkOption {
         description = "Defines how to aggregate data to lower-precision retentions.";
@@ -191,11 +183,7 @@ in
         '';
       };
 
-      enableRelay = lib.mkOption {
-        description = "Whether to enable carbon relay, the carbon replication and sharding service.";
-        default = false;
-        type = lib.types.bool;
-      };
+      enableRelay = lib.mkEnableOption "carbon relay, the carbon replication and sharding service";
 
       relayRules = lib.mkOption {
         description = "Relay rules are used to send certain metrics to a certain backend.";
@@ -208,11 +196,7 @@ in
         '';
       };
 
-      enableAggregator = lib.mkOption {
-        description = "Whether to enable carbon aggregator, the carbon buffering service.";
-        default = false;
-        type = lib.types.bool;
-      };
+      enableAggregator = lib.mkEnableOption "carbon aggregator, the carbon buffering service";
 
       aggregationRules = lib.mkOption {
         description = "Defines if and how received metrics will be aggregated.";
@@ -226,11 +210,7 @@ in
     };
 
     seyren = {
-      enable = lib.mkOption {
-        description = "Whether to enable seyren service.";
-        default = false;
-        type = lib.types.bool;
-      };
+      enable = lib.mkEnableOption "seyren service";
 
       port = lib.mkOption {
         description = "Seyren listening port.";
diff --git a/nixos/modules/services/network-filesystems/cachefilesd.nix b/nixos/modules/services/network-filesystems/cachefilesd.nix
index 0c555fd60181..d17a3452b8a6 100644
--- a/nixos/modules/services/network-filesystems/cachefilesd.nix
+++ b/nixos/modules/services/network-filesystems/cachefilesd.nix
@@ -19,11 +19,7 @@ in
   options = {
     services.cachefilesd = {
 
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Whether to enable cachefilesd network filesystems caching daemon.";
-      };
+      enable = lib.mkEnableOption "cachefilesd network filesystems caching daemon";
 
       cacheDir = lib.mkOption {
         type = lib.types.str;
diff --git a/nixos/modules/services/network-filesystems/diod.nix b/nixos/modules/services/network-filesystems/diod.nix
index efc870ee29c5..50d1372383a7 100644
--- a/nixos/modules/services/network-filesystems/diod.nix
+++ b/nixos/modules/services/network-filesystems/diod.nix
@@ -13,11 +13,7 @@ in
 {
   options = {
     services.diod = {
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Whether to enable the diod 9P file server.";
-      };
+      enable = lib.mkEnableOption "the diod 9P file server";
 
       listen = lib.mkOption {
         type = lib.types.listOf lib.types.str;
diff --git a/nixos/modules/services/network-filesystems/kubo.nix b/nixos/modules/services/network-filesystems/kubo.nix
index 9c08028a0842..9d28c1098949 100644
--- a/nixos/modules/services/network-filesystems/kubo.nix
+++ b/nixos/modules/services/network-filesystems/kubo.nix
@@ -163,11 +163,7 @@ in
         description = "Whether Kubo should try to migrate its filesystem repository automatically.";
       };
 
-      enableGC = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Whether to enable automatic garbage collection";
-      };
+      enableGC = lib.mkEnableOption "automatic garbage collection";
 
       emptyRepo = lib.mkOption {
         type = lib.types.bool;
diff --git a/nixos/modules/services/network-filesystems/openafs/client.nix b/nixos/modules/services/network-filesystems/openafs/client.nix
index 5eed8d2a2740..dcecc431d6e2 100644
--- a/nixos/modules/services/network-filesystems/openafs/client.nix
+++ b/nixos/modules/services/network-filesystems/openafs/client.nix
@@ -54,11 +54,7 @@ in
 
     services.openafsClient = {
 
-      enable = mkOption {
-        default = false;
-        type = types.bool;
-        description = "Whether to enable the OpenAFS client.";
-      };
+      enable = lib.mkEnableOption "the OpenAFS client";
 
       afsdb = mkOption {
         default = true;
diff --git a/nixos/modules/services/networking/ejabberd.nix b/nixos/modules/services/networking/ejabberd.nix
index 908aaec2d070..164aebcd50f2 100644
--- a/nixos/modules/services/networking/ejabberd.nix
+++ b/nixos/modules/services/networking/ejabberd.nix
@@ -28,11 +28,7 @@ in
 
     services.ejabberd = {
 
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Whether to enable ejabberd server";
-      };
+      enable = lib.mkEnableOption "ejabberd server";
 
       package = lib.mkPackageOption pkgs "ejabberd" { };
 
diff --git a/nixos/modules/services/networking/nextdns.nix b/nixos/modules/services/networking/nextdns.nix
index d8ba2930446c..4478cac68372 100644
--- a/nixos/modules/services/networking/nextdns.nix
+++ b/nixos/modules/services/networking/nextdns.nix
@@ -13,11 +13,7 @@ in
 {
   options = {
     services.nextdns = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Whether to enable the NextDNS DNS/53 to DoH Proxy service.";
-      };
+      enable = lib.mkEnableOption "the NextDNS DNS/53 to DoH Proxy service";
       arguments = mkOption {
         type = types.listOf types.str;
         default = [ ];
diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
index 4a69906d2779..26e4d87c9089 100644
--- a/nixos/modules/services/networking/prosody.nix
+++ b/nixos/modules/services/networking/prosody.nix
@@ -501,11 +501,7 @@ let
         description = "Domain name";
       };
 
-      enabled = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Whether to enable the virtual host";
-      };
+      enabled = lib.mkEnableOption "the virtual host";
 
       ssl = mkOption {
         type = types.nullOr (types.submodule sslOpts);
@@ -647,11 +643,7 @@ in
 {
   options = {
     services.prosody = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Whether to enable the prosody server";
-      };
+      enable = lib.mkEnableOption "the prosody server";
 
       checkConfig = mkOption {
         type = types.bool;
diff --git a/nixos/modules/services/networking/redsocks.nix b/nixos/modules/services/networking/redsocks.nix
index 2b46fda95420..f9e6d6ab3042 100644
--- a/nixos/modules/services/networking/redsocks.nix
+++ b/nixos/modules/services/networking/redsocks.nix
@@ -13,11 +13,7 @@ in
   ##### interface
   options = {
     services.redsocks = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Whether to enable redsocks.";
-      };
+      enable = lib.mkEnableOption "redsocks";
 
       log_debug = mkOption {
         type = types.bool;
diff --git a/nixos/modules/services/networking/stunnel.nix b/nixos/modules/services/networking/stunnel.nix
index 9ce2451b4231..18365dbad2ab 100644
--- a/nixos/modules/services/networking/stunnel.nix
+++ b/nixos/modules/services/networking/stunnel.nix
@@ -40,11 +40,7 @@ in
 
     services.stunnel = {
 
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Whether to enable the stunnel TLS tunneling service.";
-      };
+      enable = lib.mkEnableOption "the stunnel TLS tunneling service";
 
       user = lib.mkOption {
         type = with lib.types; nullOr str;
diff --git a/nixos/modules/services/networking/websockify.nix b/nixos/modules/services/networking/websockify.nix
index 5e17e9bc7818..251518953529 100644
--- a/nixos/modules/services/networking/websockify.nix
+++ b/nixos/modules/services/networking/websockify.nix
@@ -13,13 +13,7 @@ in
 {
   options = {
     services.networking.websockify = {
-      enable = mkOption {
-        description = "Whether to enable websockify to forward websocket connections to TCP connections.";
-
-        default = false;
-
-        type = types.bool;
-      };
+      enable = lib.mkEnableOption "websockify to forward websocket connections to TCP connections";
 
       sslCert = mkOption {
         description = "Path to the SSL certificate.";
diff --git a/nixos/modules/services/scheduling/cron.nix b/nixos/modules/services/scheduling/cron.nix
index b6e43097f2d6..02107cd13e3b 100644
--- a/nixos/modules/services/scheduling/cron.nix
+++ b/nixos/modules/services/scheduling/cron.nix
@@ -41,11 +41,7 @@ in
 
     services.cron = {
 
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Whether to enable the Vixie cron daemon.";
-      };
+      enable = lib.mkEnableOption "the Vixie cron daemon";
 
       mailto = mkOption {
         type = types.nullOr types.str;
diff --git a/nixos/modules/services/scheduling/fcron.nix b/nixos/modules/services/scheduling/fcron.nix
index 9beebb6dba6c..27d9b46599db 100644
--- a/nixos/modules/services/scheduling/fcron.nix
+++ b/nixos/modules/services/scheduling/fcron.nix
@@ -41,11 +41,7 @@ in
 
     services.fcron = {
 
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Whether to enable the {command}`fcron` daemon.";
-      };
+      enable = lib.mkEnableOption "the {command}`fcron` daemon";
 
       allow = mkOption {
         type = types.listOf types.str;
diff --git a/nixos/modules/services/search/elasticsearch.nix b/nixos/modules/services/search/elasticsearch.nix
index 7813f154ecd6..4213947ac3b8 100644
--- a/nixos/modules/services/search/elasticsearch.nix
+++ b/nixos/modules/services/search/elasticsearch.nix
@@ -49,11 +49,7 @@ in
   ###### interface
 
   options.services.elasticsearch = {
-    enable = mkOption {
-      description = "Whether to enable elasticsearch.";
-      default = false;
-      type = types.bool;
-    };
+    enable = lib.mkEnableOption "elasticsearch";
 
     package = mkPackageOption pkgs "elasticsearch" { };
 
diff --git a/nixos/modules/services/security/hologram-agent.nix b/nixos/modules/services/security/hologram-agent.nix
index 6152a57ffb8c..aebedb79c74c 100644
--- a/nixos/modules/services/security/hologram-agent.nix
+++ b/nixos/modules/services/security/hologram-agent.nix
@@ -16,11 +16,7 @@ in
 {
   options = {
     services.hologram-agent = {
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Whether to enable the Hologram agent for AWS instance credentials";
-      };
+      enable = lib.mkEnableOption "the Hologram agent for AWS instance credentials";
 
       dialAddress = lib.mkOption {
         type = lib.types.str;
diff --git a/nixos/modules/services/security/hologram-server.nix b/nixos/modules/services/security/hologram-server.nix
index 70f9b0e250db..9d3ea259f68a 100644
--- a/nixos/modules/services/security/hologram-server.nix
+++ b/nixos/modules/services/security/hologram-server.nix
@@ -35,11 +35,7 @@ in
 {
   options = {
     services.hologram-server = {
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Whether to enable the Hologram server for AWS instance credentials";
-      };
+      enable = lib.mkEnableOption "the Hologram server for AWS instance credentials";
 
       listenAddress = lib.mkOption {
         type = lib.types.str;
diff --git a/nixos/modules/services/security/shibboleth-sp.nix b/nixos/modules/services/security/shibboleth-sp.nix
index 74dd333b1ae7..909c00560826 100644
--- a/nixos/modules/services/security/shibboleth-sp.nix
+++ b/nixos/modules/services/security/shibboleth-sp.nix
@@ -11,11 +11,7 @@ in
 {
   options = {
     services.shibboleth-sp = {
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Whether to enable the shibboleth service";
-      };
+      enable = lib.mkEnableOption "the shibboleth service";
 
       configFile = lib.mkOption {
         type = lib.types.path;
diff --git a/nixos/modules/services/security/sshguard.nix b/nixos/modules/services/security/sshguard.nix
index 49d27ad61eb6..380eb11c6ecd 100644
--- a/nixos/modules/services/security/sshguard.nix
+++ b/nixos/modules/services/security/sshguard.nix
@@ -33,11 +33,7 @@ in
   options = {
 
     services.sshguard = {
-      enable = lib.mkOption {
-        default = false;
-        type = lib.types.bool;
-        description = "Whether to enable the sshguard service.";
-      };
+      enable = lib.mkEnableOption "the sshguard service";
 
       attack_threshold = lib.mkOption {
         default = 30;
diff --git a/nixos/modules/services/torrent/peerflix.nix b/nixos/modules/services/torrent/peerflix.nix
index dc74e4efc64e..616d248f0c7c 100644
--- a/nixos/modules/services/torrent/peerflix.nix
+++ b/nixos/modules/services/torrent/peerflix.nix
@@ -22,11 +22,7 @@ in
   ###### interface
 
   options.services.peerflix = {
-    enable = lib.mkOption {
-      description = "Whether to enable peerflix service.";
-      default = false;
-      type = lib.types.bool;
-    };
+    enable = lib.mkEnableOption "peerflix service";
 
     stateDir = lib.mkOption {
       description = "Peerflix state directory.";
diff --git a/nixos/modules/services/web-apps/glitchtip.nix b/nixos/modules/services/web-apps/glitchtip.nix
index dc83fa587c3e..8ff8b7eb882a 100644
--- a/nixos/modules/services/web-apps/glitchtip.nix
+++ b/nixos/modules/services/web-apps/glitchtip.nix
@@ -91,11 +91,7 @@ in
               default = null;
             };
 
-            GLITCHTIP_ENABLE_MCP = lib.mkOption {
-              type = lib.types.bool;
-              description = "Whether to enable the MCP api.";
-              default = false;
-            };
+            GLITCHTIP_ENABLE_MCP = lib.mkEnableOption "the MCP api";
 
             GRANIAN_WORKERS = lib.mkOption {
               type = lib.types.ints.positive;
@@ -103,11 +99,7 @@ in
               default = 1;
             };
 
-            ENABLE_OBSERVABILITY_API = lib.mkOption {
-              type = lib.types.bool;
-              description = "Whether to enable the Prometheus metrics endpoint.";
-              default = false;
-            };
+            ENABLE_OBSERVABILITY_API = lib.mkEnableOption "the Prometheus metrics endpoint";
 
             ENABLE_USER_REGISTRATION = lib.mkOption {
               type = lib.types.bool;
@@ -146,11 +138,7 @@ in
       };
 
       nginx = {
-        createLocally = lib.mkOption {
-          type = lib.types.bool;
-          default = false;
-          description = "Whether to enable and configure a local Nginx server.";
-        };
+        createLocally = lib.mkEnableOption "and configure a local Nginx server";
 
         domain = lib.mkOption {
           type = lib.types.str;
diff --git a/nixos/modules/services/web-servers/apache-httpd/vhost-options.nix b/nixos/modules/services/web-servers/apache-httpd/vhost-options.nix
index 1face1eae84b..75980a8712b0 100644
--- a/nixos/modules/services/web-servers/apache-httpd/vhost-options.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/vhost-options.nix
@@ -48,11 +48,7 @@ in
               default = "*";
               description = "IP to listen on. 0.0.0.0 for IPv4 only, * for all.";
             };
-            ssl = mkOption {
-              type = types.bool;
-              default = false;
-              description = "Whether to enable SSL (https) support.";
-            };
+            ssl = lib.mkEnableOption "SSL (https) support";
           };
         });
       default = [ ];
diff --git a/nixos/modules/services/web-servers/jboss/default.nix b/nixos/modules/services/web-servers/jboss/default.nix
index 516f887022b8..42c14567349a 100644
--- a/nixos/modules/services/web-servers/jboss/default.nix
+++ b/nixos/modules/services/web-servers/jboss/default.nix
@@ -36,11 +36,7 @@ in
 
     services.jboss = {
 
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Whether to enable JBoss. WARNING : this package is outdated and is known to have vulnerabilities.";
-      };
+      enable = lib.mkEnableOption "JBoss. WARNING : this package is outdated and is known to have vulnerabilities";
 
       tempDir = mkOption {
         default = "/tmp";
diff --git a/nixos/modules/services/web-servers/tomcat.nix b/nixos/modules/services/web-servers/tomcat.nix
index 22d2b274d290..247b4b447e44 100644
--- a/nixos/modules/services/web-servers/tomcat.nix
+++ b/nixos/modules/services/web-servers/tomcat.nix
@@ -164,11 +164,7 @@ in
         description = "List consisting of a virtual host name and a list of web applications to deploy on each virtual host";
       };
 
-      logPerVirtualHost = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Whether to enable logging per virtual host.";
-      };
+      logPerVirtualHost = lib.mkEnableOption "logging per virtual host";
 
       jdk = lib.mkPackageOption pkgs "jdk" { };
 
diff --git a/nixos/modules/services/x11/display-managers/xpra.nix b/nixos/modules/services/x11/display-managers/xpra.nix
index d7d31e6fc428..d34e0589e17f 100644
--- a/nixos/modules/services/x11/display-managers/xpra.nix
+++ b/nixos/modules/services/x11/display-managers/xpra.nix
@@ -18,11 +18,7 @@ in
 
   options = {
     services.xserver.displayManager.xpra = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Whether to enable xpra as display manager.";
-      };
+      enable = lib.mkEnableOption "xpra as display manager";
 
       bindTcp = mkOption {
         default = "127.0.0.1:10000";
diff --git a/nixos/modules/services/x11/hardware/synaptics.nix b/nixos/modules/services/x11/hardware/synaptics.nix
index 19c5833dce9a..5454fef86af7 100644
--- a/nixos/modules/services/x11/hardware/synaptics.nix
+++ b/nixos/modules/services/x11/hardware/synaptics.nix
@@ -35,11 +35,7 @@ in
 
     services.xserver.synaptics = {
 
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Whether to enable touchpad support. Deprecated: Consider services.libinput.enable.";
-      };
+      enable = lib.mkEnableOption "touchpad support. Deprecated: Consider services.libinput.enable";
 
       dev = mkOption {
         type = types.nullOr types.str;
@@ -76,11 +72,7 @@ in
         description = "Move distance of the finger for a scroll event.";
       };
 
-      twoFingerScroll = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Whether to enable two-finger drag-scrolling. Overridden by horizTwoFingerScroll and vertTwoFingerScroll.";
-      };
+      twoFingerScroll = lib.mkEnableOption "two-finger drag-scrolling. Overridden by horizTwoFingerScroll and vertTwoFingerScroll";
 
       horizTwoFingerScroll = mkOption {
         type = types.bool;
@@ -148,11 +140,7 @@ in
         apply = map toString;
       };
 
-      palmDetect = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Whether to enable palm detection (hardware support required)";
-      };
+      palmDetect = lib.mkEnableOption "palm detection (hardware support required)";
 
       palmMinWidth = mkOption {
         type = types.nullOr types.int;
diff --git a/nixos/modules/services/x11/xfs.nix b/nixos/modules/services/x11/xfs.nix
index 022f6a3cbef2..232590d5983a 100644
--- a/nixos/modules/services/x11/xfs.nix
+++ b/nixos/modules/services/x11/xfs.nix
@@ -21,11 +21,7 @@ in
 
     services.xfs = {
 
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Whether to enable the X Font Server.";
-      };
+      enable = lib.mkEnableOption "the X Font Server";
 
     };
 
diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 06b38deff6b6..690aff13a52e 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -387,11 +387,7 @@ let
         };
 
         wakeOnLan = {
-          enable = mkOption {
-            type = types.bool;
-            default = false;
-            description = "Whether to enable wol on this interface.";
-          };
+          enable = lib.mkEnableOption "wol on this interface";
           policy = mkOption {
             type =
               with types;
diff --git a/nixos/modules/virtualisation/qemu-guest-agent.nix b/nixos/modules/virtualisation/qemu-guest-agent.nix
index aa66f7b682ad..c36114c2fef2 100644
--- a/nixos/modules/virtualisation/qemu-guest-agent.nix
+++ b/nixos/modules/virtualisation/qemu-guest-agent.nix
@@ -13,11 +13,7 @@ in
 {
 
   options.services.qemuGuest = {
-    enable = mkOption {
-      type = types.bool;
-      default = false;
-      description = "Whether to enable the qemu guest agent.";
-    };
+    enable = lib.mkEnableOption "the qemu guest agent";
     package = mkPackageOption pkgs [ "qemu_kvm" "ga" ] { };
   };
 
diff --git a/nixos/modules/virtualisation/virtualbox-guest.nix b/nixos/modules/virtualisation/virtualbox-guest.nix
index a40c2886f659..4932e96cfed4 100644
--- a/nixos/modules/virtualisation/virtualbox-guest.nix
+++ b/nixos/modules/virtualisation/virtualbox-guest.nix
@@ -59,11 +59,7 @@ in
   ];
 
   options.virtualisation.virtualbox.guest = {
-    enable = lib.mkOption {
-      default = false;
-      type = lib.types.bool;
-      description = "Whether to enable the VirtualBox service and other guest additions.";
-    };
+    enable = lib.mkEnableOption "the VirtualBox service and other guest additions";
 
     package = lib.mkPackageOption config.boot.kernelPackages "virtualboxGuestAdditions" {
       pkgsText = "config.boot.kernelPackages";
