From: "henning phan" <henning.phan@devies.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zookeeper: replace outdated log4j with logback.xml
Date: Sat, 16 Aug 2025 20:10:32 +0000
Message-ID: <434309.patch.ebb095396d4a@nixpkgs.nixlore.dev>
In-Reply-To: <434309@nixpkgs.nixlore.dev>
References: <434309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434309/commits/ebb095396d4ade9589e33ce90a03d3c963819272
X-GitHub-Login: henningphan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since some versions back zookeeper replaced log4j with logback.xml

See issue https://issues.apache.org/jira/browse/ZOOKEEPER-4427
See commit https://github.com/apache/zookeeper/commit/85551f9be5b054fa4aee0636597b12bda2ecb2e8
---
 .../manual/release-notes/rl-2511.section.md   |  2 +-
 nixos/modules/services/misc/zookeeper.nix     | 29 ++++++++++++++-----
 2 files changed, 22 insertions(+), 9 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index db028db407e9..71e91dfc5925 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -112,7 +112,7 @@
 - The `zigbee2mqtt` package was updated to version 2.x, which contains breaking changes. See the [discussion](https://github.com/Koenkk/zigbee2mqtt/discussions/24198) for further information.
 
 - []{#sec-release-25.11-incompatibilities-sourcehut-removed} The `services.sourcehut` module and corresponding `sourcehut` packages were removed due to being broken and unmaintained.
-
+- The zookeeper project changed their logging tool to logback, therefore `services.zookeeper.logging` option has been updated to expect a logback compatible string.
 - The `dovecot` systemd service was renamed from `dovecot2` to `dovecot`. The former is now just an alias. Update any overrides on the systemd unit to the new name.
 
 - `Prosody` has been updated to major release 13 which removed some obsoleted modules and brought a couple of major and breaking changes:
diff --git a/nixos/modules/services/misc/zookeeper.nix b/nixos/modules/services/misc/zookeeper.nix
index 498eab040f26..fd14f3a9ad94 100644
--- a/nixos/modules/services/misc/zookeeper.nix
+++ b/nixos/modules/services/misc/zookeeper.nix
@@ -19,7 +19,7 @@ let
     name = "zookeeper-conf";
     paths = [
       (pkgs.writeTextDir "zoo.cfg" zookeeperConfig)
-      (pkgs.writeTextDir "log4j.properties" cfg.logging)
+      (pkgs.writeTextDir "logback.xml" cfg.logging)
     ];
   };
 
@@ -71,14 +71,27 @@ in
     };
 
     logging = lib.mkOption {
-      description = "Zookeeper logging configuration.";
+      description = "Zookeeper logging configuration, logback.xml.";
       default = ''
-        zookeeper.root.logger=INFO, CONSOLE
-        log4j.rootLogger=INFO, CONSOLE
-        log4j.logger.org.apache.zookeeper.audit.Log4jAuditLogger=INFO, CONSOLE
-        log4j.appender.CONSOLE=org.apache.log4j.ConsoleAppender
-        log4j.appender.CONSOLE.layout=org.apache.log4j.PatternLayout
-        log4j.appender.CONSOLE.layout.ConversionPattern=[myid:%X{myid}] - %-5p [%t:%C{1}@%L] - %m%n
+        <configuration>
+          <property name="zookeeper.console.threshold" value="INFO" />
+          <property name="zookeeper.log.dir" value="." />
+          <property name="zookeeper.log.file" value="zookeeper.log" />
+          <property name="zookeeper.log.threshold" value="INFO" />
+          <property name="zookeeper.log.maxfilesize" value="256MB" />
+          <property name="zookeeper.log.maxbackupindex" value="20" />
+          <appender name="CONSOLE" class="ch.qos.logback.core.ConsoleAppender">
+            <encoder>
+              <pattern>%d{ISO8601} [myid:%X{myid}] - %-5p [%t:%C{1}@%L] - %m%n</pattern>
+            </encoder>
+            <filter class="ch.qos.logback.classic.filter.ThresholdFilter">
+              <level>''${zookeeper.console.threshold}</level>
+            </filter>
+          </appender>
+          <root level="INFO">
+            <appender-ref ref="CONSOLE" />
+          </root>
+        </configuration>
       '';
       type = lib.types.lines;
     };
