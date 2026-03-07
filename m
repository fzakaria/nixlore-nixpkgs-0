From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] phpExtensions.openswoole: disable for php < 8.3, enable for php 8.5
Date: Sat, 07 Mar 2026 09:46:19 +0000
Message-ID: <497505.patch.184b05012c90@nixpkgs.nixlore.dev>
In-Reply-To: <497505@nixpkgs.nixlore.dev>
References: <497505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497505/commits/184b05012c90300739953460f0e0470de925a265
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openswoole 26.x dropped support for PHP 8.2 and older, and now
supports PHP 8.5.
---
 pkgs/development/php-packages/openswoole/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/openswoole/default.nix b/pkgs/development/php-packages/openswoole/default.nix
index 865979da3efc..f3919b0272a4 100644
--- a/pkgs/development/php-packages/openswoole/default.nix
+++ b/pkgs/development/php-packages/openswoole/default.nix
@@ -35,6 +35,6 @@ buildPecl {
       You can use the sync or async, Coroutine API to write whole applications or create thousands of light weight Coroutines within one Linux process.
     '';
     teams = [ lib.teams.php ];
-    broken = lib.versionOlder php.version "8.2" || lib.versionAtLeast php.version "8.5";
+    broken = lib.versionOlder php.version "8.3";
   };
 }
