From: "catcraft" <37033401+CatCraftYT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ddclient: remove 'password=' from secretsFile placeholder
Date: Wed, 04 Feb 2026 08:11:02 +0000
Message-ID: <486850.patch.caa27c14e427@nixpkgs.nixlore.dev>
In-Reply-To: <486850@nixpkgs.nixlore.dev>
References: <486850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486850/commits/caa27c14e427c2ff8fe6d1e19efe6f258895ed88
X-GitHub-Login: CatCraftYT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removes the 'password=' prefix on the secretsFile placeholder added in #468051, because it prevents adding protocol-specific secrets without specifying an unnecessary password option.
---
 nixos/modules/services/networking/ddclient.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/ddclient.nix b/nixos/modules/services/networking/ddclient.nix
index db7cadd89abd..7745572e89bd 100644
--- a/nixos/modules/services/networking/ddclient.nix
+++ b/nixos/modules/services/networking/ddclient.nix
@@ -24,7 +24,7 @@ let
       else if (cfg.passwordFile != null) then
         "password=@password_placeholder@"
       else if (cfg.secretsFile != null) then
-        "password=@secrets_placeholder@"
+        "@secrets_placeholder@"
       else
         ""
     }
