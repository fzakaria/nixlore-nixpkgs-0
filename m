From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/34] nixos/doas: lib.lists.flatten map -> lib.lists.concatMap
Date: Sun, 26 Oct 2025 11:12:59 +0000
Message-ID: <455788.patch.7af2f647a279@nixpkgs.nixlore.dev>
In-Reply-To: <455788@nixpkgs.nixlore.dev>
References: <455788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455788/commits/7af2f647a27992778a5d859796003d7888a24691
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/doas.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/doas.nix b/nixos/modules/security/doas.nix
index 659499a24258..32d976297859 100644
--- a/nixos/modules/security/doas.nix
+++ b/nixos/modules/security/doas.nix
@@ -279,7 +279,7 @@ in
               # `environment.etc."doas.conf"`.
 
               # extraRules
-              ${lib.concatStringsSep "\n" (lib.lists.flatten (map mkRule cfg.extraRules))}
+              ${lib.concatStringsSep "\n" (lib.lists.concatMap mkRule cfg.extraRules)}
 
               # extraConfig
               ${cfg.extraConfig}
