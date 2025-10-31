From: =?utf-8?q?Samu_N=C3=A9meth?= <nemeth.samu.0202@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lightdm: fix hex color code type validation
Date: Fri, 31 Oct 2025 15:14:16 +0000
Message-ID: <457271.patch.bbfceed8eed0@nixpkgs.nixlore.dev>
In-Reply-To: <457271@nixpkgs.nixlore.dev>
References: <457271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457271/commits/bbfceed8eed07a4bffa118b87acd872b604dc657
X-GitHub-Login: samunemeth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed not allowing characters [A-Fa-f] for hex color in LightDM background option.
---
 nixos/modules/services/x11/display-managers/lightdm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/display-managers/lightdm.nix b/nixos/modules/services/x11/display-managers/lightdm.nix
index 8226f2cf0be5..be0f4bf368bb 100644
--- a/nixos/modules/services/x11/display-managers/lightdm.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm.nix
@@ -156,7 +156,7 @@ in
       };
 
       background = mkOption {
-        type = types.either types.path (types.strMatching "^#[0-9]{6}$");
+        type = types.either types.path (types.strMatching "^#[0-9A-Fa-f]{6}$");
         # Manual cannot depend on packages, we are actually setting the default in config below.
         defaultText = literalExpression "pkgs.nixos-artwork.wallpapers.simple-dark-gray-bottom.gnomeFilePath";
         description = ''
