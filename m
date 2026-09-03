From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dspam: drop
Date: Thu, 03 Sep 2026 09:01:28 +0000
Message-ID: <559449.patch.53a2d991f662@nixpkgs.nixlore.dev>
In-Reply-To: <559449@nixpkgs.nixlore.dev>
References: <559449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559449/commits/53a2d991f662b3d7813d62de79b8ce9c48972854
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream says development stalled and nobody maintains it: https://sourceforge.net/p/dspam/mailman/message/37090865/

Assisted-by: Pi (gpt-6.1-sol)
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/misc/ids.nix                    |   4 +-
 nixos/modules/module-list.nix                 |   1 -
 nixos/modules/services/mail/dspam.nix         | 158 +-----------------
 pkgs/by-name/ds/dspam/mariadb.patch           |  42 -----
 pkgs/by-name/ds/dspam/package.nix             | 154 -----------------
 pkgs/top-level/aliases.nix                    |   1 +
 7 files changed, 12 insertions(+), 350 deletions(-)
 delete mode 100644 pkgs/by-name/ds/dspam/mariadb.patch
 delete mode 100644 pkgs/by-name/ds/dspam/package.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 8c05099cd3f1..a20e35c3856d 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -417,6 +417,8 @@
 
 - `services.podgrab` has been removed because the `podgrab` package was unmaintained and thus dropped from Nixpkgs.
 
