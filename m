From: "Maor Haimovitz" <maor@mcsimw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/39] nixos/fontconfig: fix allowBitmaps option
Date: Wed, 15 Oct 2025 12:29:14 +0000
Message-ID: <452239.patch.b68fa55000d7@nixpkgs.nixlore.dev>
In-Reply-To: <452239@nixpkgs.nixlore.dev>
References: <452239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452239/commits/b68fa55000d75c48b607ca42ed5cefebbb6bd00d
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/fonts/fontconfig.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
index 82bac6249d21..419de1a89fa8 100644
--- a/nixos/modules/config/fonts/fontconfig.nix
+++ b/nixos/modules/config/fonts/fontconfig.nix
@@ -219,6 +219,10 @@ let
           replaceDefaultConfig "11-lcdfilter-default.conf" "11-lcdfilter-${cfg.subpixel.lcdfilter}.conf"
         )}
 
+        ${lib.optionalString cfg.allowBitmaps ''
+          rm -f $dst/70-no-bitmaps-except-emoji.conf
+        ''}
+
         # 00-nixos-cache.conf
         ln -s ${cacheConf}  $dst/00-nixos-cache.conf
 
