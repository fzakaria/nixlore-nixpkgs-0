From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unrar: 7.1.9 -> 7.1.10
Date: Sat, 02 Aug 2025 20:46:02 +0000
Message-ID: <430474.patch.cb292234eba1@nixpkgs.nixlore.dev>
In-Reply-To: <430474@nixpkgs.nixlore.dev>
References: <430474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430474/commits/cb292234eba1de00c636e184bff11c02a53300f0
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unrar/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/un/unrar/package.nix b/pkgs/by-name/un/unrar/package.nix
index 4cd237e284c5..24e9dee0d0ad 100644
--- a/pkgs/by-name/un/unrar/package.nix
+++ b/pkgs/by-name/un/unrar/package.nix
@@ -6,12 +6,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "unrar";
-  version = "7.1.9";
+  version = "7.1.10";
 
   src = fetchzip {
     url = "https://www.rarlab.com/rar/unrarsrc-${finalAttrs.version}.tar.gz";
     stripRoot = false;
-    hash = "sha256-CkeE97RcEyCwOX4NKZG2d63ZvxsYFN8Y1swJ9ODb8sk=";
+    hash = "sha256-qUqUJ7NZyF+/skmdYMeE+u6KoHswcJvQSnRQ8rAKXp8=";
   };
 
   sourceRoot = finalAttrs.src.name;
@@ -34,8 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preBuild
 
     cp -a unrar libunrar
-    make -C libunrar lib
-    make -C unrar -j1
+    make -C libunrar lib -j$NIX_BUILD_CORES
+    make -C unrar -j$NIX_BUILD_CORES
 
     runHook postBuild
   '';
