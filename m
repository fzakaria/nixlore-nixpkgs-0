From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rtorrent: sync configuration with upstream example
Date: Fri, 06 Nov 2026 10:53:48 +0000
Message-ID: <583970.patch.0c2a5544281c@nixpkgs.nixlore.dev>
In-Reply-To: <583970@nixpkgs.nixlore.dev>
References: <583970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583970/commits/0c2a5544281cab7e6c47057d184b72366ae18e49
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace the removed info log level with errors and events to fix startup
with current rTorrent releases. Sync the template, including its comments
and helper commands, and use explicit handshake and stream encryption modes.

Preserve the existing session and log paths, working directory, UDP tracker
setting, RPC permissions, and opt-in watch schedules for existing setups.
Extend the NixOS test to check directories, logs, and RPC socket recreation
on restart.

Fixes #583902

Assisted-by: Codex (GPT-6)
---
 nixos/modules/services/torrent/rtorrent.nix | 136 ++++++++++++++------
 nixos/tests/rtorrent.nix                    |  12 +-
 2 files changed, 110 insertions(+), 38 deletions(-)

diff --git a/nixos/modules/services/torrent/rtorrent.nix b/nixos/modules/services/torrent/rtorrent.nix
index 685c149647dc..35dd843996da 100644
--- a/nixos/modules/services/torrent/rtorrent.nix
+++ b/nixos/modules/services/torrent/rtorrent.nix
@@ -93,7 +93,9 @@ in
       type = types.lines;
       default = "";
       description = ''
-        The content of {file}`rtorrent.rc`. The [modernized configuration template](https://rtorrent-docs.readthedocs.io/en/latest/cookbook.html#modernized-configuration-template) with the values specified in this module will be prepended using mkBefore. You can use mkForce to overwrite the config completely.
+        The content of {file}`rtorrent.rc`. The [upstream example configuration](https://github.com/rakshasa/rtorrent/blob/master/doc/rtorrent.rc-example)
+        adapted to the values specified in this module will be prepended using mkBefore.
+        You can use mkForce to overwrite the config completely.
       '';
     };
   };
@@ -116,28 +118,44 @@ in
 
     networking.firewall.allowedTCPPorts = mkIf (cfg.openFirewall) [ cfg.port ];
 
+    # Based on https://github.com/rakshasa/rtorrent/blob/28574836b07c993615bdbca466935466a8b28e34/doc/rtorrent.rc-example
     services.rtorrent.configText = mkBefore ''
-      # Instance layout (base paths)
-      method.insert = cfg.basedir, private|const|string, (cat,"${cfg.dataDir}/")
-      method.insert = cfg.watch,   private|const|string, (cat,(cfg.basedir),"watch/")
-      method.insert = cfg.logs,    private|const|string, (cat,(cfg.basedir),"log/")
-      method.insert = cfg.logfile, private|const|string, (cat,(cfg.logs),(system.time),".log")
-      method.insert = cfg.rpcsock, private|const|string, (cat,"${cfg.rpcSocket}")
-
-      # Create instance directories
-      execute.throw = sh, -c, (cat, "mkdir -p ", (cfg.basedir), "/session ", (cfg.watch), " ", (cfg.logs))
-
-      # Listening port for incoming peer traffic (fixed; you can also randomize it)
+      #############################################################################
+      # A minimal rTorrent configuration that provides the basic features
+      # you want to have in addition to the built-in defaults.
+      #
+      # See https://github.com/rakshasa/rtorrent/wiki/CONFIG-Template
+      # for an up-to-date version.
+      #############################################################################
+
+      ## Instance layout (base paths)
+      method.insert = cfg.basedir,  private|const|string, (cat,"${cfg.dataDir}/")
+      method.insert = cfg.download, private|const|string, (cat,"${cfg.downloadDir}")
+      method.insert = cfg.logs,     private|const|string, (cat,(cfg.basedir),"log/")
+      method.insert = cfg.logfile,  private|const|string, (cat,(cfg.logs),(system.time),".log")
+      method.insert = cfg.session,  private|const|string, (cat,(cfg.basedir),"session/")
+      method.insert = cfg.watch,    private|const|string, (cat,(cfg.basedir),"watch/")
+      method.insert = cfg.rpcsock,  private|const|string, (cat,"${cfg.rpcSocket}")
+
+      ## Create instance directories
+      execute.throw = sh, -c, (cat,\
+          "mkdir -p \"",(cfg.download),"\" ",\
+          "\"",(cfg.logs),"\" ",\
+          "\"",(cfg.session),"\" ",\
+          "\"",(cfg.watch),"/load\" ",\
+          "\"",(cfg.watch),"/start\" ")
+
+      ## Listening port for incoming peer traffic (fixed; you can also randomize it)
       network.listen.port.range.set = ${toString cfg.port}-${toString cfg.port}
       network.listen.port.random.set = no
 
