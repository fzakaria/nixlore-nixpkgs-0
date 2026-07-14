From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.V8: unpin icu
Date: Tue, 14 Jul 2026 07:13:16 +0000
Message-ID: <541719.patch.cfedb955d87d@nixpkgs.nixlore.dev>
In-Reply-To: <541719@nixpkgs.nixlore.dev>
References: <541719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541719/commits/cfedb955d87d856766c0936829b603c8c21b9a91
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index d8393cdcf898..d65f1af47523 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1122,7 +1122,9 @@ let
     ];
     V8 = with pkgs; [
       nodejs-slim_22.libv8
-      icu78 # use same icu version as in pkgs/development/web/nodejs/nodejs.nix
+      # This should be the same icu version as the one used by nodejs
+      # See: pkgs/development/web/nodejs/nodejs.nix
+      icu
     ];
     VariantAnnotation = with pkgs; [
       zlib.dev
