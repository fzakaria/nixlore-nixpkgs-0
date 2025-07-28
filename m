From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zsnes: switch to modern platforms list
Date: Mon, 28 Jul 2025 13:21:12 +0000
Message-ID: <429088.patch.c7a02b75f8b7@nixpkgs.nixlore.dev>
In-Reply-To: <429088@nixpkgs.nixlore.dev>
References: <429088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429088/commits/c7a02b75f8b766a874d5bfaecd2007da2c3af6bc
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsnes/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/zs/zsnes/package.nix b/pkgs/by-name/zs/zsnes/package.nix
index 837a275421c4..6e227599cc70 100644
--- a/pkgs/by-name/zs/zsnes/package.nix
+++ b/pkgs/by-name/zs/zsnes/package.nix
@@ -83,10 +83,7 @@ pkgsi686Linux.stdenv.mkDerivation {
     description = "Super Nintendo Entertainment System Emulator";
     license = lib.licenses.gpl2Plus;
     homepage = "https://www.zsnes.com";
-    platforms = [
-      "i686-linux"
-      "x86_64-linux"
-    ];
+    platforms = lib.intersectLists lib.platforms.linux lib.platforms.x86;
     mainProgram = "zsnes";
   };
 }
