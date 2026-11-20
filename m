From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] railway-wallet: switch to finalAttrs
Date: Fri, 20 Nov 2026 21:18:29 +0000
Message-ID: <591003.patch.77d4794e3956@nixpkgs.nixlore.dev>
In-Reply-To: <591003@nixpkgs.nixlore.dev>
References: <591003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591003/commits/77d4794e39569f618bd9b48a5276cdc8809546e0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/railway-wallet/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/railway-wallet/package.nix b/pkgs/by-name/ra/railway-wallet/package.nix
index 7d7b5db66d0b..917c63843e1b 100644
--- a/pkgs/by-name/ra/railway-wallet/package.nix
+++ b/pkgs/by-name/ra/railway-wallet/package.nix
@@ -3,12 +3,12 @@
   appimageTools,
   fetchurl,
 }:
-appimageTools.wrapType2 rec {
+appimageTools.wrapType2 (finalAttrs: {
   pname = "railway-wallet";
   version = "5.24.21";
 
   src = fetchurl {
-    url = "https://github.com/Railway-Wallet/Railway-Wallet/releases/download/v${version}/Railway.linux.x86_64.AppImage";
+    url = "https://github.com/Railway-Wallet/Railway-Wallet/releases/download/v${finalAttrs.version}/Railway.linux.x86_64.AppImage";
     hash = "sha256-21Z9ulzYGIjntAHuA3t7Bl5yIqM7y39jALM4tDBa0Qw=";
   };
 
@@ -19,4 +19,4 @@ appimageTools.wrapType2 rec {
     maintainers = with lib.maintainers; [ mitchmindtree ];
     platforms = [ "x86_64-linux" ];
   };
-}
+})
