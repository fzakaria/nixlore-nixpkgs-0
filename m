From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] nixos/bulwark: add option for PLUGIN_SIGNING_KEY_FILE
Date: Fri, 16 Oct 2026 17:47:19 +0000
Message-ID: <574920.patch.936af38f5ba6@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920/commits/936af38f5ba65d32902da69d4fcb0199713aab87
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/bulwark.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
index dec1f7b3366b..0522040aaaff 100644
--- a/nixos/modules/services/web-apps/bulwark.nix
+++ b/nixos/modules/services/web-apps/bulwark.nix
@@ -388,6 +388,18 @@ in
             default = "https://extensions.bulwarkmail.org";
             description = "URL of the BulwarkMail extension directory for the admin marketplace.";
           };
+
+          pluginSigningKeyFile = mkOption {
+            type = str;
+            description = ''
+              Path to a file containing an Ed25519 private key, which is used for signing plugins, so the browser can verify them.
+
+              Generate with
+              ```
+              openssl genpkey -algorithm ed25519 -out plugin-signing.key
+              ```
+            '';
+          };
         };
       };
       default = { };
@@ -836,6 +848,7 @@ in
         HOSTNAME = cfg.hostname;
         PORT = toString cfg.port;
         PLUGIN_SECRETS_DIR = cfg.plugin_secrets_dir;
+        PLUGIN_SIGNING_KEY_FILE = cfg.settings.pluginSigningKeyFile;
         ADMIN_STATE_DIR = cfg.admin_state_dir;
         VERSION_CHECK_DATA_DIR = cfg.version_check_data_dir;
         # Read (and created) even with telemetry off to resolve consent state;
