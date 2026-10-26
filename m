From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lx-music-desktop: update electron to 44
Date: Mon, 26 Oct 2026 22:28:52 +0000
Message-ID: <579419.patch.ba57710d0a65@nixpkgs.nixlore.dev>
In-Reply-To: <579419@nixpkgs.nixlore.dev>
References: <579419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579419/commits/ba57710d0a65e2bd085ff4e9f28cf1e1a811a534
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 32ea67648a3c75dd1c2c99051fcdb7e370aeb1ff)
---
 .../electron-44-clipboard.patch               | 64 +++++++++++++++++++
 .../lx-music-desktop/electron-version.patch   | 35 ++++++++++
 pkgs/by-name/lx/lx-music-desktop/package.nix  | 10 ++-
 3 files changed, 106 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/lx/lx-music-desktop/electron-44-clipboard.patch
 create mode 100644 pkgs/by-name/lx/lx-music-desktop/electron-version.patch

diff --git a/pkgs/by-name/lx/lx-music-desktop/electron-44-clipboard.patch b/pkgs/by-name/lx/lx-music-desktop/electron-44-clipboard.patch
new file mode 100644
index 000000000000..8540af1790e6
--- /dev/null
+++ b/pkgs/by-name/lx/lx-music-desktop/electron-44-clipboard.patch
@@ -0,0 +1,64 @@
+--- a/src/common/utils/electron.ts
++++ b/src/common/utils/electron.ts
+@@ -24,15 +24,15 @@
+  * 复制文本到剪贴板
+  * @param str
+  */
+-export const clipboardWriteText = (str: string) => {
+-  clipboard.writeText(str)
++export const clipboardWriteText = (str: string) => {
++  void clipboard.writeText(str)
+ }
+ 
+ /**
+  * 从剪贴板读取文本
+  * @returns
+  */
+-export const clipboardReadText = (): string => {
++export const clipboardReadText = async (): Promise<string> => {
+   return clipboard.readText()
+ }
+ 
+--- a/src/renderer/views/List/MusicList/components/SearchList.vue
++++ b/src/renderer/views/List/MusicList/components/SearchList.vue
+@@ -196,8 +196,8 @@
+       } else return
+       this.$refs.dom_scrollContainer.scrollTo(0, top)
+     },
+-    handleContextMenu() {
+-      let str = clipboardReadText()
++    async handleContextMenu() {
++      let str = await clipboardReadText()
+       str = str.trim()
+       str = str.replace(/\t|\r\n|\n|\r/g, ' ')
+       str = str.replace(/\s+/g, ' ')
+--- a/src/renderer/components/material/SearchInput.vue
++++ b/src/renderer/components/material/SearchInput.vue
+@@ -179,8 +179,8 @@
+         this.selectIndex = -1
+       }
+     },
+-    handleContextMenu() {
+-      let str = clipboardReadText()
++    async handleContextMenu() {
++      let str = await clipboardReadText()
+       str = str.trim()
+       str = str.replace(/\t|\r\n|\n|\r/g, ' ')
+       str = str.replace(/\s+/g, ' ')
+--- a/src/renderer/components/base/Input.vue
++++ b/src/renderer/components/base/Input.vue
+@@ -65,12 +65,12 @@
+     focus() {
+       this.$refs.dom_input.focus()
+     },
+-    handleContextMenu(event) {
++    async handleContextMenu(event) {
+       if (this.stopContentEventPropagation) event.stopPropagation()
+       if (!this.autoPaste) return
+       let dom_input = this.$refs.dom_input
+       if (dom_input.selectionStart === null) return
+-      let str = clipboardReadText()
++      let str = await clipboardReadText()
+       str = str.trim()
+       str = str.replace(/\t|\r\n|\n|\r/g, ' ')
+       str = str.replace(/\s+/g, ' ')
diff --git a/pkgs/by-name/lx/lx-music-desktop/electron-version.patch b/pkgs/by-name/lx/lx-music-desktop/electron-version.patch
new file mode 100644
index 000000000000..b30004dd7810
--- /dev/null
+++ b/pkgs/by-name/lx/lx-music-desktop/electron-version.patch
@@ -0,0 +1,35 @@
+--- a/package.json
++++ b/package.json
+@@ -123,7 +123,7 @@
+     "css-loader": "^7.1.5",
+     "css-minimizer-webpack-plugin": "^8.0.0",
+     "del": "^6.1.1",
+-    "electron": "42.11.6",
++    "electron": "44.9.1",
+     "electron-builder": "^26.15.7",
+     "electron-debug": "^3.2.0",
+     "electron-devtools-installer": "github:lyswhut/electron-devtools-installer#64596d615c1fc891eefd8aef1dfcb2c87aaadf03",
+--- a/package-lock.json
++++ b/package-lock.json
+@@ -50,7 +50,7 @@
+         "css-loader": "^7.1.5",
+         "css-minimizer-webpack-plugin": "^8.0.0",
+         "del": "^6.1.1",
+-        "electron": "42.11.6",
++        "electron": "44.9.1",
+         "electron-builder": "^26.15.7",
+         "electron-debug": "^3.2.0",
+         "electron-devtools-installer": "github:lyswhut/electron-devtools-installer#64596d615c1fc891eefd8aef1dfcb2c87aaadf03",
+@@ -5396,9 +5396,9 @@
+       }
+     },
+     "node_modules/electron": {
+-      "version": "42.11.6",
+-      "resolved": "https://registry.npmjs.org/electron/-/electron-42.11.6.tgz",
+-      "integrity": "sha512-IgDsjQp+CYLnArfQbzzS2VmkRgHmSU1G9nGVOtSnFpkUYR8rkeAUSDO77qtqAPX1jgAGly1kgisUmwB9CbUHXw==",
++      "version": "44.9.1",
++      "resolved": "https://registry.npmjs.org/electron/-/electron-44.9.1.tgz",
++      "integrity": "sha512-x/tECFFDa2OFNjMObFH0EGKWrCnFZPOR1wP2iMIVt0STecGl8FmDXdaiaryY0kf8mtw9kSLP2yK8dfdaWkfDmw==",
+       "dev": true,
+       "license": "MIT",
+       "dependencies": {
diff --git a/pkgs/by-name/lx/lx-music-desktop/package.nix b/pkgs/by-name/lx/lx-music-desktop/package.nix
index 83c6a3db021f..227b632489ee 100644
--- a/pkgs/by-name/lx/lx-music-desktop/package.nix
+++ b/pkgs/by-name/lx/lx-music-desktop/package.nix
@@ -10,12 +10,12 @@
   makeWrapper,
   makeDesktopItem,
 
-  electron_42,
+  electron_44,
   commandLineArgs ? "",
 }:
 
 let
-  electron = electron_42;
+  electron = electron_44;
 in
 buildNpmPackage (finalAttrs: {
   pname = "lx-music-desktop";
@@ -51,6 +51,10 @@ buildNpmPackage (finalAttrs: {
   ];
 
   patches = [
+    # the upstream use an EOL electron version
+    ./electron-version.patch
+    # clipboard APIs are async since electron 44
+    ./electron-44-clipboard.patch
     # set electron version and dist dir
     # disable before-pack: it would copy prebuilt libraries
     (replaceVars ./electron-builder.patch {
@@ -63,7 +67,7 @@ buildNpmPackage (finalAttrs: {
     copyDesktopItems
   ];
 
-  npmDepsHash = "sha256-bBgewJxBSzyL1V9U9qm0TbWCZMjheCUK6DvvoE3T67M=";
+  npmDepsHash = "sha256-LF/E7JJZQQzEHTEQeFiYa1eMeV+OrqK+8ktwhTmRY30=";
 
   makeCacheWritable = true;
 
