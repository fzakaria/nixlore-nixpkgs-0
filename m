From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] gomuks-desktop: fix build for gomuks 26.08
Date: Tue, 27 Oct 2026 20:15:53 +0000
Message-ID: <579776.patch.68c403f3f9cf@nixpkgs.nixlore.dev>
In-Reply-To: <579776@nixpkgs.nixlore.dev>
References: <579776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579776/commits/68c403f3f9cfc3cd0a8ba390724b09cac73aac60
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 131643618f2fba495f71edbc8ec55fedfa6272dd)
---
 .../go/gomuks-desktop/gomuks-binary-path.patch   | 12 ------------
 pkgs/by-name/go/gomuks-desktop/package.nix       |  6 +++---
 .../go/gomuks-desktop/resources-path.patch       | 16 ++++++++++++----
 3 files changed, 15 insertions(+), 19 deletions(-)
 delete mode 100644 pkgs/by-name/go/gomuks-desktop/gomuks-binary-path.patch

diff --git a/pkgs/by-name/go/gomuks-desktop/gomuks-binary-path.patch b/pkgs/by-name/go/gomuks-desktop/gomuks-binary-path.patch
deleted file mode 100644
index cecc5d09f7bb..000000000000
--- a/pkgs/by-name/go/gomuks-desktop/gomuks-binary-path.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/forge.config.ts b/forge.config.ts
-index 198cdcc0..9997b4c8 100644
---- a/forge.config.ts
-+++ b/forge.config.ts
-@@ -87,6 +87,7 @@ const config: ForgeConfig = {
- 			}
- 		},
- 		packageAfterCopy: async (_forgeConfig, buildPath, _electronVersion, platform, _arch) => {
-+			return;
- 			const binaryName = platform === "win32" ? "gomuks.exe" : "gomuks"
- 			const resourcesDir = path.resolve(buildPath, "..")
- 			const dest = path.join(resourcesDir, binaryName)
diff --git a/pkgs/by-name/go/gomuks-desktop/package.nix b/pkgs/by-name/go/gomuks-desktop/package.nix
index c80c7c77e594..fcf203c1d000 100644
--- a/pkgs/by-name/go/gomuks-desktop/package.nix
+++ b/pkgs/by-name/go/gomuks-desktop/package.nix
@@ -25,11 +25,11 @@ buildNpmPackage (finalAttrs: {
   npmBuildScript = "package";
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-m3T9aPBuknyDIySa2fJagj0xeQmcJ/RgkzlDCsvfTKs=";
+  npmDepsHash = "sha256-nyf59B0QV5MjMCUwc12lZduZt6y761QKolmgM9mR4qQ=";
 
   patches = [
-    ./gomuks-binary-path.patch # fix location of gomuks-web binary at build-time
-    ./resources-path.patch # allow specifying location of icons
+    # allow specifying location of icons and gomuks-web binary at runtime
+    ./resources-path.patch
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/go/gomuks-desktop/resources-path.patch b/pkgs/by-name/go/gomuks-desktop/resources-path.patch
index 1442104d8034..61b83946e222 100644
--- a/pkgs/by-name/go/gomuks-desktop/resources-path.patch
+++ b/pkgs/by-name/go/gomuks-desktop/resources-path.patch
@@ -1,5 +1,5 @@
 diff --git a/forge.config.ts b/forge.config.ts
-index 4fda2d92..16581c55 100644
+index 2d3be537..d7271ed0 100644
 --- a/forge.config.ts
 +++ b/forge.config.ts
 @@ -61,7 +61,7 @@ const config: ForgeConfig = {
@@ -11,11 +11,19 @@ index 4fda2d92..16581c55 100644
  	},
  	hooks: {
  		readPackageJson: async (_forgeConfig, packageJSON) => {
+@@ -87,6 +87,7 @@ const config: ForgeConfig = {
+ 			}
+ 		},
+ 		packageAfterCopy: async (_forgeConfig, buildPath, _electronVersion, platform) => {
++			return;
+ 			const binaryName = platform === "win32" ? "gomuks.exe" : "gomuks"
+ 			const resourcesDir = path.resolve(buildPath, "..")
+ 			const dest = path.join(resourcesDir, binaryName)
 diff --git a/src/mainwindow.ts b/src/mainwindow.ts
-index da649371..94b52173 100644
+index 0fba60fc..d297f665 100644
 --- a/src/mainwindow.ts
 +++ b/src/mainwindow.ts
-@@ -56,7 +56,7 @@ export class GomuksWindow {
+@@ -129,7 +129,7 @@ export class GomuksWindow {
  
  	createTray() {
  		const trayIconPath = path.join(
@@ -24,7 +32,7 @@ index da649371..94b52173 100644
  			process.platform === "darwin" ? "trayTemplate@2x.png" : "tray@2x.png",
  		)
  		this.tray = new Tray(nativeImage.createFromPath(trayIconPath))
-@@ -136,6 +136,7 @@ export class GomuksWindow {
+@@ -207,6 +207,7 @@ export class GomuksWindow {
  			width: 1280,
  			height: 720,
  			autoHideMenuBar: true,
