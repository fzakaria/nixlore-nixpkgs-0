From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nginx: drop noSourceRefs
Date: Tue, 08 Sep 2026 11:58:13 +0000
Message-ID: <561233.patch.4f211ad163d2@nixpkgs.nixlore.dev>
In-Reply-To: <561233@nixpkgs.nixlore.dev>
References: <561233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561233/commits/4f211ad163d25e3cc0fe18cd65339597b64cb108
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

8d6d3999f98c (#545717) started copying modules into the build directory
before configure runs, so no module source path reaches the binary
anymore and there has been nothing to strip since.

Assisted-by: Claude:claude-fable-5-1
---
 pkgs/servers/http/nginx/generic.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index c5bc14767df6..fe06551e4b8f 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -13,7 +13,6 @@ outer@{
   nixosTests,
   installShellFiles,
   replaceVars,
-  removeReferencesTo,
   gd,
   geoip,
   perl,
@@ -92,7 +91,6 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     installShellFiles
-    removeReferencesTo
   ]
   ++ nativeBuildInputs;
 
@@ -292,9 +290,6 @@ stdenv.mkDerivation {
 
   postInstall =
     let
-      noSourceRefs = lib.concatMapStrings (
-        m: "remove-references-to -t ${m.src} $(readlink -fn $out/bin/nginx)\n"
-      ) modules;
       dynamicPost = lib.optionalString (dynamicModules != [ ]) ''
         shopt -s nullglob
         sofiles=("$out"/modules/*.so)
@@ -306,7 +301,7 @@ stdenv.mkDerivation {
         printf 'load_module %s;\n' "''${sofiles[@]}" > "$out/etc/nginx/dynamic-modules.conf"
       '';
     in
-    postInstall + noSourceRefs + dynamicPost;
+    postInstall + dynamicPost;
 
   passthru = {
     inherit modules dynamicModules;
