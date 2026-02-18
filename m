From: "Manuel Stahl" <thymythos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/xwiki: init module
Date: Wed, 18 Feb 2026 23:32:39 +0000
Message-ID: <491912.patch.7396644aee51@nixpkgs.nixlore.dev>
In-Reply-To: <491912@nixpkgs.nixlore.dev>
References: <491912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491912/commits/7396644aee51fbeb17b699966a639d0f51fec447
X-GitHub-Login: ThyMYthOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix             |   1 +
 nixos/modules/services/web-apps/xwiki.nix | 141 ++++++++++++++++++++++
 nixos/tests/all-tests.nix                 |   1 +
 nixos/tests/xwiki.nix                     |  51 ++++++++
 4 files changed, 194 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/xwiki.nix
 create mode 100644 nixos/tests/xwiki.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index fb2e7e186093..d581640f9515 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1787,6 +1787,7 @@
   ./services/web-apps/windmill.nix
   ./services/web-apps/wordpress.nix
   ./services/web-apps/writefreely.nix
+  ./services/web-apps/xwiki.nix
   ./services/web-apps/your_spotify.nix
   ./services/web-apps/youtrack.nix
   ./services/web-apps/zabbix.nix
diff --git a/nixos/modules/services/web-apps/xwiki.nix b/nixos/modules/services/web-apps/xwiki.nix
new file mode 100644
index 000000000000..da2d164e5f77
--- /dev/null
+++ b/nixos/modules/services/web-apps/xwiki.nix
@@ -0,0 +1,141 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.xwiki;
+  db = cfg.database;
+  webappDir = if cfg.rootWebapp then "ROOT" else "xwiki";
+  webappPath = if cfg.rootWebapp then "/" else "/xwiki";
+
+  tomcatContextXml = pkgs.writeText "${webappDir}.xml" ''
+    <Context>
+      <Resources cacheMaxSize="262144" cacheObjectMaxSize="1024" />
+    </Context>
+  '';
+
+  hibernateCfg = pkgs.writeText "xwiki-hibernate.cfg.xml" ''
+    <?xml version="1.0" encoding="UTF-8"?>
+    <!DOCTYPE hibernate-configuration PUBLIC
+      "-//Hibernate/Hibernate Configuration DTD//EN"
+      "http://www.hibernate.org/dtd/hibernate-configuration-3.0.dtd">
+    <hibernate-configuration>
+      <session-factory>
+        <property name="show_sql">false</property>
+        <property name="use_outer_join">true</property>
+        <property name="jdbc.use_scrollable_resultset">false</property>
+        <property name="dbcp.defaultAutoCommit">false</property>
+        <property name="dbcp.maxTotal">50</property>
+        <property name="dbcp.maxIdle">5</property>
+        <property name="dbcp.maxWaitMillis">30000</property>
+        <property name="connection.provider_class">com.xpn.xwiki.store.DBCPConnectionProvider</property>
+
+        <property name="connection.url">jdbc:hsqldb:file:${cfg.stateDir}/database/${db.name}_db;shutdown=true</property>
+        <property name="connection.username">sa</property>
+        <property name="connection.password"></property>
+        <property name="connection.driver_class">org.hsqldb.jdbcDriver</property>
+
+        <property name="hibernate.connection.charSet">UTF-8</property>
+        <property name="hibernate.connection.useUnicode">true</property>
+        <property name="hibernate.connection.characterEncoding">utf8</property>
+
+        <mapping resource="xwiki.hbm.xml"/>
+        <mapping resource="feeds.hbm.xml"/>
+        <mapping resource="instance.hbm.xml"/>
+        <mapping resource="notification-filter-preferences.hbm.xml"/>
+        <mapping resource="mailsender.hbm.xml"/>
+      </session-factory>
+    </hibernate-configuration>
+  '';
+
+  configuredWebapps =
+    pkgs.runCommand "xwiki-webapps-${cfg.package.version}" { nativeBuildInputs = [ pkgs.unzip ]; }
+      ''
+        mkdir -p "$out"/webapps/${webappDir} "$out"/conf/Catalina/localhost
+        cd "$out"/webapps/${webappDir}
+        unzip -q ${cfg.package}/webapps/xwiki-${cfg.package.version}.war
+        cp ${hibernateCfg} WEB-INF/hibernate.cfg.xml
+        sed -i -E 's|^#? *environment\.permanentDirectory *=.*|environment.permanentDirectory=${cfg.stateDir}|' WEB-INF/xwiki.properties
+        sed -i -E 's|^#? *xwiki\.webapppath *=.*|xwiki.webapppath=${webappPath}|' WEB-INF/xwiki.cfg
+        ln -s ${tomcatContextXml} "$out"/conf/Catalina/localhost/${webappDir}.xml
+      '';
+in
+{
+  options.services.xwiki = {
+    enable = lib.mkEnableOption "XWiki Webapp (Tomcat)";
+
+    package = lib.mkPackageOption pkgs "xwiki" { };
+
+    enableWebserver = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = ''
+        Enable the XWiki web application in a Tomcat webserver.
+      '';
+    };
+
+    rootWebapp = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Install XWiki as Tomcat root web application (`/`) instead of `/xwiki`.
+      '';
+    };
+
+    stateDir = lib.mkOption {
+      type = lib.types.path;
+      default = "/var/lib/xwiki";
+      description = ''
+        Directory used for persistent XWiki data.
+        This directory is passed as `-Dxwiki.data.dir` to Tomcat.
+      '';
+    };
+
+    database = {
+      type = lib.mkOption {
+        type = lib.types.enum [ "hsqldb" ];
+        default = "hsqldb";
+        description = "Database engine to use.";
+      };
+
+      name = lib.mkOption {
+        type = lib.types.str;
+        default = "xwiki";
+        description = "Embedded HSQLDB database name.";
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.tomcat = lib.mkIf cfg.enableWebserver (
+      lib.mkMerge [
+        {
+          enable = true;
+          package = lib.mkDefault pkgs.tomcat10;
+          purifyOnStart = lib.mkDefault true;
+          webapps = lib.mkDefault (
+            (if cfg.rootWebapp then [ ] else [ config.services.tomcat.package.webapps ])
+            ++ [ configuredWebapps ]
+          );
+          javaOpts = lib.mkDefault [ "-Dxwiki.data.dir=${cfg.stateDir}" ];
+        }
+        {
+          commonLibs = lib.mkAfter [ "${pkgs.hsqldb}/lib/hsqldb.jar" ];
+        }
+      ]
+    );
+
+    systemd.tmpfiles.settings = lib.mkIf cfg.enableWebserver {
+      "10-xwiki" = {
+        "${cfg.stateDir}".d = {
+          mode = "0750";
+          user = config.services.tomcat.user;
+          group = config.services.tomcat.group;
+        };
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d7863112185c..d6e992d490f5 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1787,6 +1787,7 @@ in
   xscreensaver = runTest ./xscreensaver.nix;
   xss-lock = runTest ./xss-lock.nix;
   xterm = runTest ./xterm.nix;
+  xwiki = runTest ./xwiki.nix;
   xxh = runTest ./xxh.nix;
   yarr = runTest ./yarr.nix;
   ydotool = import ./ydotool.nix {
diff --git a/nixos/tests/xwiki.nix b/nixos/tests/xwiki.nix
new file mode 100644
index 000000000000..f249d935ff84
--- /dev/null
+++ b/nixos/tests/xwiki.nix
@@ -0,0 +1,51 @@
+{ pkgs, ... }:
+{
+  name = "xwiki";
+
+  nodes.machine = {
+    services.xwiki = {
+      enable = true;
+      rootWebapp = true;
+      database = {
+        type = "hsqldb";
+      };
+    };
+
+    services.tomcat.port = 8080;
+  };
+
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("tomcat.service")
+    machine.wait_for_open_port(8080)
+    print(machine.succeed("curl -sS --connect-timeout 5 --max-time 180 -D /tmp/xwiki-headers.txt -o /tmp/xwiki-body.html http://localhost:8080/ || true"))
+    print(machine.succeed("""
+      for i in $(seq 1 120); do
+        curl -sS --connect-timeout 5 --max-time 60 -D /tmp/xwiki-redirect-headers.txt -o /tmp/xwiki-redirect-body.html http://localhost:8080/bin/view/Main/ || true
+        code="$(awk 'toupper($1) ~ /^HTTP\\// { c=$2 } END { print c }' /tmp/xwiki-redirect-headers.txt)"
+        location="$(awk 'BEGIN { IGNORECASE = 1 } /^Location:/ { sub(/^Location:[[:space:]]*/, ""); print; exit }' /tmp/xwiki-redirect-headers.txt)"
+        echo "attempt=$i code=$code location=$location"
+        if [ "$code" != "202" ] || [ -n "$location" ]; then
+          break
+        fi
+        sleep 2
+      done
+      test "$code" != "202"
+    """))
+    print(machine.succeed("echo '==== headers ===='; cat /tmp/xwiki-headers.txt || true"))
+    print(machine.succeed("echo '==== body (full begin) ===='; cat /tmp/xwiki-body.html || true; echo '==== body (full end) ===='"))
+    print(machine.succeed("echo '==== redirect headers ===='; cat /tmp/xwiki-redirect-headers.txt || true"))
+    print(machine.succeed("echo '==== redirect body (full begin) ===='; cat /tmp/xwiki-redirect-body.html || true; echo '==== redirect body (full end) ===='"))
+    print(machine.succeed("ls -la /var/tomcat/logs"))
+    print(machine.succeed("""
+      for f in /var/tomcat/logs/*; do
+        [ -f "$f" ] || continue
+        echo "==== $f ===="
+        tail -n 200 "$f" || true
+      done
+    """))
+
+    machine.succeed("test -s /tmp/xwiki-headers.txt")
+    machine.succeed("test -s /tmp/xwiki-redirect-headers.txt")
+  '';
+}
