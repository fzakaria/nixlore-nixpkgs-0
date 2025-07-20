From: "Lein Matsumaru" <applePrincess@applePrincess.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] deco: cleanup
Date: Sun, 20 Jul 2025 14:57:55 +0000
Message-ID: <426954.patch.14b42392542f@nixpkgs.nixlore.dev>
In-Reply-To: <426954@nixpkgs.nixlore.dev>
References: <426954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426954/commits/14b42392542fc7ef01341423d73c600b0bd31970
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- remove with lib
---
 pkgs/by-name/de/deco/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/de/deco/package.nix b/pkgs/by-name/de/deco/package.nix
index 7937cf361de8..c6fbf6b5a1c7 100644
--- a/pkgs/by-name/de/deco/package.nix
+++ b/pkgs/by-name/de/deco/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation {
     owner = "vedatechnologiesinc";
     repo = "deco";
     rev = "2fd28241ed28c07b9d641061d4e1bf3cacfcc7a0";
-    sha256 = "sha256-kjXEvgYO1p/dX9nXQ3HHcXmJdtxDM6xzKqDQu3yM4Tw=";
+    hash = "sha256-kjXEvgYO1p/dX9nXQ3HHcXmJdtxDM6xzKqDQu3yM4Tw=";
   };
 
   installPhase = ''
@@ -26,18 +26,18 @@ stdenv.mkDerivation {
   '';
 
   postFixup = ''
-    substituteInPlace $out/bin/deco --replace "/usr/bin/env scsh" "${scsh}/bin/scsh"
-    substituteInPlace $out/bin/deco --replace "feh" "${feh}/bin/feh"
-    substituteInPlace $out/bin/deco --replace "xdpyinfo" "${xorg.xdpyinfo}/bin/xdpyinfo"
-    substituteInPlace $out/bin/deco --replace "xdg-user-dir" "${xdg-user-dirs}/bin/xdg-user-dir"
+    substituteInPlace $out/bin/deco --replace-fail "/usr/bin/env scsh" "${scsh}/bin/scsh"
+    substituteInPlace $out/bin/deco --replace-fail "feh" "${feh}/bin/feh"
+    substituteInPlace $out/bin/deco --replace-fail "xdpyinfo" "${xorg.xdpyinfo}/bin/xdpyinfo"
+    substituteInPlace $out/bin/deco --replace-fail "xdg-user-dir" "${xdg-user-dirs}/bin/xdg-user-dir"
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/vedatechnologiesinc/deco";
     description = "Simple root image setter";
-    license = licenses.mit;
-    maintainers = [ maintainers.ebzzry ];
-    platforms = platforms.unix;
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.ebzzry ];
+    platforms = lib.platforms.unix;
     mainProgram = "deco";
   };
 
