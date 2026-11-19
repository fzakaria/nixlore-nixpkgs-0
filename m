From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/37] php.extensions.meminfo: use `finalAttrs` pattern
Date: Thu, 19 Nov 2026 17:43:35 +0000
Message-ID: <590531.patch.c2589bad3015@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/c2589bad301568d77dcbc39d8518dbcaa5ba28e0
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/meminfo/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/php-packages/meminfo/default.nix b/pkgs/development/php-packages/meminfo/default.nix
index 0d2d83153be6..d8bcf94f3097 100644
--- a/pkgs/development/php-packages/meminfo/default.nix
+++ b/pkgs/development/php-packages/meminfo/default.nix
@@ -5,7 +5,7 @@
   nix-update-script,
 }:
 
-buildPecl rec {
+buildPecl (finalAttrs: {
   version = "1.1.1-unstable-2022-03-25";
   pname = "meminfo";
 
@@ -16,7 +16,7 @@ buildPecl rec {
     hash = "sha256-MO+B+ZNg6OAnxkOtdA15o+G41XbsG1N1WBz7thMCjck=";
   };
 
-  sourceRoot = "${src.name}/extension";
+  sourceRoot = "${finalAttrs.src.name}/extension";
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
@@ -26,4 +26,4 @@ buildPecl rec {
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
