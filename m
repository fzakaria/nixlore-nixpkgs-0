From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libcdio-paranoia: drop `--disable-cd-version-script` on Darwin
Date: Sun, 26 Apr 2026 10:01:53 +0000
Message-ID: <513650.patch.138a97c79309@nixpkgs.nixlore.dev>
In-Reply-To: <513650@nixpkgs.nixlore.dev>
References: <513650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513650/commits/138a97c79309130d7c29e6d66bf292f1a5b0081c
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was added in 285ef9be090dbe5779e0439d2dfa949a5a829acf to fix the
build on Darwin but it is no longer necessary.
---
 pkgs/by-name/li/libcdio-paranoia/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcdio-paranoia/package.nix b/pkgs/by-name/li/libcdio-paranoia/package.nix
index e038b76cd8f0..b836352918c8 100644
--- a/pkgs/by-name/li/libcdio-paranoia/package.nix
+++ b/pkgs/by-name/li/libcdio-paranoia/package.nix
@@ -32,8 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [
     "CFLAGS=-std=gnu17"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ "--disable-ld-version-script" ];
+  ];
 
   meta = {
     description = "CD paranoia on top of libcdio";