-      # Tracker-less torrent and UDP tracker support
-      # (conservative settings for 'private' trackers, change for 'public')
+      ## Tracker-less torrent and UDP tracker support
+      ## (conservative settings for 'private' trackers, change for 'public')
       dht.mode.set = disable
       protocol.pex.set = no
       trackers.use_udp.set = no
 
-      # Peer settings
+      ## Peer settings
       throttle.max_uploads.set = 100
       throttle.max_uploads.global.set = 250
 
@@ -147,42 +165,86 @@ in
       throttle.max_peers.seed.set = 80
       trackers.numwant.set = 80
 
-      protocol.encryption.set = allow_incoming,try_outgoing,enable_retry
-
-      # Memory resource usage (increase if you have a large number of items loaded,
-      # and/or the available resources to spend)
+      # Select encryption for handshake and connection:
+      #
+      # protocol.encryption.set = {deny,allow,prefer,require}
+      # protocol.encryption.set = handshake_{deny,allow,prefer,require}, stream_{deny,allow,prefer,require}
+      #
+      #protocol.encryption.set = deny
+      #protocol.encryption.set = require
+      #protocol.encryption.set = handshake_prefer, stream_deny
+      #protocol.encryption.set = handshake_require, stream_prefer
+      protocol.encryption.set = handshake_allow, stream_allow
+
+      ## Limits for file handle resources, this is optimized for
+      ## an `ulimit` of 1024 (a common default). You MUST leave
+      ## a ceiling of handles reserved for rTorrent's internal needs!
+
+      # Deprecated, see: https://github.com/rakshasa/rtorrent/wiki/Socket-Manager-and-Resource-Allocation
+
+      ## Memory resource usage (increase if you have a large number of items loaded,
+      ## and/or the available resources to spend)
       pieces.memory.max.set = 1800M
       network.xmlrpc.size_limit.set = 4M
 
-      # Basic operational settings (no need to change these)
-      session.path.set = (cat, (cfg.basedir), "session/")
-      directory.default.set = "${cfg.downloadDir}"
+      ## Basic operational settings (no need to change these)
+      session.path.set = (cat, (cfg.session))
+      directory.default.set = (cat, (cfg.download))
       log.execute = (cat, (cfg.logs), "execute.log")
-      ##log.xmlrpc = (cat, (cfg.logs), "xmlrpc.log")
+      #log.xmlrpc = (cat, (cfg.logs), "xmlrpc.log")
       execute.nothrow = sh, -c, (cat, "echo >", (session.path), "rtorrent.pid", " ", (system.pid))
 
-      # Other operational settings (check & adapt)
+      ## Other operational settings (check & adapt)
       system.umask.set = 0027
+      #session.umask.set = 0027
       system.cwd.set = (cfg.basedir)
       network.http.dns_cache_timeout.set = 25
       schedule = monitor_diskspace, 15, 60, ((close_low_diskspace, 1000M))
