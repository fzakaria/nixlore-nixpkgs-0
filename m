From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fx-sh: platforms.all -> platforms.linux ++ platforms.darwin
Date: Sat, 05 Dec 2026 18:28:41 +0000
Message-ID: <598055.patch.c44b99a0071d@nixpkgs.nixlore.dev>
In-Reply-To: <598055@nixpkgs.nixlore.dev>
References: <598055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598055/commits/c44b99a0071d79d819f7169749d90004bbcd7878
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to installation page its only available on mac and linux:

https://fx.sh/docs/getting-started/installation
---
 pkgs/by-name/fx/fx-sh/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fx/fx-sh/package.nix b/pkgs/by-name/fx/fx-sh/package.nix
index 10f10b44fc14..42081faa73e7 100644
--- a/pkgs/by-name/fx/fx-sh/package.nix
+++ b/pkgs/by-name/fx/fx-sh/package.nix
@@ -36,6 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
       amadejkastelic
     ];
     mainProgram = "fx";
-    platforms = lib.platforms.all;
+    # TODO: Test support on other unix platforms
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
