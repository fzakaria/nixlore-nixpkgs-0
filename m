From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wiredtiger: fix eval
Date: Sat, 04 Apr 2026 10:44:51 +0000
Message-ID: <506566.patch.a78017f53bf0@nixpkgs.nixlore.dev>
In-Reply-To: <506566@nixpkgs.nixlore.dev>
References: <506566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506566/commits/a78017f53bf0e575f4de197443221b13439c8ea7
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Environment variables must be strings, booleans or integers.
---
 pkgs/by-name/wi/wiredtiger/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/wiredtiger/package.nix b/pkgs/by-name/wi/wiredtiger/package.nix
index af3623f00816..def3c54cbb56 100644
--- a/pkgs/by-name/wi/wiredtiger/package.nix
+++ b/pkgs/by-name/wi/wiredtiger/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
   ];
 
-  env.NIX_CFLAGS_COMPILE = [ "-Wno-array-bounds" ];
+  env.NIX_CFLAGS_COMPILE = "-Wno-array-bounds";
 
   passthru.updateScript = nix-update-script { };
 
