From: "Jon Bergerandi" <jonbergerandi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlnavigator: 0.6.3 -> 0.8.20
Date: Wed, 07 Oct 2026 12:47:56 +0000
Message-ID: <571307.patch.d1a153242280@nixpkgs.nixlore.dev>
In-Reply-To: <571307@nixpkgs.nixlore.dev>
References: <571307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571307/commits/d1a153242280c286818af8cc9654aaed82a6842f
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/bscan/PerlNavigator/blob/v0.8.20/CHANGELOG.md

Upstream now bundles the server with webpack and bin points at
server/dist/serverMain.js, so build with the package script instead of
compile. Drop typescript and @types from the installed server
node_modules; they are build-time only.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/pe/perlnavigator/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pe/perlnavigator/package.nix b/pkgs/by-name/pe/perlnavigator/package.nix
index 34f216ad4daa..00af86f2cbc3 100644
--- a/pkgs/by-name/pe/perlnavigator/package.nix
+++ b/pkgs/by-name/pe/perlnavigator/package.nix
@@ -5,18 +5,18 @@
 }:
 
 let
-  version = "0.6.3";
+  version = "0.8.20";
   src = fetchFromGitHub {
     owner = "bscan";
     repo = "PerlNavigator";
     rev = "v${version}";
-    hash = "sha256-CNsgFf+W7YQwAR++GwfTka4Cy8woRu02BQIJRmRAxK4=";
+    hash = "sha256-iqn5yP/SKyKr+b+Kz+z4TbZ1giEEmrerVsHSaJwKTjM=";
   };
   browser-ext = buildNpmPackage {
     pname = "perlnavigator-web-server";
     inherit version src;
     sourceRoot = "${src.name}/browser-ext";
-    npmDepsHash = "sha256-PJKW+ni2wKw1ivkgQsL6g0jaxoYboa3XpVEEwgT4jWo=";
+    npmDepsHash = "sha256-mk2O/LdTqDvv9oABLyL+ChkZHahjchthYB+hAe4heeI=";
     dontNpmBuild = true;
     installPhase = ''
       cp -r . "$out"
@@ -36,7 +36,7 @@ let
     pname = "perlnavigator-server";
     inherit version src;
     sourceRoot = "${src.name}/server";
-    npmDepsHash = "sha256-TxK3ba9T97p8TBlULHUov6YX7WRl2QMq6TiNHxBoQeY=";
+    npmDepsHash = "sha256-K7Dpalxxwz6HgaPvuxAKJhUMHljYbnFGCktBTiBHT2E=";
     dontNpmBuild = true;
     installPhase = ''
       cp -r . "$out"
@@ -47,7 +47,7 @@ buildNpmPackage rec {
   pname = "perlnavigator";
   inherit version src;
 
-  npmDepsHash = "sha256-nEinmgrbbFC+nkfTwu9djiUS+tj0VM4WKl2oqKpcGtM=";
+  npmDepsHash = "sha256-MkkuasIZ2QGX0keD2B3xpQ3jRCfyTL1hbVSfTn0seiQ=";
 
   postPatch = ''
     sed -i /postinstall/d package.json
@@ -63,12 +63,16 @@ buildNpmPackage rec {
     PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD = 1;
   };
 
-  npmBuildScript = "compile";
+  npmBuildScript = "package";
 
   postInstall = ''
     cp -r ${browser-ext}/node_modules "$out/lib/node_modules/perlnavigator/browser-ext"
     cp -r ${client}/node_modules "$out/lib/node_modules/perlnavigator/client"
     cp -r ${server}/node_modules "$out/lib/node_modules/perlnavigator/server"
+
+    # only needed to build the server, and typescript alone is 65 MiB
+    chmod -R u+w "$out"/lib/node_modules/perlnavigator/server/node_modules
+    rm -r "$out"/lib/node_modules/perlnavigator/server/node_modules/{typescript,@types,undici-types,.bin}
   '';
 
   meta = {
