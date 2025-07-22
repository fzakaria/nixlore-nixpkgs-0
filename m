From: "Daniel L. Wang" <danielw@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/55] clickhouse_jdbc: init at 0.6.0, liquibase_clickhouse: init at 0.7.3
Date: Tue, 22 Jul 2025 00:26:24 +0000
Message-ID: <427277.patch.a787c34ab7d1@nixpkgs.nixlore.dev>
In-Reply-To: <427277@nixpkgs.nixlore.dev>
References: <427277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427277/commits/a787c34ab7d15951559492656ffda8da2fd8e08d
X-GitHub-Login: canberkkoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduces clickhouse-jdbc, liquibase-clickhouse Java modules.
Uses liquibase-clickhouse local version to avoid use of obsolete clickhouse-jdbc
Make clickhouse users.xml configurable
Use `shaded` uberjar for liquibase-clickhouse to avoid managing transitive dependencies.
---
 .../modules/services/databases/clickhouse.nix | 14 +++++++--
 pkgs/by-name/li/liquibase/package.nix         |  6 +++-
 .../java-modules/clickhouse_jdbc/default.nix  | 28 +++++++++++++++++
 .../liquibase_clickhouse/default.nix          | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++
 5 files changed, 79 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/java-modules/clickhouse_jdbc/default.nix
 create mode 100644 pkgs/development/java-modules/liquibase_clickhouse/default.nix

diff --git a/nixos/modules/services/databases/clickhouse.nix b/nixos/modules/services/databases/clickhouse.nix
index 18251d2e4d77..ac465a5928ea 100644
--- a/nixos/modules/services/databases/clickhouse.nix
+++ b/nixos/modules/services/databases/clickhouse.nix
@@ -19,6 +19,14 @@ in
 
       package = lib.mkPackageOption pkgs "clickhouse" { };
 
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
@@ -27,6 +35,8 @@ in
 
   config = lib.mkIf cfg.enable {
 
+    services.clickhouse.usersXml = lib.mkDefault (cfg.package + "/etc/clickhouse-server/users.xml");
+
     users.users.clickhouse = {
       name = "clickhouse";
       uid = config.ids.uids.clickhouse;
@@ -63,11 +73,11 @@ in
 
     environment.etc = {
       "clickhouse-server/config.xml" = {
-        source = "${cfg.package}/etc/clickhouse-server/config.xml";
+        source = cfg.package + "/etc/clickhouse-server/config.xml";
       };
 
       "clickhouse-server/users.xml" = {
-        source = "${cfg.package}/etc/clickhouse-server/users.xml";
+        source = cfg.usersXml;
       };
     };
 
diff --git a/pkgs/by-name/li/liquibase/package.nix b/pkgs/by-name/li/liquibase/package.nix
index 27425be07b20..351768bf3f08 100644
--- a/pkgs/by-name/li/liquibase/package.nix
+++ b/pkgs/by-name/li/liquibase/package.nix
@@ -12,6 +12,9 @@
   redshiftSupport ? true,
   redshift_jdbc,
   liquibase_redshift_extension,
+  clickhouseSupport ? true,
+  liquibase_clickhouse,
+  clickhouse_jdbc,
 }:
 
 let
@@ -21,7 +24,8 @@ let
     ++ lib.optionals redshiftSupport [
       redshift_jdbc
       liquibase_redshift_extension
-    ];
+    ]
+    ++ lib.optionals clickhouseSupport [liquibase_clickhouse clickhouse_jdbc];
 in
 
 stdenv.mkDerivation (finalAttrs: {
diff --git a/pkgs/development/java-modules/clickhouse_jdbc/default.nix b/pkgs/development/java-modules/clickhouse_jdbc/default.nix
new file mode 100644
index 000000000000..85fceb43d4b1
--- /dev/null
+++ b/pkgs/development/java-modules/clickhouse_jdbc/default.nix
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
diff --git a/pkgs/development/java-modules/liquibase_clickhouse/default.nix b/pkgs/development/java-modules/liquibase_clickhouse/default.nix
new file mode 100644
index 000000000000..c4dca63a5218
--- /dev/null
+++ b/pkgs/development/java-modules/liquibase_clickhouse/default.nix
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc70d2393a70..fca56a4d2353 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11952,6 +11952,10 @@ with pkgs;
 
   clickhouse-cli = with python3Packages; toPythonApplication clickhouse-cli;
 
+  clickhouse_jdbc = callPackage ../development/java-modules/clickhouse_jdbc { };
+
+  liquibase_clickhouse = callPackage ../development/java-modules/liquibase_clickhouse { };
+
   couchdb3 = callPackage ../servers/http/couchdb/3.nix { };
 
   dcnnt = python3Packages.callPackage ../servers/dcnnt { };
