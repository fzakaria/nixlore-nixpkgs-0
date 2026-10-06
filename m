From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php86Extensions.memcached: mark broken
Date: Tue, 06 Oct 2026 20:12:47 +0000
Message-ID: <571019.patch.cfe9dc40957e@nixpkgs.nixlore.dev>
In-Reply-To: <571019@nixpkgs.nixlore.dev>
References: <571019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571019/commits/cfe9dc40957e07a439acef2cbbc853f978120c28
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/memcached/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/php-packages/memcached/default.nix b/pkgs/development/php-packages/memcached/default.nix
index f2c5125dd677..660fa5136498 100644
--- a/pkgs/development/php-packages/memcached/default.nix
+++ b/pkgs/development/php-packages/memcached/default.nix
@@ -34,6 +34,7 @@ buildPecl rec {
   ];
 
   meta = {
+    broken = lib.versionAtLeast php.version "8.6";
     description = "PHP extension for interfacing with memcached via libmemcached library";
     license = lib.licenses.php301;
     homepage = "https://github.com/php-memcached-dev/php-memcached";
