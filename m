From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] phpExtensions.memcached: drop superfluous configure flag
Date: Sun, 07 Jun 2026 18:10:58 +0000
Message-ID: <529215.patch.0c743500cbc0@nixpkgs.nixlore.dev>
In-Reply-To: <529215@nixpkgs.nixlore.dev>
References: <529215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529215/commits/0c743500cbc0bd3ec743c42b80370c7e5b3da857
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/memcached/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/memcached/default.nix b/pkgs/development/php-packages/memcached/default.nix
index fdbda0292e59..f2c5125dd677 100644
--- a/pkgs/development/php-packages/memcached/default.nix
+++ b/pkgs/development/php-packages/memcached/default.nix
@@ -24,12 +24,12 @@ buildPecl rec {
 
   configureFlags = [
     "--with-zlib-dir=${zlib.dev}"
-    "--with-libmemcached-dir=${libmemcached}"
   ];
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     cyrus_sasl
+    libmemcached
     zlib
   ];
 
