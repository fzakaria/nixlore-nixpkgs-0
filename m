From: "Daniel L. Wang" <danielw@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/38] clickhouse-jdbc: init at 0.6.0, liquibase-clickhouse: init at 0.7.3
Date: Wed, 06 May 2026 22:22:34 +0000
Message-ID: <517462.patch.4442937b3529@nixpkgs.nixlore.dev>
In-Reply-To: <517462@nixpkgs.nixlore.dev>
References: <517462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517462/commits/4442937b3529e070342a93c5858fdfd8d293c11d
X-GitHub-Login: riz0id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduces clickhouse-jdbc, liquibase-clickhouse Java modules.
Uses liquibase-clickhouse local version to avoid use of obsolete clickhouse-jdbc
Make clickhouse users.xml configurable
Use `shaded` uberjar for liquibase-clickhouse to avoid managing transitive dependencies.
---
 .../modules/services/databases/clickhouse.nix | 14 +++++++--
 pkgs/by-name/cl/clickhouse-jdbc/package.nix   | 28 +++++++++++++++++
 .../li/liquibase-clickhouse/package.nix       | 30 +++++++++++++++++++
 pkgs/by-name/li/liquibase/package.nix         |  6 +++-
 4 files changed, 75 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/cl/clickhouse-jdbc/package.nix
 create mode 100644 pkgs/by-name/li/liquibase-clickhouse/package.nix

diff --git a/nixos/modules/services/databases/clickhouse.nix b/nixos/modules/services/databases/clickhouse.nix
index de9371de513a..85425c4eccf2 100644
--- a/nixos/modules/services/databases/clickhouse.nix
+++ b/nixos/modules/services/databases/clickhouse.nix
@@ -104,6 +104,14 @@ in
         description = "Additional raw XML configuration for ClickHouse server.";
       };
 
+      usersXml = lib.mkOption {
+        type = lib.types.path;
+        description = ''
+          ClickHouse server users.xml override for
+          declaring user access permissions and privileges
+        '';
+      };
+
     };
 
   };
@@ -112,6 +120,8 @@ in
 
   config = lib.mkIf cfg.enable {
 
+    services.clickhouse.usersXml = lib.mkDefault (cfg.package + "/etc/clickhouse-server/users.xml");
+
     users.users.clickhouse = {
       name = "clickhouse";
       uid = config.ids.uids.clickhouse;
@@ -145,11 +155,11 @@ in
 
     environment.etc = {
       "clickhouse-server/config.xml" = {
-        source = "${cfg.package}/etc/clickhouse-server/config.xml";
+        source = cfg.package + "/etc/clickhouse-server/config.xml";
       };
 
       "clickhouse-server/users.xml" = {
-        source = "${cfg.package}/etc/clickhouse-server/users.xml";
+        source = cfg.usersXml;
       };
 
       "clickhouse-server/config.d/100-nixos-module-config.yaml" = lib.mkIf (cfg.serverConfig != { }) {
diff --git a/pkgs/by-name/cl/clickhouse-jdbc/package.nix b/pkgs/by-name/cl/clickhouse-jdbc/package.nix
new file mode 100644
index 000000000000..85fceb43d4b1
--- /dev/null
+++ b/pkgs/by-name/cl/clickhouse-jdbc/package.nix
@@ -0,0 +1,28 @@
+{ lib, stdenv, fetchMavenArtifact }:
+
+stdenv.mkDerivation rec {
+  pname = "clickhouse-jdbc";
+  version = "0.6.0";
+
+  src = fetchMavenArtifact {
+    artifactId = "clickhouse-jdbc";
+    groupId = "com.clickhouse";
+    classifier = "all";
+    sha256 = "sha256-WlNvgX1jwBIMsJOltVkXrvUPHv2hlfg6CaT5gSiFbZw=";
+    inherit version;
+  };
+
+  ## Use the `-all` jar to avoid having to fetch clickhouse-client (and perhaps other jars) as transitive dependencies.
+  installPhase = ''
+    runHook preInstall
+    install -m444 -D $src/share/java/clickhouse-jdbc-${version}-all.jar $out/share/java/clickhouse-jdbc-all.jar
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/ClickHouse/clickhouse-java/tree/main/clickhouse-jdbc";
+    description = "JDBC driver for ClickHouse allowing Java programs to connect to a ClickHouse database";
+    license = licenses.asl20;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/li/liquibase-clickhouse/package.nix b/pkgs/by-name/li/liquibase-clickhouse/package.nix
new file mode 100644
index 000000000000..c4dca63a5218
--- /dev/null
+++ b/pkgs/by-name/li/liquibase-clickhouse/package.nix
@@ -0,0 +1,30 @@
+{ lib, stdenv, fetchMavenArtifact }:
+
+stdenv.mkDerivation rec {
+  pname = "liquibase-clickhouse";
+  version = "0.7.3-awake1";
+
+  src = fetchMavenArtifact {
+    artifactId = "liquibase-clickhouse";
+    groupId = "com.mediarithmics";
+    sha256 = "sha256-4zZjWmW2fejsX4Av/ZOfcFhDKCwJyRVM7qScvxR58CU=";
+    classifier = "shaded";
+    repos = [
+      "https://artifactory.infra.corp.arista.io/artifactory/awake-ndr-third-party-patched/"
+    ];
+    inherit version;
+  };
+
+  installPhase = ''
+    runHook preInstall
+    install -m444 -D $src/share/java/*liquibase-clickhouse-${version}-shaded.jar $out/share/java/liquibase-clickhouse.jar
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/MEDIARITHMICS/liquibase-clickhouse";
+    description = "ClickHouse driver for Liquibase";
+    license = licenses.asl20;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/li/liquibase/package.nix b/pkgs/by-name/li/liquibase/package.nix
index 480f9e53494c..22c656951032 100644
--- a/pkgs/by-name/li/liquibase/package.nix
+++ b/pkgs/by-name/li/liquibase/package.nix
@@ -12,6 +12,9 @@
   redshiftSupport ? true,
   redshift_jdbc,
   liquibase_redshift_extension,
+  clickhouseSupport ? true,
+  liquibase-clickhouse,
+  clickhouse-jdbc,
 }:
 
 let
@@ -21,7 +24,8 @@ let
     ++ lib.optionals redshiftSupport [
       redshift_jdbc
       liquibase_redshift_extension
-    ];
+    ]
+    ++ lib.optionals clickhouseSupport [liquibase-clickhouse clickhouse-jdbc];
 in
 
 stdenv.mkDerivation (finalAttrs: {
