From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/37] php.extensions.memprof: use `finalAttrs` pattern
Date: Thu, 19 Nov 2026 17:43:36 +0000
Message-ID: <590531.patch.b32f46fcc755@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/b32f46fcc7551a49697da362346e340db9095eae
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/memprof/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/php-packages/memprof/default.nix b/pkgs/development/php-packages/memprof/default.nix
index bdb1ae040c72..56ff8182706a 100644
--- a/pkgs/development/php-packages/memprof/default.nix
+++ b/pkgs/development/php-packages/memprof/default.nix
@@ -5,17 +5,14 @@
   judy,
 }:
 
-let
+buildPecl (finalAttrs: {
   version = "3.1.0";
-in
-buildPecl {
-  inherit version;
   pname = "memprof";
 
   src = fetchFromGitHub {
     owner = "arnaud-lb";
     repo = "php-memory-profiler";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-gq+txAU2Fw+Zm1aIu0lwPUHRqtccNcHFpp0fm3f7BnQ=";
   };
 
@@ -29,10 +26,10 @@ buildPecl {
   doCheck = true;
 
   meta = {
-    changelog = "https://github.com/arnaud-lb/php-memory-profiler/releases/tag/${version}";
+    changelog = "https://github.com/arnaud-lb/php-memory-profiler/releases/tag/${finalAttrs.version}";
     description = "Memory profiler for PHP. Helps finding memory leaks in PHP scripts";
     homepage = "https://github.com/arnaud-lb/php-memory-profiler";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
