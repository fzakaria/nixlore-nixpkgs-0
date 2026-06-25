From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: remove azahi from maintainers
Date: Thu, 25 Jun 2026 23:42:03 +0000
Message-ID: <535428.patch.900dfaee6f48@nixpkgs.nixlore.dev>
In-Reply-To: <535428@nixpkgs.nixlore.dev>
References: <535428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535428/commits/900dfaee6f4817df032f2dafdbeb61c30aba61a5
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/endlessh-go.nix               | 2 +-
 nixos/tests/endlessh-go.nix                                   | 2 +-
 pkgs/by-name/en/endlessh-go/package.nix                       | 2 +-
 pkgs/by-name/gr/grc/package.nix                               | 1 -
 pkgs/by-name/gz/gzdoom/package.nix                            | 1 -
 pkgs/by-name/op/openspades/package.nix                        | 4 +---
 pkgs/by-name/qz/qzdl/package.nix                              | 2 +-
 pkgs/by-name/we/webhook/package.nix                           | 2 +-
 pkgs/by-name/zm/zmusic/package.nix                            | 1 -
 pkgs/development/python-modules/mdutils/default.nix           | 2 +-
 pkgs/servers/monitoring/grafana/plugins/redis-app/default.nix | 2 +-
 .../monitoring/grafana/plugins/redis-datasource/default.nix   | 2 +-
 .../monitoring/grafana/plugins/redis-explorer-app/default.nix | 2 +-
 13 files changed, 10 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/security/endlessh-go.nix b/nixos/modules/services/security/endlessh-go.nix
index 5c69d412a7d3..d1650654a62e 100644
--- a/nixos/modules/services/security/endlessh-go.nix
+++ b/nixos/modules/services/security/endlessh-go.nix
@@ -158,5 +158,5 @@ in
     networking.firewall.allowedTCPPorts = with cfg; lib.optionals openFirewall [ port ];
   };
 
-  meta.maintainers = with lib.maintainers; [ azahi ];
+  meta.maintainers = [ ];
 }
diff --git a/nixos/tests/endlessh-go.nix b/nixos/tests/endlessh-go.nix
index 892d54af6101..f897b563b976 100644
--- a/nixos/tests/endlessh-go.nix
+++ b/nixos/tests/endlessh-go.nix
@@ -1,7 +1,7 @@
 { lib, pkgs, ... }:
 {
   name = "endlessh-go";
-  meta.maintainers = with lib.maintainers; [ azahi ];
+  meta.maintainers = [ ];
 
   nodes = {
     server =
diff --git a/pkgs/by-name/en/endlessh-go/package.nix b/pkgs/by-name/en/endlessh-go/package.nix
index b47d1c946d3f..89b0647bc23c 100644
--- a/pkgs/by-name/en/endlessh-go/package.nix
+++ b/pkgs/by-name/en/endlessh-go/package.nix
@@ -34,7 +34,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/shizunge/endlessh-go";
     changelog = "https://github.com/shizunge/endlessh-go/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ azahi ];
+    maintainers = [ ];
     mainProgram = "endlessh-go";
   };
 })
diff --git a/pkgs/by-name/gr/grc/package.nix b/pkgs/by-name/gr/grc/package.nix
index 4ddd21ce51e3..f2b11e42f37b 100644
--- a/pkgs/by-name/gr/grc/package.nix
+++ b/pkgs/by-name/gr/grc/package.nix
@@ -53,7 +53,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     '';
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
-      azahi
       peterhoeg
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/gz/gzdoom/package.nix b/pkgs/by-name/gz/gzdoom/package.nix
index d91f7c34de20..0810619e2a17 100644
--- a/pkgs/by-name/gz/gzdoom/package.nix
+++ b/pkgs/by-name/gz/gzdoom/package.nix
@@ -120,7 +120,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     platforms = with lib.platforms; linux ++ darwin;
     maintainers = with lib.maintainers; [
-      azahi
       lassulus
       Gliczy
       r4v3n6101
diff --git a/pkgs/by-name/op/openspades/package.nix b/pkgs/by-name/op/openspades/package.nix
index 6eebb66c8429..e975a413f6dc 100644
--- a/pkgs/by-name/op/openspades/package.nix
+++ b/pkgs/by-name/op/openspades/package.nix
@@ -101,9 +101,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/yvt/openspades/";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [
-      azahi
-    ];
+    maintainers = [ ];
     # never built on aarch64-linux since first introduction in nixpkgs
     broken =
       stdenv.hostPlatform.isDarwin || (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
diff --git a/pkgs/by-name/qz/qzdl/package.nix b/pkgs/by-name/qz/qzdl/package.nix
index 19f979187856..2924aae29907 100644
--- a/pkgs/by-name/qz/qzdl/package.nix
+++ b/pkgs/by-name/qz/qzdl/package.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation {
     homepage = "https://zdl.vectec.net";
     license = lib.licenses.gpl3Only;
     inherit (libsForQt5.qtbase.meta) platforms;
-    maintainers = [ lib.maintainers.azahi ];
+    maintainers = [ ];
     mainProgram = "zdl";
   };
 }
diff --git a/pkgs/by-name/we/webhook/package.nix b/pkgs/by-name/we/webhook/package.nix
index f8b24e7b845e..c20b8edbee30 100644
--- a/pkgs/by-name/we/webhook/package.nix
+++ b/pkgs/by-name/we/webhook/package.nix
@@ -29,6 +29,6 @@ buildGoModule (finalAttrs: {
     mainProgram = "webhook";
     homepage = "https://github.com/adnanh/webhook";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ azahi ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/zm/zmusic/package.nix b/pkgs/by-name/zm/zmusic/package.nix
index 41106fe84bee..b4f22115853f 100644
--- a/pkgs/by-name/zm/zmusic/package.nix
+++ b/pkgs/by-name/zm/zmusic/package.nix
@@ -62,7 +62,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
-      azahi
       lassulus
       Gliczy
       r4v3n6101
diff --git a/pkgs/development/python-modules/mdutils/default.nix b/pkgs/development/python-modules/mdutils/default.nix
index 3981a44965c4..a6841c4747a9 100644
--- a/pkgs/development/python-modules/mdutils/default.nix
+++ b/pkgs/development/python-modules/mdutils/default.nix
@@ -35,6 +35,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/didix21/mdutils";
     changelog = "https://github.com/didix21/mdutils/releases/tag/${src.tag}";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.azahi ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/redis-app/default.nix b/pkgs/servers/monitoring/grafana/plugins/redis-app/default.nix
index a1ee1ef8017c..29f5f5f0ff26 100644
--- a/pkgs/servers/monitoring/grafana/plugins/redis-app/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/redis-app/default.nix
@@ -7,7 +7,7 @@ grafanaPlugin {
   meta = {
     description = "Redis Application plugin for Grafana";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ azahi ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/redis-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/redis-datasource/default.nix
index 88a2da5326ae..306c047c93eb 100644
--- a/pkgs/servers/monitoring/grafana/plugins/redis-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/redis-datasource/default.nix
@@ -7,7 +7,7 @@ grafanaPlugin {
   meta = {
     description = "Redis Data Source for Grafana";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ azahi ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/redis-explorer-app/default.nix b/pkgs/servers/monitoring/grafana/plugins/redis-explorer-app/default.nix
index 57b89adf01eb..d0ad156f4e66 100644
--- a/pkgs/servers/monitoring/grafana/plugins/redis-explorer-app/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/redis-explorer-app/default.nix
@@ -7,7 +7,7 @@ grafanaPlugin {
   meta = {
     description = "Redis Explorer plugin for Grafana";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ azahi ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 }