+- `services.dspam` has been removed because the `dspam` package was unmaintained and thus dropped from Nixpkgs.
+
 - Apache Kafka has dropped support for ZooKeeper mode. The `apacheKafka_3_9` and `apacheKafka_4_0` packages have been removed, as every remaining packaged version is KRaft-only. The `services.apache-kafka.zookeeper` option (previously an alias for `services.apache-kafka.settings."zookeeper.connect"`) has been removed; migrate your cluster to [KRaft](#module-services-apache-kafka-kraft) mode instead.
 
 - `virtualisation.containers.registries.block` / `insecure` / `search` were deprecated,
diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index b8c30e07ef00..c3c177983bbd 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -260,7 +260,7 @@ in
       ejabberd = 219;
       postsrsd = 220;
       opendkim = 221;
-      dspam = 222;
+      # dspam = 222; # unused, module removed 2026-11-13
       # gale = 223; removed 2021-06-10
       matrix-synapse = 224;
       rspamd = 225;
@@ -594,7 +594,7 @@ in
       ejabberd = 219;
       postsrsd = 220;
       opendkim = 221;
-      dspam = 222;
+      # dspam = 222; # unused, module removed 2026-11-13
       # gale = 223; removed 2021-06-10
       matrix-synapse = 224;
       rspamd = 225;
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9c63050bf20a..60dac3a5a93e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -808,7 +808,6 @@
   ./services/mail/davmail.nix
   ./services/mail/dkimproxy-out.nix
   ./services/mail/dovecot.nix
-  ./services/mail/dspam.nix
   ./services/mail/exim.nix
   ./services/mail/goeland.nix
   ./services/mail/listmonk.nix
diff --git a/nixos/modules/services/mail/dspam.nix b/nixos/modules/services/mail/dspam.nix
index c3090c15373b..21e90afcae45 100644
--- a/nixos/modules/services/mail/dspam.nix
+++ b/nixos/modules/services/mail/dspam.nix
@@ -1,154 +1,10 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-let
-
-  cfg = config.services.dspam;
-
-  dspam = pkgs.dspam;
-
-  defaultSock = "/run/dspam/dspam.sock";
-
-  cfgfile = pkgs.writeText "dspam.conf" ''
-    Home /var/lib/dspam
-    StorageDriver ${dspam}/lib/dspam/lib${cfg.storageDriver}_drv.so
-
-    Trust root
-    Trust ${cfg.user}
-    SystemLog on
-    UserLog on
-
-    ${lib.optionalString (cfg.domainSocket != null) ''
-      ServerDomainSocketPath "${cfg.domainSocket}"
-      ClientHost "${cfg.domainSocket}"
-    ''}
-
-    ${cfg.extraConfig}
-  '';
+{ lib, ... }:
 
-in
 {
-
-  ###### interface
-
-  options = {
-
-    services.dspam = {
-
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Whether to enable the dspam spam filter.";
-      };
-
-      user = lib.mkOption {
-        type = lib.types.str;
-        default = "dspam";
-        description = "User for the dspam daemon.";
-      };
-
-      group = lib.mkOption {
-        type = lib.types.str;
-        default = "dspam";
-        description = "Group for the dspam daemon.";
-      };
-
-      storageDriver = lib.mkOption {
-        type = lib.types.str;
-        default = "hash";
-        description = "Storage driver backend to use for dspam.";
-      };
-
-      domainSocket = lib.mkOption {
-        type = lib.types.nullOr lib.types.path;
-        default = defaultSock;
-        description = "Path to local domain socket which is used for communication with the daemon. Set to null to disable UNIX socket.";
-      };
-
-      extraConfig = lib.mkOption {
-        type = lib.types.lines;
-        default = "";
-        description = "Additional dspam configuration.";
-      };
-
-      maintenanceInterval = lib.mkOption {
-        type = lib.types.nullOr lib.types.str;
-        default = null;
-        description = "If set, maintenance script will be run at specified (in systemd.timer format) interval";
-      };
-
-    };
-
-  };
-
-  ###### implementation
-
-  config = lib.mkIf cfg.enable (
-    lib.mkMerge [
-      {
-        users.users = lib.optionalAttrs (cfg.user == "dspam") {
-          dspam = {
-            group = cfg.group;
-            uid = config.ids.uids.dspam;
-          };
-        };
-
-        users.groups = lib.optionalAttrs (cfg.group == "dspam") {
-          dspam.gid = config.ids.gids.dspam;
-        };
-
-        environment.systemPackages = [ dspam ];
-
-        environment.etc."dspam/dspam.conf".source = cfgfile;
-
-        systemd.services.dspam = {
-          description = "dspam spam filtering daemon";
-          wantedBy = [ "multi-user.target" ];
-          after = [ "postgresql.target" ];
-          restartTriggers = [ cfgfile ];
-
-          serviceConfig = {
-            ExecStart = "${dspam}/bin/dspam --daemon --nofork";
-            User = cfg.user;
-            Group = cfg.group;
-            RuntimeDirectory = lib.optional (cfg.domainSocket == defaultSock) "dspam";
-            RuntimeDirectoryMode = lib.optional (cfg.domainSocket == defaultSock) "0750";
-            StateDirectory = "dspam";
-            StateDirectoryMode = "0750";
-            LogsDirectory = "dspam";
-            LogsDirectoryMode = "0750";
-            # DSPAM segfaults on just about every error
-            Restart = "on-abort";
-            RestartSec = "1s";
-          };
-        };
-      }
-
-      (lib.mkIf (cfg.maintenanceInterval != null) {
-        systemd.timers.dspam-maintenance = {
-          description = "Timer for dspam maintenance script";
-          wantedBy = [ "timers.target" ];
-          timerConfig = {
-            OnCalendar = cfg.maintenanceInterval;
-            Unit = "dspam-maintenance.service";
-          };
-        };
-
-        systemd.services.dspam-maintenance = {
-          description = "dspam maintenance script";
-          restartTriggers = [ cfgfile ];
-
-          serviceConfig = {
-            ExecStart = "${dspam}/bin/dspam_maintenance --verbose";
-            Type = "oneshot";
-            User = cfg.user;
-            Group = cfg.group;
-          };
-        };
-      })
-    ]
-  );
+  imports = [
+    (lib.mkRemovedOptionModule [ "services" "dspam" ] ''
+      The DSPAM project is no longer maintained upstream. Use another maintained
+      spam filter instead.
+    '')
+  ];
 }
