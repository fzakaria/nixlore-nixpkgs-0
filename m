From: "wattmto" <93639059+wattmto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] macskk: fix 2.14.0 build
Date: Thu, 07 May 2026 11:34:02 +0000
Message-ID: <517641.patch.106712d5f839@nixpkgs.nixlore.dev>
In-Reply-To: <517641@nixpkgs.nixlore.dev>
References: <517641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517641/commits/106712d5f839f95e2ca668233dd78a0e036d52ad
X-GitHub-Login: wattmto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/macskk/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/macskk/package.nix b/pkgs/by-name/ma/macskk/package.nix
index 0eaae8672d03..e1cba951bb4e 100644
--- a/pkgs/by-name/ma/macskk/package.nix
+++ b/pkgs/by-name/ma/macskk/package.nix
@@ -31,7 +31,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     7zz x $src
     xar -xf macSKK-${finalAttrs.version}.pkg
     cat app.pkg/Payload | gunzip -dc | cpio -i
-    cat dict.pkg/Payload | gunzip -dc | cpio -i
 
     runHook postUnpack
   '';
@@ -39,10 +38,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p "$out"/Library/{Containers,Input\ Methods}
+    mkdir -p "$out"/Library/Input\ Methods
     mkdir -p "$out/bin"
     cp -a "Library/Input Methods/macSKK.app" "$out/Library/Input Methods/"
-    cp -a "Library/Containers/net.mtgto.inputmethod.macSKK" "$out/Library/Containers/"
     ln -s "$out/Library/Input Methods/macSKK.app/Contents/MacOS/macSKK" "$out/bin/macSKK"
 
     runHook postInstall
