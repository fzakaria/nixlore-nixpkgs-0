From: "Antoine Cotten" <hello@acotten.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fuzzel: search for pixmaps in /run/current-system
Date: Mon, 11 May 2026 15:03:40 +0000
Message-ID: <519051.patch.417d5a4f81a2@nixpkgs.nixlore.dev>
In-Reply-To: <519051@nixpkgs.nixlore.dev>
References: <519051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519051/commits/417d5a4f81a202490cc768938a6d5a17aa17fd30
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since version 1.12.0, fuzzel no longer looks for icons in the pixmaps
sub-directory of each XDG data dir[1][2].

This commit appends /run/current-system/sw/share/pixmaps to the list of
searched directories, so that NixOS' pixmaps icons can be displayed
along with the ones from non-NixOS distros.

[1]: https://codeberg.org/dnkl/fuzzel/commit/e071a61937234e27af20b06170d0c36a67d3203d
[2]: https://codeberg.org/dnkl/fuzzel/commit/07d77fd0ffce39c81fd315b7db4ac79fb5ecf356
---
 pkgs/by-name/fu/fuzzel/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/fu/fuzzel/package.nix b/pkgs/by-name/fu/fuzzel/package.nix
index 5daea3dd9a1c..54c0a00f869b 100644
--- a/pkgs/by-name/fu/fuzzel/package.nix
+++ b/pkgs/by-name/fu/fuzzel/package.nix
@@ -70,6 +70,12 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonOption "svg-backend" (if svgSupport then svgBackend else "none"))
   ];
 
+  postPatch = ''
+    substituteInPlace icon.c \
+      --replace-fail '"/usr/share/pixmaps", NULL' \
+                     '"/usr/share/pixmaps", "/run/current-system/sw/share/pixmaps", NULL'
+  '';
+
   meta = {
     changelog = "https://codeberg.org/dnkl/fuzzel/releases/tag/${finalAttrs.version}";
     description = "Wayland-native application launcher, similar to rofi’s drun mode";
