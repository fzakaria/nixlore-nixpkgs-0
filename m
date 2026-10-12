From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] element-desktop: 1.12.29 -> 1.12.30
Date: Mon, 12 Oct 2026 11:54:51 +0000
Message-ID: <573166.patch.443837b26618@nixpkgs.nixlore.dev>
In-Reply-To: <573166@nixpkgs.nixlore.dev>
References: <573166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573166/commits/443837b26618a041a34aff0bb9dc18d2592ed010
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/element-hq/element-web/releases/tag/v1.12.30
(cherry picked from commit f47f86a0ee455d4fffeebe37f78b97944fd9cec5)
---
 pkgs/by-name/el/element-desktop/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
index da14b196ed93..ee26e09e31ce 100644
--- a/pkgs/by-name/el/element-desktop/package.nix
+++ b/pkgs/by-name/el/element-desktop/package.nix
@@ -9,6 +9,8 @@
   element-web,
   callPackage,
   typescript,
+  node-gyp,
+  python3,
   tsx,
   sqlcipher,
   # command line arguments which are always set
@@ -30,13 +32,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "element-desktop";
-  version = "1.12.29";
+  version = "1.12.30";
 
   src = fetchFromGitHub {
     owner = "element-hq";
     repo = "element-web";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0LiasFrVMnMX1Z4TcP+Eti58X7+ICksqKnerQKj2ayI=";
+    hash = "sha256-4MdfIEfpWtYHmBGMX7d1S/PgUpHLTLIkVT28/LpeSm0=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -47,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-eLTMKzVgP1oSiat80ygWUH2zGF7ukKSLvOEGay/pr9Y=";
+    hash = "sha256-6Kyv9Hp6p04JVmDfAyMkb0AAbRqswthNvku0S42QzDA=";
   };
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
@@ -62,6 +64,8 @@ stdenv.mkDerivation (finalAttrs: {
     pnpmConfigHook
     tsx
     faketty
+    node-gyp
+    python3
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.autoSignDarwinBinariesHook
@@ -92,6 +96,9 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
+    # to prevent node-gyp from trying to download electron-headers
+    export npm_config_nodedir="${electron.headers}"
+
     export VERSION=${finalAttrs.version}
 
     # Not used here because we link element-web in installPhase, but electron-builder throws an error if it is not present
