From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] kdePackages.kfilemetadata: add darwin support
Date: Sun, 09 Aug 2026 16:05:09 +0000
Message-ID: <550837.patch.8b801d01fdef@nixpkgs.nixlore.dev>
In-Reply-To: <550837@nixpkgs.nixlore.dev>
References: <550837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550837/commits/8b801d01fdefc0ee36f30bb692c384e9e2fc1c17
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/frameworks/kfilemetadata/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/kde/frameworks/kfilemetadata/default.nix b/pkgs/kde/frameworks/kfilemetadata/default.nix
index 9bd377380c18..3f6c5bbbe608 100644
--- a/pkgs/kde/frameworks/kfilemetadata/default.nix
+++ b/pkgs/kde/frameworks/kfilemetadata/default.nix
@@ -8,6 +8,8 @@
   kconfig,
   kdegraphics-mobipocket,
   libappimage,
+  lib,
+  stdenv,
 }:
 mkKdeDerivation {
   pname = "kfilemetadata";
@@ -18,12 +20,14 @@ mkKdeDerivation {
 
   extraNativeBuildInputs = [ pkg-config ];
   extraBuildInputs = [
-    attr
     ebook_tools
     exiv2
     ffmpeg
     kconfig
     kdegraphics-mobipocket
+  ]
+  ++ lib.filter (lib.meta.availableOn stdenv.hostPlatform) [
     libappimage
+    attr
   ];
 }
