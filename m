From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fontconfig: default `useEmbeddedBitmaps` to `true` unconditionally
Date: Sat, 25 Apr 2026 13:12:24 +0000
Message-ID: <513367.patch.e949b6dc1d69@nixpkgs.nixlore.dev>
In-Reply-To: <513367@nixpkgs.nixlore.dev>
References: <513367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513367/commits/e949b6dc1d696bffeb504ce7fa409d12d313350a
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/454989#pullrequestreview-4169977261
---
 nixos/modules/config/fonts/fontconfig.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
index 9316b739fda2..62214cacc101 100644
--- a/nixos/modules/config/fonts/fontconfig.nix
+++ b/nixos/modules/config/fonts/fontconfig.nix
@@ -518,8 +518,7 @@ in
 
         useEmbeddedBitmaps = lib.mkOption {
           type = lib.types.bool;
-          default = lib.versionAtLeast config.system.stateVersion "26.05";
-          defaultText = lib.literalExpression "lib.versionAtLeast config.system.stateVersion \"26.05\"";
+          default = true;
           description = "Use embedded bitmaps in fonts like Calibri.";
         };
 
