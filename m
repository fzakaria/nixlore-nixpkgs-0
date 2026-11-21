From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gargoyle: enable agility, level9 and magnetic on darwin
Date: Sat, 21 Nov 2026 17:19:20 +0000
Message-ID: <591382.patch.f52e9157b931@nixpkgs.nixlore.dev>
In-Reply-To: <591382@nixpkgs.nixlore.dev>
References: <591382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591382/commits/f52e9157b9312e08148911d2eb1495ba7ed3cbaa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 141d000f2685f942ed78600617aab5d0fcf9061c)
---
 pkgs/by-name/ga/gargoyle/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ga/gargoyle/package.nix b/pkgs/by-name/ga/gargoyle/package.nix
index 4c950606e191..4d21d65e2702 100644
--- a/pkgs/by-name/ga/gargoyle/package.nix
+++ b/pkgs/by-name/ga/gargoyle/package.nix
@@ -74,10 +74,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "INTERFACE" "QT")
     (lib.cmakeFeature "SOUND" "QT")
     (lib.cmakeBool "WITH_QT6" true)
-    # fatal error: 'macglk_startup.h' file not found
-    (lib.cmakeBool "WITH_AGILITY" (!stdenv.hostPlatform.isDarwin))
-    (lib.cmakeBool "WITH_LEVEL9" (!stdenv.hostPlatform.isDarwin))
-    (lib.cmakeBool "WITH_MAGNETIC" (!stdenv.hostPlatform.isDarwin))
   ];
 
   meta = {
