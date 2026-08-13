From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/nextcloud: add serverid setting
Date: Thu, 13 Aug 2026 20:57:09 +0000
Message-ID: <552421.patch.c98499f43027@nixpkgs.nixlore.dev>
In-Reply-To: <552421@nixpkgs.nixlore.dev>
References: <552421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552421/commits/c98499f430276bfe11f402884eed8f955db8794b
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index d566759a8dec..6c9f061b1697 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -916,6 +916,15 @@ in
               skeleton files.
             '';
           };
+          serverid = lib.mkOption {
+            default = 1;
+            type = lib.types.ints.between 0 511;
+            description = ''
+              Server ID, must be an integer between 0 and 511 (inclusive).
+              Should be configured if your Nextcloud instance is using different PHP
+              servers.
+            '';
+          };
           trusted_domains = lib.mkOption {
             type = lib.types.listOf lib.types.str;
             default = [ ];
