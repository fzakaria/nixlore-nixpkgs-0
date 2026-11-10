From: =?utf-8?q?O=C4=9Fuzhan_=C3=96zkaya?= <ozkaya.ogzhn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] google-fonts: add install hooks
Date: Tue, 10 Nov 2026 15:37:39 +0000
Message-ID: <586187.patch.96f0603eb3bc@nixpkgs.nixlore.dev>
In-Reply-To: <586187@nixpkgs.nixlore.dev>
References: <586187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586187/commits/96f0603eb3bc905d4aa13d5b7117a255efd42ee1
X-GitHub-Login: ozozka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-fonts/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/google-fonts/package.nix b/pkgs/by-name/go/google-fonts/package.nix
index 9eb60f888275..4af5647cad58 100644
--- a/pkgs/by-name/go/google-fonts/package.nix
+++ b/pkgs/by-name/go/google-fonts/package.nix
@@ -50,6 +50,8 @@ stdenvNoCC.mkDerivation {
   # only the specified fonts by FamilyName.
   fonts = map (font: builtins.replaceStrings [ " " ] [ "" ] font) fonts;
   installPhase = ''
+    runHook preInstall
+
     adobeBlankDest=$adobeBlank/share/fonts/truetype
     install -m 444 -Dt $adobeBlankDest ofl/adobeblank/AdobeBlank-Regular.ttf
     rm -r ofl/adobeblank
@@ -66,7 +68,10 @@ stdenvNoCC.mkDerivation {
           find . \( -name "$font-*.ttf" -o -name "$font[*.ttf" -o -name "$font.ttf" \) -exec install -m 444 -Dt $dest '{}' +
         done
       ''
-  );
+  )
+  + ''
+    runHook postInstall
+  '';
 
   meta = {
     homepage = "https://fonts.google.com";
