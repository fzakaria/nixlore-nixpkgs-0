From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] kitty-bin: use _7zz unpack hook
Date: Fri, 11 Sep 2026 02:41:03 +0000
Message-ID: <562093.patch.79ad09776a4c@nixpkgs.nixlore.dev>
In-Reply-To: <562093@nixpkgs.nixlore.dev>
References: <562093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562093/commits/79ad09776a4cfaaff0c8c395691f2e1b2e6d4d1c
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The _7zz unpack hook now passes -sns- -snld by default.
---
 pkgs/by-name/ki/kitty-bin/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ki/kitty-bin/package.nix b/pkgs/by-name/ki/kitty-bin/package.nix
index 66438722447a..5a4bcfd581c6 100644
--- a/pkgs/by-name/ki/kitty-bin/package.nix
+++ b/pkgs/by-name/ki/kitty-bin/package.nix
@@ -18,10 +18,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-+AT1juS2nHb4TrMoHhQHSCaaY/P0qBYBWo3sKgbSsZU=";
   };
 
-  # undmg can't read the APFS dmg; -snld keeps the .app's symlinks intact.
   nativeBuildInputs = [ _7zz ];
   sourceRoot = ".";
-  unpackCmd = "7zz x -snld $curSrc";
 
   installPhase = ''
     runHook preInstall
