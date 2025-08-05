From: "gnubufferoverflows" <6243646+gnubufferoverflows@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] strongswan: lint
Date: Tue, 05 Aug 2025 03:56:03 +0000
Message-ID: <431081.patch.c3a019f9539f@nixpkgs.nixlore.dev>
In-Reply-To: <431081@nixpkgs.nixlore.dev>
References: <431081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431081/commits/c3a019f9539f6a1c6c855b742de842f45e04d7c6
X-GitHub-Login: gnubufferoverflows
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/strongswan.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/strongswan.nix b/nixos/modules/services/networking/strongswan.nix
index d363804cd039..356398f402b2 100644
--- a/nixos/modules/services/networking/strongswan.nix
+++ b/nixos/modules/services/networking/strongswan.nix
@@ -175,8 +175,9 @@ in
       # here we should use the default strongswan ipsec.secrets and
       # append to it (default one is empty so not a pb for now)
       environment.etc."ipsec.secrets".text = ipsecSecrets cfg.secrets;
-       # some environments like NetworkManager will be looking in /etc/strongswan.conf regardless of what the environment variable is
-      environment.etc."strongswan.conf".source = config.systemd.services.strongswan.environment.STRONGSWAN_CONF;
+      # some environments like NetworkManager will be looking in /etc/strongswan.conf regardless of what the environment variable is
+      environment.etc."strongswan.conf".source =
+        config.systemd.services.strongswan.environment.STRONGSWAN_CONF;
 
       systemd.services.strongswan = {
         description = "strongSwan IPSec Service";
