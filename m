From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/37] php.extensions.openswoole: use `finalAttrs` pattern
Date: Thu, 19 Nov 2026 17:43:39 +0000
Message-ID: <590531.patch.153278ccc430@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/153278ccc430dc4be810b634f0de033179dcf998
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/php-packages/openswoole/default.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/php-packages/openswoole/default.nix b/pkgs/development/php-packages/openswoole/default.nix
index 906c78269759..be0cafc2f480 100644
--- a/pkgs/development/php-packages/openswoole/default.nix
+++ b/pkgs/development/php-packages/openswoole/default.nix
@@ -8,24 +8,21 @@
   php,
 }:
 
-let
-  version = "26.11.0";
-in
-buildPecl {
-  inherit version;
+buildPecl (finalAttrs: {
   pname = "openswoole";
+  version = "26.11.0";
 
   src = fetchFromGitHub {
     owner = "openswoole";
     repo = "swoole-src";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-EGCAqlgFRVGBYNXxwK9qPFC4OcgUX/9hYSNyAX2CjLM=";
   };
 
   buildInputs = [ pcre2 ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ valgrind ];
 
   meta = {
-    changelog = "https://github.com/openswoole/swoole-src/releases/tag/v${version}";
+    changelog = "https://github.com/openswoole/swoole-src/releases/tag/v${finalAttrs.version}";
     description = "Coroutine-based concurrency library and high performance programmatic server for PHP";
     homepage = "https://www.openswoole.com/";
     license = lib.licenses.asl20;
@@ -37,4 +34,4 @@ buildPecl {
     teams = [ lib.teams.php ];
     broken = lib.versionOlder php.version "8.3";
   };
-}
+})
