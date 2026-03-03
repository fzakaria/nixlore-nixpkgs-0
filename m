From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cm_unicode: move to finalAttrs
Date: Tue, 03 Mar 2026 01:21:17 +0000
Message-ID: <496050.patch.4b013f0851fb@nixpkgs.nixlore.dev>
In-Reply-To: <496050@nixpkgs.nixlore.dev>
References: <496050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496050/commits/4b013f0851fb32296eff62393750d1a57e9ef7aa
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cm_unicode/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cm/cm_unicode/package.nix b/pkgs/by-name/cm/cm_unicode/package.nix
index 239d0d9cbe5c..8d5751b9d25a 100644
--- a/pkgs/by-name/cm/cm_unicode/package.nix
+++ b/pkgs/by-name/cm/cm_unicode/package.nix
@@ -5,12 +5,12 @@
   installFonts,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "cm-unicode";
   version = "0.7.0";
 
   src = fetchurl {
-    url = "mirror://sourceforge/cm-unicode/cm-unicode/${version}/${pname}-${version}-otf.tar.xz";
+    url = "mirror://sourceforge/cm-unicode/cm-unicode/${finalAttrs.version}/cm-unicode-${finalAttrs.version}-otf.tar.xz";
     hash = "sha256-VIp+vk1IYbEHW15wMrfGVOPqg1zBZDpgFx+jlypOHCg=";
   };
 
@@ -19,7 +19,7 @@ stdenvNoCC.mkDerivation rec {
   InstallPhase = ''
     runHook preInstall
 
-    install -m444 -Dt $out/share/doc/${pname}-${version}    README FontLog.txt
+    install -m444 -Dt $out/share/doc/$cm-unicode-${finalAttrs.version}    README FontLog.txt
 
     runHook postInstall
   '';
@@ -34,4 +34,4 @@ stdenvNoCC.mkDerivation rec {
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
   };
-}
+})
