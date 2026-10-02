From: "Romain Delhommais" <romain@delhommais.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/wealthfolio: support 3.9.x profiles and encryption
Date: Fri, 02 Oct 2026 10:11:44 +0000
Message-ID: <569389.patch.832c3d94f99f@nixpkgs.nixlore.dev>
In-Reply-To: <569389@nixpkgs.nixlore.dev>
References: <569389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569389/commits/832c3d94f99f1ce690a2b857a5c9f63d01a574e8
X-GitHub-Login: luuumine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Adds `WF_DATA_DIR` alongside `WF_DB_PATH` to support the multi-profile
  storage
- Adds `requireDatabaseEncryption` option to expose the
  `WF_DB_REQUIRE_ENCRYPTION` setting
---
 nixos/modules/services/web-apps/wealthfolio.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/nixos/modules/services/web-apps/wealthfolio.nix b/nixos/modules/services/web-apps/wealthfolio.nix
index 61d488595a90..e19931fd24d9 100644
--- a/nixos/modules/services/web-apps/wealthfolio.nix
+++ b/nixos/modules/services/web-apps/wealthfolio.nix
@@ -117,6 +117,18 @@ in
       default = "text";
       description = "Log output format. `json` is recommended if shipping to log aggregators.";
     };
+
+    requireDatabaseEncryption = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Enforces database encryption.
+
+        WARNING: This does not encrypt an existing database. If you have an existing
+        plaintext database, you must keep this `false`, stop the service, and manually
+        run `wealthfolio-server db encrypt` against your data directory before enabling.
+      '';
+    };
   };
 
   config = lib.mkIf cfg.enable {
@@ -144,6 +156,7 @@ in
 
       environment = {
         WF_LISTEN_ADDR = "${cfg.address}:${toString cfg.port}";
+        WF_DATA_DIR = "/var/lib/wealthfolio";
         WF_DB_PATH = "/var/lib/wealthfolio/wealthfolio.db";
         WF_AUTH_REQUIRED = lib.boolToString cfg.authRequired;
         WF_CORS_ALLOW_ORIGINS = cfg.corsAllowOrigins;
@@ -151,6 +164,7 @@ in
         WF_COOKIE_SECURE = cfg.cookieSecure;
         WF_REQUEST_TIMEOUT_MS = toString cfg.requestTimeoutMs;
         WF_LOG_FORMAT = cfg.logFormat;
+        WF_DB_REQUIRE_ENCRYPTION = lib.boolToString cfg.requireDatabaseEncryption;
       };
 
       script = ''
