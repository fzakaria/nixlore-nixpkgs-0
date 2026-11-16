From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitcomet: 2.21.2 -> 2.23.1
Date: Mon, 16 Nov 2026 10:45:43 +0000
Message-ID: <588964.patch.a2451e32e9d9@nixpkgs.nixlore.dev>
In-Reply-To: <588964@nixpkgs.nixlore.dev>
References: <588964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588964/commits/a2451e32e9d91931ac2b154b865c8912bb7fe7ff
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitcomet/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bi/bitcomet/package.nix b/pkgs/by-name/bi/bitcomet/package.nix
index bbcd2a03bc74..422e23bf578a 100644
--- a/pkgs/by-name/bi/bitcomet/package.nix
+++ b/pkgs/by-name/bi/bitcomet/package.nix
@@ -13,7 +13,7 @@
 
 let
   pname = "bitcomet";
-  version = "2.21.2";
+  version = "2.23.1";
 
   meta = {
     homepage = "https://www.bitcomet.com";
@@ -45,8 +45,8 @@ let
       fetchurl {
         url = "https://download.bitcomet.com/linux/${arch}/BitComet-${version}-${arch}.deb";
         hash = selectSystem {
-          x86_64-linux = "sha256-qHPr4G921W1Pl7n0Wv98yLRbsAkJBrOcyg9kHHjtBGc=";
-          aarch64-linux = "sha256-VC/dvAGmhqlmZT5XB41x/fTGvMZjYCuz/tSp9MYFUHo=";
+          x86_64-linux = "sha256-dPU4CQKopdJKUBkK8Zx9dAdD3ZtJVdrZc3dj2x2pCEc=";
+          aarch64-linux = "sha256-uhLMLpCahSovHmkY7mMOaog/3uy/NapJlAl5uw9P5bE=";
         };
       };
 
@@ -58,11 +58,12 @@ let
     installPhase = ''
       runHook preInstall
 
-      desktop-file-edit usr/share/applications/bitcomet.desktop \
+      desktop-file-edit usr/share/applications/com.bitcomet.BitComet.desktop \
         --remove-key="Version" \
         --remove-key="Comment" \
         --set-key="Exec" --set-value="BitComet" \
         --set-icon="bitcomet"
+      rm -f usr/share/applications/bitcomet.desktop
       cp -r usr $out
 
       runHook postInstall