diff --git a/pkgs/by-name/ds/dspam/mariadb.patch b/pkgs/by-name/ds/dspam/mariadb.patch
deleted file mode 100644
index 5f3d8277d943..000000000000
--- a/pkgs/by-name/ds/dspam/mariadb.patch
+++ /dev/null
@@ -1,42 +0,0 @@
-diff -ur dspam-3.10.2.orig/configure dspam-3.10.2/configure
---- dspam-3.10.2.orig/configure	2012-04-24 02:53:49.000000000 +0900
-+++ dspam-3.10.2/configure	2019-05-24 01:59:06.557890494 +0900
-@@ -13280,7 +13280,7 @@
-     #include <mysql.h>
-     #include <mysqld_error.h>
-     #include <errmsg.h>
--    #if defined(PROTOCOL_VERSION) && defined(ER_LOCK_DEADLOCK) && defined(ER_LOCK_WAIT_TIMEOUT) && defined(ER_LOCK_OR_ACTIVE_TRANSACTION) && defined(CR_ERROR_FIRST)
-+    #if defined(PROTOCOL_VERSION) && defined(ER_LOCK_DEADLOCK) && defined(ER_LOCK_WAIT_TIMEOUT) && defined(ER_LOCK_OR_ACTIVE_TRANSACTION) && defined(CR_MIN_ERROR)
-     /* Success */
-     #else
-     #error Unsupported version of MySQL
-@@ -13293,7 +13293,7 @@
- 
-                 { { $as_echo "$as_me:${as_lineno-$LINENO}: error: in \`$ac_pwd':" >&5
- $as_echo "$as_me: error: in \`$ac_pwd':" >&2;}
--as_fn_error $? "Unsupported version of MySQL (no PROTOCOL_VERSION or ER_LOCK_DEADLOCK or ER_LOCK_WAIT_TIMEOUT or ER_LOCK_OR_ACTIVE_TRANSACTION or CR_ERROR_FIRST defined)
-+as_fn_error $? "Unsupported version of MySQL (no PROTOCOL_VERSION or ER_LOCK_DEADLOCK or ER_LOCK_WAIT_TIMEOUT or ER_LOCK_OR_ACTIVE_TRANSACTION or CR_MIN_ERROR defined)
- See \`config.log' for more details" "$LINENO" 5; }
-                 mysql_headers_success=no
- 
-diff -ur dspam-3.10.2.orig/m4/mysql_drv.m4 dspam-3.10.2/m4/mysql_drv.m4
---- dspam-3.10.2.orig/m4/mysql_drv.m4	2011-08-17 07:38:30.000000000 +0900
-+++ dspam-3.10.2/m4/mysql_drv.m4	2019-05-24 02:00:08.301217506 +0900
-@@ -80,7 +80,7 @@
-     #include <mysql.h>
-     #include <mysqld_error.h>
-     #include <errmsg.h>
--    #if defined(PROTOCOL_VERSION) && defined(ER_LOCK_DEADLOCK) && defined(ER_LOCK_WAIT_TIMEOUT) && defined(ER_LOCK_OR_ACTIVE_TRANSACTION) && defined(CR_ERROR_FIRST)
-+    #if defined(PROTOCOL_VERSION) && defined(ER_LOCK_DEADLOCK) && defined(ER_LOCK_WAIT_TIMEOUT) && defined(ER_LOCK_OR_ACTIVE_TRANSACTION) && defined(CR_MIN_ERROR)
-     /* Success */
-     #else
-     #error Unsupported version of MySQL 
-@@ -88,7 +88,7 @@
-             ]])],
-             [],
-             [
--                AC_MSG_FAILURE([Unsupported version of MySQL (no PROTOCOL_VERSION or ER_LOCK_DEADLOCK or ER_LOCK_WAIT_TIMEOUT or ER_LOCK_OR_ACTIVE_TRANSACTION or CR_ERROR_FIRST defined)])
-+                AC_MSG_FAILURE([Unsupported version of MySQL (no PROTOCOL_VERSION or ER_LOCK_DEADLOCK or ER_LOCK_WAIT_TIMEOUT or ER_LOCK_OR_ACTIVE_TRANSACTION or CR_MIN_ERROR defined)])
-                 mysql_headers_success=no
-             ])
- fi
diff --git a/pkgs/by-name/ds/dspam/package.nix b/pkgs/by-name/ds/dspam/package.nix
deleted file mode 100644
index f2df8f853ec7..000000000000
--- a/pkgs/by-name/ds/dspam/package.nix
+++ /dev/null
@@ -1,154 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  makeWrapper,
-  gawk,
-  gnused,
-  gnugrep,
-  coreutils,
-  which,
-  perlPackages,
-  withMySQL ? false,
-  zlib,
-  mariadb-connector-c,
-  withPgSQL ? false,
-  libpq,
-  withSQLite ? false,
-  sqlite,
-  withDB ? false,
-  db,
-}:
-
-let
-  drivers = lib.concatStringsSep "," (
-    [ "hash_drv" ]
-    ++ lib.optional withMySQL "mysql_drv"
-    ++ lib.optional withPgSQL "pgsql_drv"
-    ++ lib.optional withSQLite "sqlite3_drv"
-    ++ lib.optional withDB "libdb4_drv"
-  );
-  maintenancePath = lib.makeBinPath [
-    gawk
-    gnused
-    gnugrep
-    coreutils
-    which
-  ];
-
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "dspam";
-  version = "3.10.2";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/dspam/dspam/dspam-${finalAttrs.version}/dspam-${finalAttrs.version}.tar.gz";
-    sha256 = "1acklnxn1wvc7abn31l3qdj8q6k13s51k5gv86vka7q20jb5cxmf";
-  };
-  patches = [
-    # https://gist.github.com/WhiteAnthrax/613136c76882e0ead3cb3bdad6b3d551
-    ./mariadb.patch
-  ];
-
-  buildInputs = [
-    perlPackages.perl
-  ]
-  ++ lib.optionals withMySQL [
-    zlib
-    mariadb-connector-c.out
-  ]
-  ++ lib.optional withPgSQL libpq
-  ++ lib.optional withSQLite sqlite
-  ++ lib.optional withDB db;
-  nativeBuildInputs = [
-    libpq.pg_config
-    makeWrapper
-  ];
-  # patch out libmysql >= 5 check, since mariadb-connector is at 3.x
-  postPatch = ''
-    sed -i 's/atoi(m) >= 5/1/g' configure m4/mysql_drv.m4
-  '';
-
-  configureFlags = [
-    "--with-storage-driver=${drivers}"
-    "--sysconfdir=/etc/dspam"
-    "--localstatedir=/var"
-    "--with-dspam-home=/var/lib/dspam"
-    "--with-logdir=/var/log/dspam"
-    "--with-logfile=/var/log/dspam/dspam.log"
-
-    "--enable-daemon"
-    "--enable-clamav"
-    "--enable-syslog"
-    "--enable-large-scale"
-    "--enable-virtual-users"
-    "--enable-split-configuration"
-    "--enable-preferences-extension"
-    "--enable-long-usernames"
-    "--enable-external-lookup"
-  ]
-  ++ lib.optionals withMySQL [
-    "--with-mysql-includes=${mariadb-connector-c.dev}/include/mysql"
-    "--with-mysql-libraries=${mariadb-connector-c.out}/lib/mysql"
-  ];
-
-  # Workaround build failure on -fno-common toolchains like upstream
-  # gcc-10. Otherwise build fails as:
-  #   ld: .libs/hash_drv.o:/build/dspam-3.10.2/src/util.h:96: multiple definition of `verified_user';
-  #     .libs/libdspam.o:/build/dspam-3.10.2/src/util.h:96: first defined here
-  env.NIX_CFLAGS_COMPILE = "-fcommon";
-
-  # Lots of things are hardwired to paths like sysconfdir. That's why we install with both "prefix" and "DESTDIR"
-  # and fix directory structure manually after that.
-  installFlags = [ "DESTDIR=$(out)" ];
-
-  postInstall = ''
-    cp -r $out/$out/* $out
-    rm -rf $out/$(echo "$out" | cut -d "/" -f2)
-    rm -rf $out/var
-
-    wrapProgram $out/bin/dspam_notify \
-      --set PERL5LIB "${perlPackages.makePerlPath [ perlPackages.libnet ]}"
-
-    # Install SQL scripts
-    mkdir -p $out/share/dspam/sql
-    # MySQL
-    cp src/tools.mysql_drv/mysql_*.sql $out/share/dspam/sql
-    for i in src/tools.mysql_drv/{purge*.sql,virtual*.sql}; do
-      cp "$i" $out/share/dspam/sql/mysql_$(basename "$i")
-    done
-    # PostgreSQL
-    cp src/tools.pgsql_drv/pgsql_*.sql $out/share/dspam/sql
-    for i in src/tools.pgsql_drv/{purge*.sql,virtual*.sql}; do
-      cp "$i" $out/share/dspam/sql/pgsql_$(basename "$i")
-    done
-    # SQLite
-    for i in src/tools.sqlite_drv/purge*.sql; do
-      cp "$i" $out/share/dspam/sql/sqlite_$(basename "$i")
-    done
-
-    # Install maintenance script
-    install -Dm755 contrib/dspam_maintenance/dspam_maintenance.sh $out/bin/dspam_maintenance
-    sed -i \
-      -e "2iexport PATH=$out/bin:${maintenancePath}:\$PATH" \
-      -e 's,/usr/[a-z0-9/]*,,g' \
-      -e 's,^DSPAM_CONFIGDIR=.*,DSPAM_CONFIGDIR=/etc/dspam,' \
-      -e "s,^DSPAM_HOMEDIR=.*,DSPAM_HOMEDIR=/var/lib/dspam," \
-      -e "s,^DSPAM_PURGE_SCRIPT_DIR=.*,DSPAM_PURGE_SCRIPT_DIR=$out/share/dspam/sql," \
-      -e "s,^DSPAM_BIN_DIR=.*,DSPAM_BIN_DIR=$out/bin," \
-      -e "s,^MYSQL_BIN_DIR=.*,MYSQL_BIN_DIR=/run/current-system/sw/bin," \
-      -e "s,^PGSQL_BIN_DIR=.*,PGSQL_BIN_DIR=/run/current-system/sw/bin," \
-      -e "s,^SQLITE_BIN_DIR=.*,SQLITE_BIN_DIR=/run/current-system/sw/bin," \
-      -e "s,^SQLITE3_BIN_DIR=.*,SQLITE3_BIN_DIR=/run/current-system/sw/bin," \
-      -e 's,^DSPAM_CRON_LOCKFILE=.*,DSPAM_CRON_LOCKFILE=/run/dspam/dspam_maintenance.pid,' \
-      $out/bin/dspam_maintenance
-  '';
-
-  meta = {
-    homepage = "https://dspam.sourceforge.net/";
-    description = "Community Driven Antispam Filter";
-    license = lib.licenses.agpl3Plus;
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7a7ea3ccf2ae..3220ed1ac166 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -775,6 +775,7 @@ mapAliases {
   drone-runner-exec = throw "'drone-runner-exec' has been removed as it was deprecated and archived upstream."; # Added 2026-07-20
   dsd = throw "dsd has been removed, as it was broken and lack of upstream maintenance"; # Added 2025-08-25
   dsearch = warnAlias "'dsearch' has been renamed to 'dux-search'" dux-search; # Added 2026-10-20
+  dspam = throw "'dspam' has been removed because upstream development ceased and the project has no active maintainer; consider another maintained spam filter."; # Added 2026-11-13
   dtv-scan-tables_linuxtv = throw "'dtv-scan-tables_linuxtv' has been renamed to/replaced by 'dtv-scan-tables'"; # Converted to throw 2025-10-27
   dtv-scan-tables_tvheadend = throw "'dtv-scan-tables_tvheadend' has been renamed to/replaced by 'dtv-scan-tables'"; # Converted to throw 2025-10-27
   du-dust = throw "'du-dust' has been renamed to/replaced by 'dust'"; # Converted to throw 2025-10-27
