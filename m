From: "1sixth" <1sixth@azc.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsshub: 0-unstable-2026-07-05 -> 0-unstable-2026-08-17
Date: Fri, 31 Jul 2026 12:34:15 +0000
Message-ID: <547741.patch.48b929c25851@nixpkgs.nixlore.dev>
In-Reply-To: <547741@nixpkgs.nixlore.dev>
References: <547741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547741/commits/48b929c25851782771d9655268e5a72ee27a433a
X-GitHub-Login: 1sixth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rs/rsshub/0002-fix-network-call.patch     | 31 -------------------
 pkgs/by-name/rs/rsshub/package.nix            | 13 +++-----
 2 files changed, 4 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/by-name/rs/rsshub/0002-fix-network-call.patch

diff --git a/pkgs/by-name/rs/rsshub/0002-fix-network-call.patch b/pkgs/by-name/rs/rsshub/0002-fix-network-call.patch
deleted file mode 100644
index 1e2fb6c90605..000000000000
--- a/pkgs/by-name/rs/rsshub/0002-fix-network-call.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: RSSHub Nix packagers
-Date: Mon, 10 Mar 2026 00:00:00 +0000
-Subject: [PATCH] support BUILD_ROUTES_MODE for offline builds
-
-Add BUILD_ROUTES_MODE environment variable support to lib/registry.ts
-so that route metadata can be built using directoryImport without
-executing module-level code that would trigger network requests.
-This is required for building in the Nix sandbox (no network access).
-
----
- lib/registry.ts | 5 +++++
- 1 file changed, 5 insertions(+)
-
-diff --git a/lib/registry.ts b/lib/registry.ts
---- a/lib/registry.ts
-+++ b/lib/registry.ts
-@@ -56,7 +56,12 @@
- 
- let namespaces: NamespacesType = {};
- 
--if (config.isPackage) {
-+if (process.env.BUILD_ROUTES_MODE) {
-+    modules = directoryImport({
-+        targetDirectoryPath: path.join(__dirname, './routes'),
-+        importPattern: /\.tsx?$/,
-+    }) as typeof modules;
-+} else if (config.isPackage) {
-     namespaces = (await import('../assets/build/routes.js')).default;
- } else {
-     switch (process.env.NODE_ENV || process.env.VERCEL_ENV) {
diff --git a/pkgs/by-name/rs/rsshub/package.nix b/pkgs/by-name/rs/rsshub/package.nix
index ff48489500e9..b0009aef1789 100644
--- a/pkgs/by-name/rs/rsshub/package.nix
+++ b/pkgs/by-name/rs/rsshub/package.nix
@@ -12,26 +12,25 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "rsshub";
-  version = "0-unstable-2026-07-05";
+  version = "0-unstable-2026-08-17";
 
   src = fetchFromGitHub {
     owner = "DIYgod";
     repo = "RSSHub";
-    rev = "719cc1994b10bc96fcd17df6cf2046023d0cd9ba";
-    hash = "sha256-Db1nh42S2zrPheUT9nlHMRt7/qmKeMpHZ415rwWnedI=";
+    rev = "8f526ff403101fac7de18989b86453dbfac9ac9f";
+    hash = "sha256-36rzS07ET/uolH2Nupuf/fVPYQlN/0LU0KqkCxfbxmw=";
   };
 
   patches = [
     (replaceVars ./0001-fix-git-hash.patch {
       GIT_HASH = finalAttrs.src.rev;
     })
-    ./0002-fix-network-call.patch
   ];
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     fetcherVersion = 3;
-    hash = "sha256-ykKWrU9NCOXBuFb+I3TG5XFO81W4K9Y7fZk/KjB+5JI=";
+    hash = "sha256-Jj8NW5bkWJletIjZyCZiZhgQH425XlJLZ/UK0BTDWzY=";
     pnpm = pnpm_10;
   };
 
@@ -44,10 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildPhase = ''
     runHook preBuild
-    # First build route metadata using directoryImport (avoids executing
-    # module-level code that would trigger network requests)
-    BUILD_ROUTES_MODE=1 pnpm run build:routes
-    # Then build the application
     pnpm run build
     runHook postBuild
   '';
