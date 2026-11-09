From: "Jakob Mandery" <mandery@tuta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/pihole-ftl: fix quoting in log deleter ExecStart
Date: Mon, 09 Nov 2026 20:49:56 +0000
Message-ID: <585685.patch.63e07eea894c@nixpkgs.nixlore.dev>
In-Reply-To: <585685@nixpkgs.nixlore.dev>
References: <585685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585685/commits/63e07eea894c914449b5da85022b46f651591712
X-GitHub-Login: Axerox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 nixos/modules/services/networking/pihole-ftl.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
index 00d931781ece..0441d2e50cbd 100644
--- a/nixos/modules/services/networking/pihole-ftl.nix
+++ b/nixos/modules/services/networking/pihole-ftl.nix
@@ -2,6 +2,7 @@
   config,
   lib,
   pkgs,
+  utils,
   ...
 }:
 
@@ -418,8 +419,16 @@ in
               database = cfg.settings.files.database;
             in
             [
-              "${getExe' pkgs.coreutils "echo"} 'Deleting query logs older than ${days} days'"
-              "${getExe cfg.package} sqlite3 '${database}' 'DELETE FROM query_storage WHERE timestamp <= CAST(strftime('%s', date('now', '-${days} day')) AS INT); select changes() from query_storage limit 1'"
+              (utils.escapeSystemdExecArgs [
+                (getExe' pkgs.coreutils "echo")
+                "Deleting query logs older than ${days} days"
+              ])
+              (utils.escapeSystemdExecArgs [
+                (getExe cfg.package)
+                "sqlite3"
+                database
+                "DELETE FROM query_storage WHERE timestamp <= CAST(strftime('%s', date('now', '-${days} day')) AS INT); select changes() from query_storage limit 1"
+              ])
             ];
           # Hardening
           NoNewPrivileges = true;
