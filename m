From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] autenticacao-gov-pt-bin: use finalAttrs
Date: Fri, 02 Oct 2026 22:50:02 +0000
Message-ID: <569608.patch.e0b047ee3151@nixpkgs.nixlore.dev>
In-Reply-To: <569608@nixpkgs.nixlore.dev>
References: <569608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569608/commits/e0b047ee31517dee9105657bf44b896afce3d843
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/au/autenticacao-gov-pt-bin/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix b/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix
index 844ffc8788b9..fc722457a8da 100644
--- a/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix
+++ b/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix
@@ -49,12 +49,12 @@ let
   };
 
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
+      name = finalAttrs.pname;
+      exec = finalAttrs.pname;
       desktopName = "Autenticação.gov";
       genericName = "Portuguese eID Data";
       comment = "Middleware for Electronic Identification in Portugal";
@@ -123,7 +123,7 @@ stdenv.mkDerivation rec {
   '';
 
   postInstall = ''
-    makeWrapper "${proot}/bin/proot" "$out/bin/${pname}" \
+    makeWrapper "${proot}/bin/proot" "$out/bin/${finalAttrs.pname}" \
       --add-flags "-b" \
       --add-flags "$out/app:/app" \
       --add-flags "$out/app/bin/eidguiV2" \
@@ -166,4 +166,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ vaavaav ];
     platforms = lib.platforms.linux;
   };
-}
+})
