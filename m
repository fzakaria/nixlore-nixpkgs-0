From: =?utf-8?q?=E6=B3=A5=E9=B0=8D?= <Holiu618@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-m17n: modernize, add Holiu618 as maintainer
Date: Fri, 06 Nov 2026 10:45:53 +0000
Message-ID: <583967.patch.27c64daa692a@nixpkgs.nixlore.dev>
In-Reply-To: <583967@nixpkgs.nixlore.dev>
References: <583967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583967/commits/27c64daa692ad1f5e75c5c3a91e150cc1bdf87e1
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-m17n/package.nix | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-m17n/package.nix b/pkgs/by-name/fc/fcitx5-m17n/package.nix
index 7a2bbe11052e..ea1f36e4b98e 100644
--- a/pkgs/by-name/fc/fcitx5-m17n/package.nix
+++ b/pkgs/by-name/fc/fcitx5-m17n/package.nix
@@ -10,16 +10,17 @@
   m17n_db,
   gettext,
   nixosTests,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "fcitx5-m17n";
   version = "5.1.8";
 
   src = fetchFromGitHub {
     owner = "fcitx";
-    repo = pname;
-    rev = version;
+    repo = finalAttrs.pname;
+    tag = finalAttrs.version;
     hash = "sha256-jjwgTC1B+9fhvj0nau/pkA4l4gAzSTCSf+a9u5Kq3jA=";
   };
 
@@ -31,20 +32,29 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    kdePackages.extra-cmake-modules
     fcitx5
     m17n_db
     m17n_lib
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   passthru.tests = {
     inherit (nixosTests) fcitx5;
   };
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "m17n support for Fcitx5";
     homepage = "https://github.com/fcitx/fcitx5-m17n";
     license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ Technical27 ];
+    maintainers = with lib.maintainers; [
+      Technical27
+      Holiu618
+    ];
     platforms = lib.platforms.linux;
   };
-}
+})
