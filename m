From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] nixos/bulwark: add option for plugin secrets dir
Date: Fri, 16 Oct 2026 17:47:18 +0000
Message-ID: <574920.patch.a32cbcad2ddf@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920/commits/a32cbcad2ddf93bfc8ba71d5ec6ec6af66469a23
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/bulwark.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
index b17d963c17ac..dec1f7b3366b 100644
--- a/nixos/modules/services/web-apps/bulwark.nix
+++ b/nixos/modules/services/web-apps/bulwark.nix
@@ -112,6 +112,11 @@ in
       default = "/var/lib/bulwark/settings";
       description = "Directory for storing encrypted settings files.";
     };
+    plugin_secrets_dir = mkOption {
+      type = str;
+      default = "/var/lib/bulwark/plugin-secrets";
+      description = "Directory for credentials users save for plugins, encrypted.";
+    };
     admin_state_dir = mkOption {
       type = str;
       default = "/var/lib/bulwark/admin-state";
@@ -830,6 +835,7 @@ in
 
         HOSTNAME = cfg.hostname;
         PORT = toString cfg.port;
+        PLUGIN_SECRETS_DIR = cfg.plugin_secrets_dir;
         ADMIN_STATE_DIR = cfg.admin_state_dir;
         VERSION_CHECK_DATA_DIR = cfg.version_check_data_dir;
         # Read (and created) even with telemetry off to resolve consent state;
