From: "god464" <god464@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] astro-language-server: drop ts-plugin, no need now
Date: Sat, 11 Jul 2026 02:21:04 +0000
Message-ID: <540588.patch.6a22ee6fade6@nixpkgs.nixlore.dev>
In-Reply-To: <540588@nixpkgs.nixlore.dev>
References: <540588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540588/commits/6a22ee6fade6e468cef4ede9caac04a9265c573d
X-GitHub-Login: god464
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/astro-language-server/package.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/as/astro-language-server/package.nix b/pkgs/by-name/as/astro-language-server/package.nix
index fd4e8bc99be7..0c1637b39823 100644
--- a/pkgs/by-name/as/astro-language-server/package.nix
+++ b/pkgs/by-name/as/astro-language-server/package.nix
@@ -20,10 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   # https://pnpm.io/filtering#--filter-package_name-1
-  pnpmWorkspaces = [
-    "@astrojs/language-server..."
-    "@astrojs/ts-plugin"
-  ];
+  pnpmWorkspaces = [ "@astrojs/language-server..." ];
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs)
@@ -35,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # pnpm 11 stores state in a SQLite binary, fetcherVersion = 4 dumps it to a deterministic SQL text file
     fetcherVersion = 4;
-    hash = "sha256-/GpdKKvldm89LBr0f7zxSkuoawh2j/QL+FPozTlBRVA=";
+    hash = "sha256-U2K0uF0D3HyY1fLxpoPtMmNEFT7DKllRsFcgknVDt6Y=";
   };
 
   nativeBuildInputs = [
@@ -49,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
-    pnpm --filter "@astrojs/language-server..." --filter "@astrojs/ts-plugin" build
+    pnpm --filter "@astrojs/language-server..." build
 
     runHook postBuild
   '';
@@ -62,10 +59,11 @@ stdenv.mkDerivation (finalAttrs: {
     pnpm install --offline --prod --filter="@astrojs/language-server..."
     mkdir -p $out/{bin,lib/node_modules/astro-language-server/packages/language-tools}
     cp -r ./node_modules $out/lib/node_modules/astro-language-server
-    cp -r packages/language-tools/{language-server,yaml2ts,ts-plugin} $out/lib/node_modules/astro-language-server/packages/language-tools/
+    cp -r packages/language-tools/{language-server,yaml2ts} $out/lib/node_modules/astro-language-server/packages/language-tools/
     pushd $out/lib/node_modules/astro-language-server/node_modules
-    rm -rf {./,.pnpm/node_modules/}astro-{scripts,benchmark} .pnpm/node_modules/@astrojs/ts-plugin
+    rm -rf {./,.pnpm/node_modules/}astro-{scripts,benchmark}
     popd
+
     # pnpm creates symlinks for optional platform-specific packages (e.g. @biomejs/cli-darwin-arm64)
     # that are not installed by the --prod --filter install, leaving dangling symlinks
     find $out -xtype l -delete
