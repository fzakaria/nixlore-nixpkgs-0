From: "Raphael Borun Das Gupta" <jj@raphael.dasgupta.ch>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_guile-hoot:_0.8.0_=E2=86=92_0.9.0?=
Date: Thu, 25 Jun 2026 09:35:41 +0000
Message-ID: <535215.patch.8e409819380e@nixpkgs.nixlore.dev>
In-Reply-To: <535215@nixpkgs.nixlore.dev>
References: <535215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535215/commits/8e409819380e1484c92cfc11673f97b06fad86d7
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-hoot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gu/guile-hoot/package.nix b/pkgs/by-name/gu/guile-hoot/package.nix
index 6849a75af93a..3e08c19f5284 100644
--- a/pkgs/by-name/gu/guile-hoot/package.nix
+++ b/pkgs/by-name/gu/guile-hoot/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "guile-hoot";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchFromCodeberg {
     owner = "spritely";
     repo = "hoot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-b372dMUsDTa+hYrOwvj+/YcwVP52BCJxwSGRaqSSWZs=";
+    hash = "sha256-ZzWGdLKiJF9lBKrlX7jCKnPlmWRi1dDB4zrfkIOMpQU=";
   };
 
   nativeBuildInputs = [
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
       libs = [ "$out" ] ++ finalAttrs.propagatedBuildInputs;
     in
     ''
-      cp ./repl/repl.js $out/share/guile-hoot/0.8.0/repl/repl.js
+      cp ./repl/repl.js $out/share/guile-hoot/${finalAttrs.version}/repl/repl.js
       wrapProgram $out/bin/hoot \
         --prefix GUILE_LOAD_PATH : ${lib.makeSearchPath guile.siteDir libs} \
         --prefix GUILE_LOAD_COMPILED_PATH : ${lib.makeSearchPath guile.siteCcacheDir libs}
