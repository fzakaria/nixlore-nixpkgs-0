From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] scanservjs: 3.1.0 -> 3.3.0
Date: Mon, 24 Aug 2026 09:34:29 +0000
Message-ID: <556004.patch.d31e13c3ffa0@nixpkgs.nixlore.dev>
In-Reply-To: <556004@nixpkgs.nixlore.dev>
References: <556004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556004/commits/d31e13c3ffa0593987316b9c4cb61d82b5c600a7
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scanservjs/package.nix | 33 ++++++++++++++++++++++----
 1 file changed, 29 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sc/scanservjs/package.nix b/pkgs/by-name/sc/scanservjs/package.nix
index 7682146340d9..9589059c42e5 100644
--- a/pkgs/by-name/sc/scanservjs/package.nix
+++ b/pkgs/by-name/sc/scanservjs/package.nix
@@ -1,31 +1,56 @@
 {
   lib,
   fetchFromGitHub,
+  fetchNpmDeps,
   buildNpmPackage,
   nodejs,
+  npmHooks,
   nixosTests,
 }:
 
 buildNpmPackage (finalAttrs: {
   pname = "scanservjs";
-  version = "3.1.0";
+  version = "3.3.0";
 
   src = fetchFromGitHub {
     owner = "sbs20";
     repo = "scanservjs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VfFahIyn2MIW4E0sMCpqdduP7F0U7t4a5c1fwpQl7Dc=";
+    hash = "sha256-UyNSEjwqL+DHTJWgJ6lrNXfPuNJv2H3rUtpRqdNeEkg=";
   };
 
-  npmDepsHash = "sha256-VB4z7PCOUzhSbSbxLj/47oppMdTvd2lT7WZKDqd+jfo=";
+  appServerNpmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-app-server-npm-deps";
+    inherit (finalAttrs) src;
+    sourceRoot = "${finalAttrs.src.name}/app-server";
+    hash = "sha256-zp8gguoc+OdSABCOKUzLMuKIrnuYVX39kCD8b7ZTIgQ=";
+  };
+
+  appUiNpmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-app-ui-npm-deps";
+    inherit (finalAttrs) src;
+    sourceRoot = "${finalAttrs.src.name}/app-ui";
+    hash = "sha256-/30JnlN66N3pWQHHxeGG6k0nW3miFfiYlb3Snx2BP6E=";
+  };
+
+  npmDepsHash = "sha256-BNYRDVGC7wFdv7VKARZee2ea1QcLSX3iwoCGGcsVtag=";
 
   patches = [
     ./nix-compatibility.patch
   ];
 
+  nativeBuildInputs = [
+    npmHooks.npmConfigHook
+  ];
+
+  preConfigure = ''
+    npmRoot=app-server npmDeps=${finalAttrs.appServerNpmDeps} npmConfigHook
+    npmRoot=app-ui npmDeps=${finalAttrs.appUiNpmDeps} npmConfigHook
+  '';
+
   postBuild = ''
     # Install runtime dependencies
-    npm install \
+    npm_config_cache=${finalAttrs.appServerNpmDeps} npm install \
       --prefix ./dist \
       --offline \
       --production \
