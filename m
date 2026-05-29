From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tiledb: remove postInstall rpath hack on darwin
Date: Fri, 29 May 2026 09:23:25 +0000
Message-ID: <525497.patch.0beec90b1c61@nixpkgs.nixlore.dev>
In-Reply-To: <525497@nixpkgs.nixlore.dev>
References: <525497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525497/commits/0beec90b1c61d7636fe3e51f67352ea7065db892
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tiledb/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ti/tiledb/package.nix b/pkgs/by-name/ti/tiledb/package.nix
index 5ce2f311116a..82934b5d57df 100644
--- a/pkgs/by-name/ti/tiledb/package.nix
+++ b/pkgs/by-name/ti/tiledb/package.nix
@@ -124,10 +124,6 @@ stdenv.mkDerivation (finalAttrs: {
     "doc"
   ];
 
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    install_name_tool -add_rpath ${onetbb}/lib $out/lib/libtiledb.dylib
-  '';
-
   meta = {
     description = "Allows you to manage massive dense and sparse multi-dimensional array data";
     homepage = "https://github.com/TileDB-Inc/TileDB";