+      #pieces.hash.on_completion.set = no
+      #view.sort_current = seeding, greater=d.ratio=
+      #keys.layout.set = qwerty
+      #network.http.capath.set = "/etc/ssl/certs"
+      #network.http.ssl_verify_peer.set = 0
+      #network.http.ssl_verify_host.set = 0
+      #network.rpc.use_xmlrpc.set = true
+      #network.rpc.use_jsonrpc.set = true
+
+      ## Some additional values and commands
+      method.insert = system.startup_time, value|const, (system.time)
+      method.insert = d.data_path, simple,\
+          "if=(d.is_multi_file),\
+              (cat, (d.directory), /),\
+              (cat, (d.directory), /, (d.name))"
+      method.insert = d.session_file, simple, "cat=(session.path), (d.hash), .torrent"
+
+      ## Watch directories (add more as you like, but use unique schedule names)
+      ## Add torrent
+      #schedule = watch_load, 11, 10, ((load.verbose, (cat, (cfg.watch), "load/*.torrent")))
+      ## Add & download straight away
+      #schedule = watch_start, 10, 10, ((load.start_verbose, (cat, (cfg.watch), "start/*.torrent")))
+
+      ## Run the rTorrent process as a daemon in the background
+      ## (and control via XMLRPC sockets)
+      #system.daemon.set = true
+      #network.scgi.open_local = (cat,(session.path),rpc.socket)
+      #execute.nothrow = chmod,770,(cat,(session.path),rpc.socket)
+      network.scgi.open_local = (cfg.rpcsock)
+      schedule = scgi_group,0,0,"execute.nothrow=chown,\":${cfg.group}\",(cfg.rpcsock)"
+      schedule = scgi_permission,0,0,"execute.nothrow=chmod,\"g+w,o=\",(cfg.rpcsock)"
 
-      # Watch directories (add more as you like, but use unique schedule names)
-      #schedule = watch_start, 10, 10, ((load.start, (cat, (cfg.watch), "start/*.torrent")))
-      #schedule = watch_load, 11, 10, ((load.normal, (cat, (cfg.watch), "load/*.torrent")))
-
-      # Logging:
-      #   Levels = critical error warn notice info debug
-      #   Groups = connection_* dht_* peer_* rpc_* storage_* thread_* tracker_* torrent_*
+      ## Logging:
+      ##   Levels = errors events debug_trace
+      ##   Groups = connection_* dht_* peer_* rpc_* session_* storage_* torrent_* tracker_*
       print = (cat, "Logging to ", (cfg.logfile))
+
       log.open_file = "log", (cfg.logfile)
-      log.add_output = "info", "log"
-      ##log.add_output = "tracker_debug", "log"
 
-      # XMLRPC
-      scgi_local = (cfg.rpcsock)
-      schedule = scgi_group,0,0,"execute.nothrow=chown,\":${cfg.group}\",(cfg.rpcsock)"
-      schedule = scgi_permission,0,0,"execute.nothrow=chmod,\"g+w,o=\",(cfg.rpcsock)"
+      log.add_output = "errors", "log"
+      log.add_output = "events", "log"
+      #log.add_output = "tracker_events", "log"
+      #log.add_output = "tracker_requests", "log"
+
+      ### END of rtorrent.rc ###
     '';
 
     systemd = {
diff --git a/nixos/tests/rtorrent.nix b/nixos/tests/rtorrent.nix
index b34f1cb5cec6..bcaacc1a5b2d 100644
--- a/nixos/tests/rtorrent.nix
+++ b/nixos/tests/rtorrent.nix
@@ -9,7 +9,7 @@ in
   };
 
   nodes.machine =
-    { pkgs, ... }:
+    { ... }:
     {
       services.rtorrent = {
         inherit port;
@@ -24,5 +24,15 @@ in
       machine.wait_for_open_port(${toString port})
 
       machine.succeed("nc -z localhost ${toString port}")
+      machine.wait_until_succeeds("test -S /run/rtorrent/rpc.sock")
+      machine.succeed("test -f /var/lib/rtorrent/session/rtorrent.lock")
+      machine.succeed("test -d /var/lib/rtorrent/download")
+      machine.succeed("test -n \"$(find /var/lib/rtorrent/log -name '*.log' -print -quit)\"")
+
+      # Reuse the existing session directory and recreate the RPC socket on restart.
+      machine.succeed("systemctl restart rtorrent.service")
+      machine.wait_for_open_port(${toString port})
+      machine.wait_until_succeeds("test -S /run/rtorrent/rpc.sock")
+      machine.succeed("test -f /var/lib/rtorrent/session/rtorrent.lock")
     '';
 }
