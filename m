From: "Darragh Elliott" <me@delliott.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gokapi: use multi-user instead of default target Changes target as advised in issue https://github.com/NixOS/nixpkgs/issues/495691
Date: Wed, 03 Jun 2026 09:58:24 +0000
Message-ID: <527496.patch.d30254cecc53@nixpkgs.nixlore.dev>
In-Reply-To: <527496@nixpkgs.nixlore.dev>
References: <527496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527496/commits/d30254cecc53fcdb0f545f43a9037f0186df45dd
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/gokapi.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/gokapi.nix b/nixos/modules/services/networking/gokapi.nix
index d90588b55ba0..9ff12df5c036 100644
--- a/nixos/modules/services/networking/gokapi.nix
+++ b/nixos/modules/services/networking/gokapi.nix
@@ -82,7 +82,7 @@ in
 
   config = lib.mkIf cfg.enable {
     systemd.services.gokapi = {
-      wantedBy = [ "default.target" ];
+      wantedBy = [ "multi-user.target" ];
       wants = [ "network-online.target" ];
       after = [ "network-online.target" ];
       environment = lib.mapAttrs (_: value: toString value) cfg.environment;
