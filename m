From: "myul" <hdx0729@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] siyuan: 3.8.2 -> 3.8.5
Date: Wed, 23 Sep 2026 12:31:27 +0000
Message-ID: <566176.patch.7c51b39e6562@nixpkgs.nixlore.dev>
In-Reply-To: <566176@nixpkgs.nixlore.dev>
References: <566176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566176/commits/7c51b39e65622923c69b70c5efff4a20d932cedf
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also switch to electron_44: upstreams electron devDependency is now 44.4.1,
and electron 43 (the current nixpkgs default) is known to break paste in
SiYuan.

Drop the gulu modPostBuild workaround. Upstream fixed the underlying issue
(siyuan-note/siyuan#19051) by adding CopyWritable to gulu (owner write bit
on the dest, plus a retry after chmod-ing an existing read-only dest) and
switching kernel/model/appearance.go to it. The old substitution target no
longer exists in gulu, so the substituteInPlace would fail anyway.

Regenerate set-pandoc-path.patch: upstream extracted initPandoc() out of
InitPandoc(), so the old patch context no longer applies.

pnpm stays at pnpm_11 even though upstreams app/package.json pins
packageManager: pnpm@12.3.4 since v3.8.4 (nixpkgs pnpm_12 is that exact
version). fetchPnpmDeps fixupPhase runs jq over every *.json in the pnpm
store, and pnpm 12 materializes package-internal JSONC files (tsconfig.json,
.vscode/launch.json) into the store on aarch64-darwin, which makes the
pnpmDeps FOD fail there. Linux is unaffected, but pnpmDeps is a single FOD
shared by both platforms, so darwin red means no darwin client.
---
 pkgs/by-name/si/siyuan/package.nix           | 31 +++++++++-----------
 pkgs/by-name/si/siyuan/set-pandoc-path.patch |  9 +++---
 2 files changed, 18 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/si/siyuan/package.nix b/pkgs/by-name/si/siyuan/package.nix
index 908d878dd956..fefece9aff9e 100644
--- a/pkgs/by-name/si/siyuan/package.nix
+++ b/pkgs/by-name/si/siyuan/package.nix
@@ -10,7 +10,7 @@
   fetchPnpmDeps,
   pnpmConfigHook,
   pnpmBuildHook,
-  electron,
+  electron_44,
   makeWrapper,
   makeDesktopItem,
   copyDesktopItems,
@@ -23,6 +23,12 @@
 let
   inherit (stdenv.hostPlatform) isLinux isDarwin system;
 
+  # Upstream's app/package.json pins packageManager: pnpm@12.3.4 since v3.8.4, and
+  # nixpkgs' pnpm_12 is exactly that version, but we cannot switch yet: fetchPnpmDeps'
+  # fixupPhase runs jq over every *.json in the pnpm store, and pnpm 12 materializes
+  # package-internal JSONC files (tsconfig.json, .vscode/launch.json) into the store on
+  # aarch64-darwin, so the pnpmDeps FOD fails there. Linux is unaffected; pnpmDeps is a
+  # single FOD shared by both platforms, so darwin red means no darwin client.
   pnpm = pnpm_11;
 
   platformIds = {
@@ -45,20 +51,20 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "siyuan";
-  version = "3.8.2";
+  version = "3.8.5";
 
   src = fetchFromGitHub {
     owner = "siyuan-note";
     repo = "siyuan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MzsfeAWApHLDt4+aC9/O+5Dl8OD8p0l+/8tb2ZZyTos=";
+    hash = "sha256-9B2WNwBEX4Yo5ay6SODgGDAGVT5mGGqmBdp0Mdk6kro=";
   };
 
   kernel = buildGoModule {
     name = "${finalAttrs.pname}-${finalAttrs.version}-kernel";
     inherit (finalAttrs) src;
     sourceRoot = "${finalAttrs.src.name}/kernel";
-    vendorHash = "sha256-x8saxKDLeZdEbTBjNXnOBU9zkliZXm6D92Mom8CUCbs=";
+    vendorHash = "sha256-phz0jJzYBLmnakqks77hGFEWNUFyhKzVMONRJQcpoT0=";
 
     patches = [
       (replaceVars ./set-pandoc-path.patch {
@@ -66,15 +72,6 @@ stdenv.mkDerivation (finalAttrs: {
       })
     ];
 
-    # this patch makes it so that file permissions are not kept when copying files using the gulu package
-    # this fixes a problem where it was copying files from the store and keeping their permissions
-    # hopefully this doesn't break other functionality
-    modPostBuild = ''
-      chmod +w vendor/github.com/88250/gulu
-      substituteInPlace vendor/github.com/88250/gulu/file.go \
-          --replace-fail "os.Chmod(dest, sourceinfo.Mode())" "os.Chmod(dest, 0644)"
-    '';
-
     # Set flags and tags as per upstream's Dockerfile
     ldflags = [
       "-s"
@@ -118,7 +115,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-ACWwXIwuiLp/e+1dwlClzAi8ZC6oEQc3ETFK/WvVnGk=";
+    hash = "sha256-oj86MLPIAIABmd6K4au0XQTSNGuSjjoRmPj8SKcJ838=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/app";
@@ -148,7 +145,7 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir kernel-${platformId}
     ln -s ${finalAttrs.kernel}/bin/kernel kernel-${platformId}/SiYuan-Kernel
 
-    cp -r ${electron.dist} electron-dist
+    cp -r ${electron_44.dist} electron-dist
     chmod -R u+w electron-dist
   '';
 
@@ -157,7 +154,7 @@ stdenv.mkDerivation (finalAttrs: {
       --dir
       --config electron-builder-${platformId}.yml
       -c.electronDist=electron-dist
-      -c.electronVersion=${electron.version}
+      -c.electronVersion=${electron_44.version}
       -c.mac.identity=null
     )
 
@@ -183,7 +180,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     cp -r build/*-unpacked/{locales,resources{,.pak}} $out/share/siyuan
 
-    makeWrapper ${lib.getExe electron} $out/bin/siyuan \
+    makeWrapper ${lib.getExe electron_44} $out/bin/siyuan \
         --chdir $out/share/siyuan/resources \
         --add-flags $out/share/siyuan/resources/app \
         --set ELECTRON_FORCE_IS_PACKAGED 1 \
diff --git a/pkgs/by-name/si/siyuan/set-pandoc-path.patch b/pkgs/by-name/si/siyuan/set-pandoc-path.patch
index 8aa6dd280d1f..9e2c5e242466 100644
--- a/pkgs/by-name/si/siyuan/set-pandoc-path.patch
+++ b/pkgs/by-name/si/siyuan/set-pandoc-path.patch
@@ -1,12 +1,11 @@
 diff --git a/util/pandoc.go b/util/pandoc.go
-index 5dbc58d..5f32644 100644
+index 6907f98..da5b69e 100644
 --- a/util/pandoc.go
 +++ b/util/pandoc.go
-@@ -125,6 +125,7 @@ func GetPandocRuntime() PandocRuntime {
+@@ -120,6 +120,7 @@ func GetPandocRuntime() PandocRuntime {
  }
  
  func InitPandoc(customPandocBinPath string) {
 +    customPandocBinPath = "@pandoc_path@"
- 	if ContainerStd != Container {
- 		return
- 	}
+ 	initPandoc(customPandocBinPath, getPandocVer)
+ }
