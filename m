From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] gnome-commander: fix build by temporarily disable gtest
Date: Sun, 03 Aug 2025 14:39:09 +0000
Message-ID: <430657.patch.d4e87784e014@nixpkgs.nixlore.dev>
In-Reply-To: <430657@nixpkgs.nixlore.dev>
References: <430657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430657/commits/d4e87784e01453c3b50ca9c9fe759a51b3ab0441
X-GitHub-Login: fcodes0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-commander/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnome-commander/package.nix b/pkgs/by-name/gn/gnome-commander/package.nix
index faab9a0cfadf..d714f1ea93c4 100644
--- a/pkgs/by-name/gn/gnome-commander/package.nix
+++ b/pkgs/by-name/gn/gnome-commander/package.nix
@@ -53,9 +53,14 @@ stdenv.mkDerivation (finalAttrs: {
     taglib
     poppler
     samba
-    gtest
   ];
 
+  mesonFlags = [ (lib.mesonEnable "tests" finalAttrs.finalPackage.doCheck) ];
+
+  checkInputs = [ gtest ];
+
+  doCheck = false; # gtest requires C/C++17 but the project is written in C/C++11
+
   meta = {
     description = "Fast and powerful twin-panel file manager for the Linux desktop";
     homepage = "https://gcmd.github.io";
