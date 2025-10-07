From: "Maor Haimovitz" <maor@mcsimw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fontconfig: fix allowBitmaps option with recent fontconfig versions
Date: Tue, 07 Oct 2025 23:45:05 +0000
Message-ID: <449715.patch.e54d5525054d@nixpkgs.nixlore.dev>
In-Reply-To: <449715@nixpkgs.nixlore.dev>
References: <449715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449715/commits/e54d5525054d4b93079fe7518175160db423a348
X-GitHub-Login: mcsimw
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
 
