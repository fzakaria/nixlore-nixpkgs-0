From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] catppuccin: add palette
Date: Thu, 13 Nov 2025 14:19:51 +0000
Message-ID: <461262.patch.575b7bc370d9@nixpkgs.nixlore.dev>
In-Reply-To: <461262@nixpkgs.nixlore.dev>
References: <461262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461262/commits/575b7bc370d91094dea925b7470b417feaaa4f80
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catppuccin/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/ca/catppuccin/package.nix b/pkgs/by-name/ca/catppuccin/package.nix
index d6ae9a5e091a..083d24891109 100644
--- a/pkgs/by-name/ca/catppuccin/package.nix
+++ b/pkgs/by-name/ca/catppuccin/package.nix
@@ -11,6 +11,7 @@ let
     "kvantum"
     "lazygit"
     "lxqt"
+    "palette"
     "plymouth"
     "qt5ct"
     "refind"
@@ -144,6 +145,14 @@ let
       hash = "sha256-3TuUkOwk6BSc7BnLnTowGAkSlNTOtGTRlEcjJ6MNJ5g=";
     };
 
+    palette = fetchFromGitHub {
+      name = "palette";
+      owner = "catppuccin";
+      repo = "palette";
+      rev = "0df7db6fe201b437d91e7288fa22807bb0e44701";
+      hash = "sha256-R52Q1FVAclvBk7xNgj/Jl+GPCIbORNf6YbJ1nxH3Gzs=";
+    };
+
     plymouth = fetchFromGitHub {
       name = "plymouth";
       owner = "catppuccin";
@@ -287,6 +296,11 @@ lib.checkListOfEnum "${pname}: variant" validVariants [ variant ] lib.checkListO
       mkdir -p "$out/share/lxqt/themes/catppuccin-${variant}"
       cp -r "${sources.lxqt}/src/catppuccin-${variant}/"* "$out/share/lxqt/themes/catppuccin-${variant}"
 
+    ''
+    + lib.optionalString (lib.elem "palette" themeList) ''
+      mkdir -p "$out/palette"
+      cp "${sources.palette}/palette.json" "$out/palette"
+
     ''
     + lib.optionalString (lib.elem "plymouth" themeList) ''
       mkdir -p "$out/share/plymouth/themes/catppuccin-${variant}"
