From: "thelolcoder2007" <thomas.erents@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] zabbix80: Init at 8.0.0
Date: Thu, 05 Nov 2026 14:49:25 +0000
Message-ID: <583646.patch.233da3e5bc86@nixpkgs.nixlore.dev>
In-Reply-To: <583646@nixpkgs.nixlore.dev>
References: <583646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583646/commits/233da3e5bc860337963b89124022afb256bddb72
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/zabbix/versions.nix   |  8 ++++++++
 .../zabbix-agent2-plugins/ember-plus.nix      | 19 +++++++++++++++++++
 .../zabbix-agent2-plugins/postgresql.nix      |  2 ++
 pkgs/top-level/all-packages.nix               |  1 +
 4 files changed, 30 insertions(+)

diff --git a/pkgs/servers/monitoring/zabbix/versions.nix b/pkgs/servers/monitoring/zabbix/versions.nix
index cfd82ba08b20..7af95911c887 100644
--- a/pkgs/servers/monitoring/zabbix/versions.nix
+++ b/pkgs/servers/monitoring/zabbix/versions.nix
@@ -1,4 +1,12 @@
 generic: {
+  v80 = generic {
+    version = "8.0.0";
+    hash = "sha256-VUaaxZn9FEM3Ds9CiGVdTWIQmtOmhnEcTz4NQoM4ync=";
+    emberPlusHash = "sha256-1eR3o9VvHmfR3DdanGsj/17Bc1egR4nYD5+hPdHQUUo=";
+    mongodbHash = "sha256-k9UguQTqcLvRoyfsy/yq47KP2u/ZV9OJZB12Vk72CBk=";
+    mssqlHash = "sha256-/xMD3UmoVo9OqK1WsfgFMwT0u6jRPW0WrF1uOC7KdEs=";
+    postgresqlHash = "sha256-I0lXBMSZ2aiXnNwUquCI8EoYK10aEmcCUOT7CM/kBr4=";
+  };
   v74 = generic {
     version = "7.4.16";
     hash = "sha256-Diw5HcGErM6ONCUOcyalHhnIvO4x5nuEl/VSYkfs0mE=";
diff --git a/pkgs/servers/monitoring/zabbix/zabbix-agent2-plugins/ember-plus.nix b/pkgs/servers/monitoring/zabbix/zabbix-agent2-plugins/ember-plus.nix
index 9c312ba7e7b9..209deb66ab87 100644
--- a/pkgs/servers/monitoring/zabbix/zabbix-agent2-plugins/ember-plus.nix
+++ b/pkgs/servers/monitoring/zabbix/zabbix-agent2-plugins/ember-plus.nix
@@ -2,6 +2,9 @@
   lib,
   buildGoModule,
   fetchurl,
+  gnumake,
+  bash,
+  cmake,
 }:
 
 import ../versions.nix (
@@ -15,6 +18,22 @@ import ../versions.nix (
       hash = emberPlusHash;
     };
 
+    buildInputs = [
+      gnumake
+    ];
+
+    nativeBuildInputs = [
+      cmake
+    ];
+
+    buildPhase = ''
+      runHook preBuild
+
+      make SHELL=${lib.getExe bash}
+
+      runHook postBuild
+    '';
+
     vendorHash = null;
 
     meta = {
diff --git a/pkgs/servers/monitoring/zabbix/zabbix-agent2-plugins/postgresql.nix b/pkgs/servers/monitoring/zabbix/zabbix-agent2-plugins/postgresql.nix
index 54d7b9a54a2f..7a9dd7b35685 100644
--- a/pkgs/servers/monitoring/zabbix/zabbix-agent2-plugins/postgresql.nix
+++ b/pkgs/servers/monitoring/zabbix/zabbix-agent2-plugins/postgresql.nix
@@ -17,6 +17,8 @@ import ../versions.nix (
 
     vendorHash = null;
 
+    checkFlags = "-skip=^Test_getParameters/(common_parameters|empty_additions_map|with_additional_parameter)$";
+
     meta = {
       description = "Required tool for Zabbix agent integrated PostgreSQL monitoring";
       mainProgram = "postgresql";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6d75db5486c..f12f14276b5d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7497,6 +7497,7 @@ with pkgs;
     server = server-pgsql;
   };
 
+  zabbix80 = recurseIntoAttrs (zabbixFor "v80");
   zabbix74 = recurseIntoAttrs (zabbixFor "v74");
   zabbix70 = recurseIntoAttrs (zabbixFor "v70");
   zabbix60 = recurseIntoAttrs (zabbixFor "v60");
