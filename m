From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dosbox: fix darwin build
Date: Sat, 11 Apr 2026 21:51:09 +0000
Message-ID: <509098.patch.da000bc1fdf4@nixpkgs.nixlore.dev>
In-Reply-To: <509098@nixpkgs.nixlore.dev>
References: <509098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509098/commits/da000bc1fdf44da28670f2ce7a1cc341a8f243fa
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dosbox/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/dosbox/package.nix b/pkgs/by-name/do/dosbox/package.nix
index a9a22b0ee095..2cf425be2b94 100644
--- a/pkgs/by-name/do/dosbox/package.nix
+++ b/pkgs/by-name/do/dosbox/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     SDL
   ];
 
-  depsBuildBuild = [
+  depsBuildBuild = lib.optionals (!stdenv.buildPlatform.isDarwin) [
     binutils # build calls `ar`
   ];
 
