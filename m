From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/34] autenticacao-gov-pt-bin: use finalAttrs
Date: Thu, 13 Aug 2026 20:20:33 +0000
Message-ID: <552408.patch.e283195e9ce8@nixpkgs.nixlore.dev>
In-Reply-To: <552408@nixpkgs.nixlore.dev>
References: <552408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552408/commits/e283195e9ce8276549675811d747d75a502ed5aa
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../au/autenticacao-gov-pt-bin/package.nix    | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix b/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix
index 844ffc8788b9..1e96c2a1d343 100644
--- a/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix
+++ b/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix
@@ -28,12 +28,12 @@
 }:
 
 let
-  xercesc_3_2 = stdenv.mkDerivation rec {
+  xercesc_3_2 = stdenv.mkDerivation (finalAttrs: {
     pname = "xerces-c";
     version = "3.2.3";
 
     src = fetchurl {
-      url = "mirror://apache/xerces/c/3/sources/xerces-c-${version}.tar.gz";
+      url = "mirror://apache/xerces/c/3/sources/xerces-c-${finalAttrs.version}.tar.gz";
       hash = "sha256-+5b8SbH7iS0eZOU6atqKzPbw5tMM4JN5Vuxo05vXLH4=";
     };
 
@@ -46,15 +46,15 @@ let
       license = lib.licenses.asl20;
       platforms = lib.platforms.unix;
     };
-  };
+  });
 
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "autenticacao-gov-pt-bin";
   version = "3.14.0";
 
   src = fetchurl {
-    url = "https://github.com/amagovpt/autenticacao.gov/releases/download/v${version}/pteid-mw-${version}.flatpak";
+    url = "https://github.com/amagovpt/autenticacao.gov/releases/download/v${finalAttrs.version}/pteid-mw-${finalAttrs.version}.flatpak";
     hash = "sha256-eOUW3sWG8ujihqNuTvYbwzQh9sP5nS4YxL2kHngQ/V0=";
   };
 
@@ -96,14 +96,14 @@ stdenv.mkDerivation rec {
 
   unpackPhase = ''
     ostree init --repo=pteid --mode=archive-z2
-    ostree static-delta apply-offline --repo=pteid ${src}
+    ostree static-delta apply-offline --repo=pteid ${finalAttrs.src}
     ostree checkout --repo=pteid -U $(cd pteid/objects && echo */*.commit | sed -E "s/\/|\.commit$//g") pteid_out
   '';
 
   desktopItems = [
     (makeDesktopItem {
-      name = pname;
-      exec = pname;
+      name = "autenticacao-gov-pt-bin";
+      exec = "autenticacao-gov-pt-bin";
       desktopName = "Autenticação.gov";
       genericName = "Portuguese eID Data";
       comment = "Middleware for Electronic Identification in Portugal";
@@ -123,7 +123,7 @@ stdenv.mkDerivation rec {
   '';
 
   postInstall = ''
-    makeWrapper "${proot}/bin/proot" "$out/bin/${pname}" \
+    makeWrapper "${proot}/bin/proot" "$out/bin/autenticacao-gov-pt-bin" \
       --add-flags "-b" \
       --add-flags "$out/app:/app" \
       --add-flags "$out/app/bin/eidguiV2" \
@@ -166,4 +166,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ vaavaav ];
     platforms = lib.platforms.linux;
   };
-}
+})
