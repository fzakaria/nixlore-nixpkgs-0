From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] migu: use installFonts
Date: Thu, 28 May 2026 21:33:27 +0000
Message-ID: <525358.patch.704eca2ddb80@nixpkgs.nixlore.dev>
In-Reply-To: <525358@nixpkgs.nixlore.dev>
References: <525358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525358/commits/704eca2ddb8096f278d1ee1d518cce57663fd5f9
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/migu/package.nix | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/mi/migu/package.nix b/pkgs/by-name/mi/migu/package.nix
index 5fb44d845a19..fa570739b5c0 100644
--- a/pkgs/by-name/mi/migu/package.nix
+++ b/pkgs/by-name/mi/migu/package.nix
@@ -1,10 +1,11 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "migu";
   version = "20150712";
 
@@ -12,30 +13,26 @@ stdenv.mkDerivation (finalAttrs: {
     (fetchzip {
       url = "mirror://osdn/mix-mplus-ipa/63545/migu-1p-${finalAttrs.version}.zip";
       sha256 = "04wpbk5xbbcv2rzac8yzj4ww7sk2hy2rg8zs96yxc5vzj9q7svf6";
+      name = "migu-1p-${finalAttrs.version}.zip";
     })
     (fetchzip {
       url = "mirror://osdn/mix-mplus-ipa/63545/migu-1c-${finalAttrs.version}.zip";
       sha256 = "1k7ymix14ac5fb44bjvbaaf24784zzpyc1jj2280c0zdnpxksyk6";
+      name = "migu-1c-${finalAttrs.version}.zip";
     })
     (fetchzip {
       url = "mirror://osdn/mix-mplus-ipa/63545/migu-1m-${finalAttrs.version}.zip";
       sha256 = "07r8id83v92hym21vrqmfsfxb646v8258001pkjhgfnfg1yvw8lm";
+      name = "migu-1m-${finalAttrs.version}.zip";
     })
     (fetchzip {
       url = "mirror://osdn/mix-mplus-ipa/63545/migu-2m-${finalAttrs.version}.zip";
       sha256 = "1pvzbrawh43589j8rfxk86y1acjbgzzdy5wllvdkpm1qnx28zwc2";
+      name = "migu-2m-${finalAttrs.version}.zip";
     })
   ];
-
-  dontUnpack = true;
-
-  installPhase = ''
-    find $srcs -name '*.ttf' | xargs install -m644 --target $out/share/fonts/truetype/migu -D
-  '';
-
-  outputHashAlgo = "sha256";
-  outputHashMode = "recursive";
-  outputHash = "0nbpn21cxdd6gsgr3fadzjsnz84f2swpf81wmscmjgvd56ngndzh";
+  sourceRoot = ".";
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     description = "High-quality Japanese font based on modified M+ fonts and IPA fonts";
