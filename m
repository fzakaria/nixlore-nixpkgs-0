From: "Lucius Hu" <1222865+lebensterben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catppuccin: add delta
Date: Wed, 17 Jun 2026 02:54:24 +0000
Message-ID: <532524.patch.d38f54039b2e@nixpkgs.nixlore.dev>
In-Reply-To: <532524@nixpkgs.nixlore.dev>
References: <532524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532524/commits/d38f54039b2e7cdfdfb0c8ceb007e3d32fd4b75a
X-GitHub-Login: lebensterben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catppuccin/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/ca/catppuccin/package.nix b/pkgs/by-name/ca/catppuccin/package.nix
index d38502cc5d7f..7f35e06af773 100644
--- a/pkgs/by-name/ca/catppuccin/package.nix
+++ b/pkgs/by-name/ca/catppuccin/package.nix
@@ -4,6 +4,7 @@ let
     "bat"
     "bottom"
     "btop"
+    "delta"
     "element"
     "grub"
     "hyprland"
@@ -90,6 +91,14 @@ let
       hash = "sha256-mEGZwScVPWGu+Vbtddc/sJ+mNdD2kKienGZVUcTSl+c=";
     };
 
+    delta = fetchFromGitHub {
+      name = "delta";
+      owner = "catppuccin";
+      repo = "delta";
+      rev = "011516f5d14f66b771b3e716f29c77231e008c74";
+      hash = "sha256-lztkxX9O41YossvRzpR7tqxMhDNT1Efy2JvkCwtsiXQ=";
+    };
+
     element = fetchFromGitHub {
       name = "element";
       owner = "catppuccin";
@@ -268,6 +277,11 @@ lib.checkListOfEnum "${pname}: variant" validVariants [ variant ] lib.checkListO
       mkdir -p "$out/bottom"
       cp "${sources.bottom}/themes/${variant}.toml" "$out/bottom"
 
+    ''
+    + lib.optionalString (lib.elem "delta" themeList) ''
+      mkdir -p "$out/delta"
+      cp "${sources.delta}/catppuccin.gitconfig" "$out/delta"
+
     ''
     + lib.optionalString (lib.elem "element" themeList) ''
       mkdir -p "$out/element"
