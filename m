From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libhwy: allow Windows evaluation
Date: Fri, 02 Jan 2026 20:15:21 +0000
Message-ID: <476355.patch.d4ab772c097a@nixpkgs.nixlore.dev>
In-Reply-To: <476355@nixpkgs.nixlore.dev>
References: <476355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476355/commits/d4ab772c097a7b4ae2f6ce98c7d9dcecdae6659e
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MSYS2 ships highway for mingw-w64, so allow evaluation for Windows/MinGW in meta.platforms.
---
 pkgs/by-name/li/libhwy/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libhwy/package.nix b/pkgs/by-name/li/libhwy/package.nix
index cf30a6fe94d5..d27ec0a81b75 100644
--- a/pkgs/by-name/li/libhwy/package.nix
+++ b/pkgs/by-name/li/libhwy/package.nix
@@ -89,7 +89,8 @@ stdenv.mkDerivation rec {
       asl20
       bsd3
     ];
-    platforms = lib.platforms.unix;
+    # MSYS2 ships highway for mingw-w64; allow evaluation for Windows/MinGW.
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
     maintainers = with lib.maintainers; [ zhaofengli ];
   };
 }
