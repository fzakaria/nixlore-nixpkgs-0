From: "Filip Kobierski" <fkobi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] p2pool: add whitespace before extraArgs
Date: Fri, 20 Nov 2026 17:14:47 +0000
Message-ID: <590925.patch.1f87a2bd8a99@nixpkgs.nixlore.dev>
In-Reply-To: <590925@nixpkgs.nixlore.dev>
References: <590925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590925/commits/1f87a2bd8a997a6b6ad02c0e7359d0b85dded941
X-GitHub-Login: fkobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

previously it would need to be added by end-users as without it it
would be concatenated with the previous string

Signed-off-by: Filip Kobierski <fkobi@pm.me>
---
 nixos/modules/services/networking/p2pool.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/p2pool.nix b/nixos/modules/services/networking/p2pool.nix
index 15bcbe22b17d..df92d0b21ad5 100644
--- a/nixos/modules/services/networking/p2pool.nix
+++ b/nixos/modules/services/networking/p2pool.nix
@@ -192,7 +192,9 @@ in
       + "${lib.optionalString (cfg.sidechain == "nano") " \\\n --nano"}"
       + "${lib.optionalString cfg.socks5.enable " \\\n--socks5 ${cfg.socks5.ip}:${toString cfg.socks5.port}"}"
       + "${lib.optionalString (cfg.walletAddress != "") " \\\n--wallet ${cfg.walletAddress}"}"
-      + lib.optionalString (cfg.extraArgs != [ ]) (lib.strings.concatStringsSep " \\\n" cfg.extraArgs);
+      + lib.optionalString (cfg.extraArgs != [ ]) (
+        " \\\n" + lib.strings.concatStringsSep " \\\n" cfg.extraArgs
+      );
 
       serviceConfig = {
         Type = "exec";
