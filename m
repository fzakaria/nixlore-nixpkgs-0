From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] glycin-loaders: consistently use `lib.mesonBool`
Date: Wed, 25 Mar 2026 13:39:57 +0000
Message-ID: <503377.patch.f527f6d8a87c@nixpkgs.nixlore.dev>
In-Reply-To: <503377@nixpkgs.nixlore.dev>
References: <503377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503377/commits/f527f6d8a87c64a49dfda35068a530c4996a5c6a
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glycin-loaders/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gl/glycin-loaders/package.nix b/pkgs/by-name/gl/glycin-loaders/package.nix
index 329c0d47ec01..8d1998e1c3b4 100644
--- a/pkgs/by-name/gl/glycin-loaders/package.nix
+++ b/pkgs/by-name/gl/glycin-loaders/package.nix
@@ -71,11 +71,11 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   mesonFlags = [
-    "-Dglycin-loaders=true"
-    "-Dglycin-thumbnailer=false"
-    "-Dlibglycin=false"
-    "-Dlibglycin-gtk4=false"
-    "-Dvapi=false"
+    (lib.mesonBool "glycin-loaders" true)
+    (lib.mesonBool "glycin-thumbnailer" false)
+    (lib.mesonBool "libglycin" false)
+    (lib.mesonBool "libglycin-gtk4" false)
+    (lib.mesonBool "vapi" false)
     (lib.mesonBool "tests" finalAttrs.finalPackage.doCheck)
     (lib.mesonOption "loaders" (
       lib.concatMapStringsSep "," (loader: "glycin-${loader}") enabledLoaders
