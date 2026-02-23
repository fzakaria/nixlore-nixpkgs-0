From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linkNodeModulesHook: respect NODE_PATH
Date: Mon, 23 Feb 2026 19:58:07 +0000
Message-ID: <493427.patch.345c0e285194@nixpkgs.nixlore.dev>
In-Reply-To: <493427@nixpkgs.nixlore.dev>
References: <493427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493427/commits/345c0e2851944f5d4efc16c2a8e6ff2308a3b56f
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node/import-npm-lock/hooks/link-node-modules.js  | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/node/import-npm-lock/hooks/link-node-modules.js b/pkgs/build-support/node/import-npm-lock/hooks/link-node-modules.js
index b045e4e0918c..71225738fd46 100644
--- a/pkgs/build-support/node/import-npm-lock/hooks/link-node-modules.js
+++ b/pkgs/build-support/node/import-npm-lock/hooks/link-node-modules.js
@@ -2,6 +2,8 @@
 const fs = require("fs");
 const path = require("path");
 
+const node_modules = process.env.NODE_PATH || "node_modules"
+
 async function asyncFilter(arr, pred) {
   const filtered = [];
   for (const elem of arr) {
@@ -16,7 +18,7 @@ async function asyncFilter(arr, pred) {
 // This means every file in node_modules that is _not_ a symlink to the Nix store.
 async function getUnmanagedFiles(storePrefix, files) {
   return await asyncFilter(files, async (file) => {
-    const filePath = path.join("node_modules", file);
+    const filePath = path.join(node_modules, file);
 
     // Is file a symlink
     const stat = await fs.promises.lstat(filePath);
@@ -37,14 +39,14 @@ async function main() {
 
   // Ensure node_modules exists
   try {
-    await fs.promises.mkdir("node_modules");
+    await fs.promises.mkdir(node_modules);
   } catch (err) {
     if (err.code !== "EEXIST") {
       throw err;
     }
   }
 
-  const files = await fs.promises.readdir("node_modules");
+  const files = await fs.promises.readdir(node_modules);
 
   // Get deny list of files that we don't manage.
   // We do manage nix store symlinks, but not other files.
@@ -58,7 +60,7 @@ async function main() {
   await Promise.all(
     sourceFiles.map(async (file) => {
       const sourcePath = path.join(sourceModules, file);
-      const targetPath = path.join("node_modules", file);
+      const targetPath = path.join(node_modules, file);
 
       // Skip file if it's not a symlink to a store path
       if (unmanaged.includes(file)) {
@@ -86,7 +88,7 @@ async function main() {
   // Clean up store symlinks not included in this generation of node_modules
   await Promise.all(
     Array.from(managed).map((file) =>
-      fs.promises.unlink(path.join("node_modules", file)),
+      fs.promises.unlink(path.join(node_modules, file)),
     )
   );
 }
