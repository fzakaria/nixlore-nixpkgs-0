From: "TornaxO7" <tornax@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/crowdsec: escape "%" for systemd-tmpfiles
Date: Wed, 21 Oct 2026 07:58:52 +0000
Message-ID: <576733.patch.6bb67f729e59@nixpkgs.nixlore.dev>
In-Reply-To: <576733@nixpkgs.nixlore.dev>
References: <576733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576733/commits/6bb67f729e59cf0b784da894be55bc8eb8491dca
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/crowdsec/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/crowdsec/default.nix b/nixos/modules/services/security/crowdsec/default.nix
index c5b6b8085c9e..c111ad350ef2 100644
--- a/nixos/modules/services/security/crowdsec/default.nix
+++ b/nixos/modules/services/security/crowdsec/default.nix
@@ -905,7 +905,7 @@ in
               value."f+" = {
                 user = cfg.user;
                 group = cfg.group;
-                argument = content;
+                argument = lib.replaceStrings [ "%" ] [ "%%" ] content;
               };
             };
 
