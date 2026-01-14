From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] utm: switch to `finalAttrs`
Date: Wed, 14 Jan 2026 21:55:49 +0000
Message-ID: <480176.patch.20a6cad1d61f@nixpkgs.nixlore.dev>
In-Reply-To: <480176@nixpkgs.nixlore.dev>
References: <480176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480176/commits/20a6cad1d61f3811646d8968e3ea3d00dc99135f
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ut/utm/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ut/utm/package.nix b/pkgs/by-name/ut/utm/package.nix
index 4f5d4046c481..9ff5f1ad57a0 100644
--- a/pkgs/by-name/ut/utm/package.nix
+++ b/pkgs/by-name/ut/utm/package.nix
@@ -6,12 +6,12 @@
   stdenvNoCC,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "utm";
   version = "4.7.5";
 
   src = fetchurl {
-    url = "https://github.com/utmapp/UTM/releases/download/v${version}/UTM.dmg";
+    url = "https://github.com/utmapp/UTM/releases/download/v${finalAttrs.version}/UTM.dmg";
     hash = "sha256-qENck8+1+Lv+6ksTTPrRrGa2djK3XkOMY7GorgQ77w4=";
   };
 
@@ -61,7 +61,7 @@ stdenvNoCC.mkDerivation rec {
       See https://docs.getutm.app/ for more information.
     '';
     homepage = "https://mac.getutm.app/";
-    changelog = "https://github.com/utmapp/utm/releases/tag/v${version}";
+    changelog = "https://github.com/utmapp/utm/releases/tag/v${finalAttrs.version}";
     mainProgram = "UTM";
     license = lib.licenses.asl20;
     platforms = lib.platforms.darwin; # 11.3 is the minimum supported version as of UTM 4.
@@ -71,4 +71,4 @@ stdenvNoCC.mkDerivation rec {
       wegank
     ];
   };
-}
+})
