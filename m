From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/37] php.extensions.spx: use `finalAttrs` pattern
Date: Thu, 19 Nov 2026 17:43:48 +0000
Message-ID: <590531.patch.d8b614303947@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/d8b6143039471793b48b00ccc941511ea7f5cf00
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/spx/default.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/php-packages/spx/default.nix b/pkgs/development/php-packages/spx/default.nix
index 404daf163419..aa073a86c688 100644
--- a/pkgs/development/php-packages/spx/default.nix
+++ b/pkgs/development/php-packages/spx/default.nix
@@ -6,17 +6,14 @@
   zlib,
 }:
 
-let
-  version = "0.4.22";
-in
-buildPecl {
-  inherit version;
+buildPecl (finalAttrs: {
   pname = "spx";
+  version = "0.4.22";
 
   src = fetchFromGitHub {
     owner = "NoiseByNorthwest";
     repo = "php-spx";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-P53g/o4i+QETWdErZaGA3AREvnr8kL9h0B1BMQlKdFA=";
   };
 
@@ -27,10 +24,10 @@ buildPecl {
 
   meta = {
     broken = lib.versionAtLeast php.version "8.6";
-    changelog = "https://github.com/NoiseByNorthwest/php-spx/releases/tag/v${version}";
+    changelog = "https://github.com/NoiseByNorthwest/php-spx/releases/tag/v${finalAttrs.version}";
     description = "Simple & straight-to-the-point PHP profiling extension with its built-in web UI";
     homepage = "https://github.com/NoiseByNorthwest/php-spx";
     license = lib.licenses.php301;
     maintainers = with lib.maintainers; [ piotrkwiecinski ];
   };
-}
+})
