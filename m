From: "Lemon Lam" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/warpgate: deprecate `settings.ssh.keys`
Date: Wed, 28 Oct 2026 02:20:36 +0000
Message-ID: <579895.patch.dfc857dac3c9@nixpkgs.nixlore.dev>
In-Reply-To: <579895@nixpkgs.nixlore.dev>
References: <579895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579895/commits/dfc857dac3c9aba492f75b833d699f81bdb61205
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/warpgate.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/warpgate.nix b/nixos/modules/services/security/warpgate.nix
index 3fe3c1c7450b..bf0d561fa446 100644
--- a/nixos/modules/services/security/warpgate.nix
+++ b/nixos/modules/services/security/warpgate.nix
@@ -184,7 +184,7 @@ in
               keys = mkOption {
                 description = "Path to store SSH host & client keys.";
                 default = "/var/lib/warpgate/ssh-keys";
-                type = str;
+                type = nullOr str;
               };
               host_key_verification = mkOption {
                 description = "Specify host key verification action when connecting to a SSH target with unknown/differing host key.";
@@ -603,6 +603,12 @@ in
         }
       ];
 
+      warnings =
+        optional (cfg.settings.ssh.keys != null) ''
+          Warpgate's SSH keys has been deprecated in favor of being stored in database in 0.29.0.
+          Please remove `services.warpgate.ssh.keys` after upgrading and first start of service so that it migrates existing keys into database.
+        '';
+
       environment.systemPackages = [ cfg.package ];
 
       systemd.services.warpgate = {
