From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/chromadb: deprecate logPath option
Date: Sat, 13 Sep 2025 01:27:16 +0000
Message-ID: <442520.patch.e9010614129c@nixpkgs.nixlore.dev>
In-Reply-To: <442520@nixpkgs.nixlore.dev>
References: <442520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442520/commits/e9010614129c6bf749be8c1ac37fe09f9b43f843
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module and nixos test are currently broken because the logPath option is always set by default and it passes a parameter to the CLI that no longer exists. Lets just remove logPath all together as the parameter it relied on got removed.
---
 nixos/modules/services/databases/chromadb.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/databases/chromadb.nix b/nixos/modules/services/databases/chromadb.nix
index 6610f58ec73e..0e0188f6dd3e 100644
--- a/nixos/modules/services/databases/chromadb.nix
+++ b/nixos/modules/services/databases/chromadb.nix
@@ -19,6 +19,12 @@ in
 
   meta.maintainers = with lib.maintainers; [ ];
 
+  imports = [
+    (lib.mkRemovedOptionModule [ "services" "chromadb" "logFile" ] ''
+      ChromaDB has removed the --log-path parameter that logFile relied on.
+    '')
+  ];
+
   options = {
     services.chromadb = {
       enable = mkEnableOption "ChromaDB, an open-source AI application database.";
@@ -47,14 +53,6 @@ in
         '';
       };
 
-      logFile = mkOption {
-        type = types.path;
-        default = "/var/log/chromadb/chromadb.log";
-        description = ''
-          Specifies the location of file for logging output.
-        '';
-      };
-
       dbpath = mkOption {
         type = types.str;
         default = "/var/lib/chromadb";
@@ -81,7 +79,7 @@ in
         StateDirectory = "chromadb";
         WorkingDirectory = "/var/lib/chromadb";
         LogsDirectory = "chromadb";
-        ExecStart = "${lib.getExe cfg.package} run --path ${cfg.dbpath} --host ${cfg.host} --port ${toString cfg.port} --log-path ${cfg.logFile}";
+        ExecStart = "${lib.getExe cfg.package} run --path ${cfg.dbpath} --host ${cfg.host} --port ${toString cfg.port}";
         Restart = "on-failure";
         ProtectHome = true;
         ProtectSystem = "strict";
