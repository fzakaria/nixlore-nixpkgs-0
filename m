From: "Ralph Seichter" <github@seichter.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dante: Add CFLAGS config
Date: Sat, 25 Apr 2026 02:53:35 +0000
Message-ID: <513252.patch.ead3fdce674b@nixpkgs.nixlore.dev>
In-Reply-To: <513252@nixpkgs.nixlore.dev>
References: <513252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513252/commits/ead3fdce674b6182b2e44454e465b90d8677de9a
X-GitHub-Login: rseichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Address #511329 (Darwin regressions from autoconf update)
---
 pkgs/by-name/da/dante/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/da/dante/package.nix b/pkgs/by-name/da/dante/package.nix
index bf0d9fe10c0e..0f37ff5760b2 100644
--- a/pkgs/by-name/da/dante/package.nix
+++ b/pkgs/by-name/da/dante/package.nix
@@ -37,7 +37,10 @@ stdenv.mkDerivation (finalAttrs: {
     if !stdenv.hostPlatform.isDarwin then
       [ "--with-libc=libc.so.6" ]
     else
-      [ "--with-libc=libc${stdenv.hostPlatform.extensions.sharedLibrary}" ];
+      [
+        "--with-libc=libc${stdenv.hostPlatform.extensions.sharedLibrary}"
+        "CFLAGS=-std=gnu17"
+      ];
 
   dontAddDisableDepTrack = stdenv.hostPlatform.isDarwin;
 
