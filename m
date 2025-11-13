From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] catppuccin: order parts in installPhase
Date: Thu, 13 Nov 2025 14:19:52 +0000
Message-ID: <461262.patch.e86d9f0d5d2b@nixpkgs.nixlore.dev>
In-Reply-To: <461262@nixpkgs.nixlore.dev>
References: <461262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461262/commits/e86d9f0d5d2b903c8b79098e7b68be3a9effbeac
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catppuccin/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ca/catppuccin/package.nix b/pkgs/by-name/ca/catppuccin/package.nix
index 083d24891109..412ffa42f47d 100644
--- a/pkgs/by-name/ca/catppuccin/package.nix
+++ b/pkgs/by-name/ca/catppuccin/package.nix
@@ -312,17 +312,17 @@ lib.checkListOfEnum "${pname}: variant" validVariants [ variant ] lib.checkListO
       mkdir -p "$out/qt5ct"
       cp "${sources.qt5ct}/themes/catppuccin-${variant}-${accent}.conf" "$out/qt5ct"
 
-    ''
-    + lib.optionalString (lib.elem "rofi" themeList) ''
-      mkdir -p "$out/rofi"
-      cp "${sources.rofi}/themes/catppuccin-${variant}.rasi" "$out/rofi"
-
     ''
     + lib.optionalString (lib.elem "refind" themeList) ''
       mkdir -p "$out/refind/assets"
       cp "${sources.refind}/${variant}.conf" "$out/refind"
       cp -r "${sources.refind}/assets/${variant}" "$out/refind/assets"
 
+    ''
+    + lib.optionalString (lib.elem "rofi" themeList) ''
+      mkdir -p "$out/rofi"
+      cp "${sources.rofi}/themes/catppuccin-${variant}.rasi" "$out/rofi"
+
     ''
     + lib.optionalString (lib.elem "starship" themeList) ''
       mkdir -p "$out/starship"
