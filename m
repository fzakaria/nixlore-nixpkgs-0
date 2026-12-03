From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] highscore-mupen64plus: link data files
Date: Thu, 03 Dec 2026 17:17:02 +0000
Message-ID: <597118.patch.62d7ba777583@nixpkgs.nixlore.dev>
In-Reply-To: <597118@nixpkgs.nixlore.dev>
References: <597118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597118/commits/62d7ba7775833eb20e4aad83574a38fa7b28bed1
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/hi/highscore-mupen64plus/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hi/highscore-mupen64plus/package.nix b/pkgs/by-name/hi/highscore-mupen64plus/package.nix
index 7a060a14e324..d489d2b1bbfc 100644
--- a/pkgs/by-name/hi/highscore-mupen64plus/package.nix
+++ b/pkgs/by-name/hi/highscore-mupen64plus/package.nix
@@ -53,7 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   postInstall = ''
-    mkdir -p $out/lib/mupen64plus
+    mkdir -p $out/lib/mupen64plus $out/share
+    ln -s ${mupen64plus}/share/mupen64plus $out/share/
     ln -sf ${mupen64plus}/lib/*.so* $out/lib/
     ln -sf ${mupen64plus}/lib/mupen64plus/*.so* $out/lib/mupen64plus/
     ln -sf ${gliden64}/lib/mupen64plus/*.so* $out/lib/mupen64plus/
