From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.openswoole: 26.2.0 -> 26.11.0
Date: Thu, 19 Nov 2026 14:39:37 +0000
Message-ID: <590485.patch.162694fd855a@nixpkgs.nixlore.dev>
In-Reply-To: <590485@nixpkgs.nixlore.dev>
References: <590485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590485/commits/162694fd855aeef4d7346751be9ff8b13737f2d8
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/openswoole/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/php-packages/openswoole/default.nix b/pkgs/development/php-packages/openswoole/default.nix
index a8feb286042c..906c78269759 100644
--- a/pkgs/development/php-packages/openswoole/default.nix
+++ b/pkgs/development/php-packages/openswoole/default.nix
@@ -9,7 +9,7 @@
 }:
 
 let
-  version = "26.2.0";
+  version = "26.11.0";
 in
 buildPecl {
   inherit version;
@@ -19,7 +19,7 @@ buildPecl {
     owner = "openswoole";
     repo = "swoole-src";
     tag = "v${version}";
-    hash = "sha256-fTr7CuWZt902YnTtEriWL8wjHni71N/u5upJqY+UvYs=";
+    hash = "sha256-EGCAqlgFRVGBYNXxwK9qPFC4OcgUX/9hYSNyAX2CjLM=";
   };
 
   buildInputs = [ pcre2 ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ valgrind ];
@@ -35,6 +35,6 @@ buildPecl {
       You can use the sync or async, Coroutine API to write whole applications or create thousands of light weight Coroutines within one Linux process.
     '';
     teams = [ lib.teams.php ];
-    broken = lib.versionOlder php.version "8.3" || lib.versionAtLeast php.version "8.6";
+    broken = lib.versionOlder php.version "8.3";
   };
 }
