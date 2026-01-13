From: "Peritia" <Peritia@peritia.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] chisel-client: fix formatting using treefmt
Date: Tue, 13 Jan 2026 14:56:20 +0000
Message-ID: <479710.patch.132de35e2181@nixpkgs.nixlore.dev>
In-Reply-To: <479710@nixpkgs.nixlore.dev>
References: <479710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479710/commits/132de35e2181623c1d3438c13a9834089e1f63e9
X-GitHub-Login: Peritia-System
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               | 10 ++++----
 .../services/networking/chisel-client.nix     | 25 +++++++++++--------
 2 files changed, 20 insertions(+), 15 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d8875348ee57..8986349c1fb4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20428,11 +20428,11 @@
     githubId = 617977;
   };
   peritia = {
-     name = "Peritia";
-     github = "Peritia-System";
-     githubId = 199906147;
-     email = "peritia@peritia.space";
-     matrix = "@peritia:matrix.org";
+    name = "Peritia";
+    github = "Peritia-System";
+    githubId = 199906147;
+    email = "peritia@peritia.space";
+    matrix = "@peritia:matrix.org";
   };
   perstark = {
     email = "perstark.se@gmail.com";
diff --git a/nixos/modules/services/networking/chisel-client.nix b/nixos/modules/services/networking/chisel-client.nix
index 432d519ac4fd..dc39ccf21d7e 100644
--- a/nixos/modules/services/networking/chisel-client.nix
+++ b/nixos/modules/services/networking/chisel-client.nix
@@ -3,9 +3,11 @@
   lib,
   pkgs,
   ...
-}: let
+}:
+let
   cfg = config.services.chisel-client;
-in {
+in
+{
   options.services.chisel-client = {
     enable = lib.mkEnableOption "Chisel tunnel client";
 
@@ -65,8 +67,11 @@ in {
 
     headers = lib.mkOption {
       type = lib.types.listOf lib.types.str;
-      default = [];
-      example = ["Foo: Bar" "Hello: World"];
+      default = [ ];
+      example = [
+        "Foo: Bar"
+        "Hello: World"
+      ];
       description = "Custom HTTP headers.";
     };
 
@@ -78,7 +83,7 @@ in {
 
     extraArgs = lib.mkOption {
       type = lib.types.listOf lib.types.str;
-      default = [];
+      default = [ ];
       description = "Additional raw command-line arguments.";
     };
   };
@@ -86,8 +91,8 @@ in {
   config = lib.mkIf cfg.enable {
     systemd.services.chisel-client = {
       description = "Chisel Tunnel Client";
-      wantedBy = ["network-online.target"];
-      after = ["network-online.target"];
+      wantedBy = [ "network-online.target" ];
+      after = [ "network-online.target" ];
 
       serviceConfig = {
         ExecStart =
@@ -98,9 +103,9 @@ in {
             ++ lib.optional (cfg.authfile != null) "--authfile ${cfg.authfile}"
             ++ lib.optional (cfg.keepalive != null) "--keepalive ${cfg.keepalive}"
             ++ lib.optional (cfg.proxy != null) "--proxy ${cfg.proxy}"
-            ++ lib.concatMap (h: ["--header ${h}"]) cfg.headers
+            ++ lib.concatMap (h: [ "--header ${h}" ]) cfg.headers
             ++ cfg.extraArgs
-            ++ [cfg.server]
+            ++ [ cfg.server ]
             ++ cfg.remotes
           );
 
@@ -137,5 +142,5 @@ in {
     };
   };
 
-  meta.maintainers = with lib.maintainers; [peritia];
+  meta.maintainers = with lib.maintainers; [ peritia ];
 }
