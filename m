From: "gnubufferoverflows" <6243646+gnubufferoverflows@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] strongswan: added EAP-PEAP
Date: Tue, 05 Aug 2025 03:56:02 +0000
Message-ID: <431081.patch.a90dd4a83d47@nixpkgs.nixlore.dev>
In-Reply-To: <431081@nixpkgs.nixlore.dev>
References: <431081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431081/commits/a90dd4a83d47ae8cfd7d8f5b7bf9855638064dba
X-GitHub-Login: gnubufferoverflows
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/strongswan.nix | 2 ++
 pkgs/by-name/st/strongswan/package.nix           | 1 +
 2 files changed, 3 insertions(+)

diff --git a/nixos/modules/services/networking/strongswan.nix b/nixos/modules/services/networking/strongswan.nix
index 5144a0c4e034..d363804cd039 100644
--- a/nixos/modules/services/networking/strongswan.nix
+++ b/nixos/modules/services/networking/strongswan.nix
@@ -175,6 +175,8 @@ in
       # here we should use the default strongswan ipsec.secrets and
       # append to it (default one is empty so not a pb for now)
       environment.etc."ipsec.secrets".text = ipsecSecrets cfg.secrets;
+       # some environments like NetworkManager will be looking in /etc/strongswan.conf regardless of what the environment variable is
+      environment.etc."strongswan.conf".source = config.systemd.services.strongswan.environment.STRONGSWAN_CONF;
 
       systemd.services.strongswan = {
         description = "strongSwan IPSec Service";
diff --git a/pkgs/by-name/st/strongswan/package.nix b/pkgs/by-name/st/strongswan/package.nix
index 12a07f974d19..ef5da42c160e 100644
--- a/pkgs/by-name/st/strongswan/package.nix
+++ b/pkgs/by-name/st/strongswan/package.nix
@@ -125,6 +125,7 @@ stdenv.mkDerivation rec {
     "--enable-eap-aka-3gpp2"
     "--enable-eap-mschapv2"
     "--enable-eap-radius"
+    "--enable-eap-peap"
     "--enable-xauth-eap"
     "--enable-ext-auth"
     "--enable-acert"
