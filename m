From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fbc: use finalAttrs
Date: Sun, 01 Nov 2026 13:54:53 +0000
Message-ID: <581768.patch.9c789862e655@nixpkgs.nixlore.dev>
In-Reply-To: <581768@nixpkgs.nixlore.dev>
References: <581768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581768/commits/9c789862e6551d9d6e3d149ce28f97e4b1abaa53
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fb/fbc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fb/fbc/package.nix b/pkgs/by-name/fb/fbc/package.nix
index d93c12521333..e24fc84d63ad 100644
--- a/pkgs/by-name/fb/fbc/package.nix
+++ b/pkgs/by-name/fb/fbc/package.nix
@@ -13,13 +13,13 @@
   ncurses,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "fbc";
   version = "1.10.1";
 
   src = fetchzip {
     # Bootstrap tarball has sources pretranslated from FreeBASIC to C
-    url = "https://github.com/freebasic/fbc/releases/download/${version}/FreeBASIC-${version}-source-bootstrap.tar.xz";
+    url = "https://github.com/freebasic/fbc/releases/download/${finalAttrs.version}/FreeBASIC-${finalAttrs.version}-source-bootstrap.tar.xz";
     hash = "sha256-LBROv3m1DrEfSStMbNuLC+fldYNfSS+D09bJyNMNPP0=";
   };
 
@@ -145,4 +145,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ OPNA2608 ];
     platforms = with lib.platforms; windows ++ linux;
   };
-}
+})
