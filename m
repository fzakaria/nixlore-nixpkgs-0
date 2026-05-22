From: "Moritz Heidkamp" <moritz@twoticketsplease.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] importNpmLock.linkNodeModulesHook: Preserve workspace symlinks
Date: Fri, 22 May 2026 07:30:42 +0000
Message-ID: <522939.patch.71f5002f51ae@nixpkgs.nixlore.dev>
In-Reply-To: <522939@nixpkgs.nixlore.dev>
References: <522939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522939/commits/71f5002f51ae1a14fe6e7ad8e048c32b69bef8f6
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows the resulting `node_modules` directory to be used for local development.
---
 .../hooks/link-node-modules.js                | 127 ++++++++++++------
 1 file changed, 83 insertions(+), 44 deletions(-)

diff --git a/pkgs/build-support/node/import-npm-lock/hooks/link-node-modules.js b/pkgs/build-support/node/import-npm-lock/hooks/link-node-modules.js
index be925ca08e67..8a69e3cd9673 100644
--- a/pkgs/build-support/node/import-npm-lock/hooks/link-node-modules.js
+++ b/pkgs/build-support/node/import-npm-lock/hooks/link-node-modules.js
@@ -14,88 +14,127 @@ async function asyncFilter(arr, pred) {
   return filtered;
 }
 
+async function isSymlinkWithTargetPathPrefix(path, targetPathPrefix) {
+  const stat = await fs.promises.lstat(path);
+  if (!stat.isSymbolicLink()) {
+    return false;
+  }
+  const targetPath = await fs.promises.readlink(path);
+  return targetPath.startsWith(targetPathPrefix);
+}
+
 // Get a list of all _unmanaged_ files in node_modules.
 // This means every file in node_modules that is _not_ a symlink to the Nix store.
-async function getUnmanagedFiles(storePrefix, files) {
+async function getUnmanagedFiles(storePrefix, dir, files) {
   return await asyncFilter(files, async (file) => {
-    const filePath = path.join(node_modules, file);
+    const filePath = path.join(dir, file);
+    return !await isSymlinkWithTargetPathPrefix(filePath, storePrefix);
+  });
+}
+
+async function replaceFile(targetPath, createFile) {
+  const tmpPath = `${targetPath}.tmp.${process.pid}`
+  await createFile(tmpPath);
+  await fs.promises.rename(tmpPath, targetPath);
+}
 
-    // Is file a symlink
-    const stat = await fs.promises.lstat(filePath);
-    if (!stat.isSymbolicLink()) {
-      return true;
+async function replaceSymlink(targetPath, linkPath, createSymlink) {
+  // No need to replace the symlink if it already points to the right target
+  try {
+    if (await fs.promises.readlink(linkPath) === targetPath) {
+      return;
     }
+  } catch (err) {
+    // If the symlink doesn't already exist, keep going. If we get a
+    // different error trying to read it, fail.
+    if (err.code !== "ENOENT") {
+      throw err;
+    }
+  }
+  // Replace the link, if it exists, atomically.
+  await replaceFile(linkPath, (tmpPath) => createSymlink(targetPath, tmpPath));
+}
 
-    // Is file in the store
-    const linkTarget = await fs.promises.readlink(filePath);
-    return !linkTarget.startsWith(storePrefix);
-  });
+async function ensureSymlink(targetPath, linkPath) {
+  replaceSymlink(targetPath, linkPath, fs.promises.symlink);
 }
 
-async function main() {
-  const args = process.argv.slice(2);
-  const storePrefix = args[0];
-  const sourceModules = args[1];
+// Works like `cp --no-dereference`
+async function copySymlink(source, target) {
+  const sourceTarget = await fs.promises.readlink(source);
+  await fs.promises.symlink(sourceTarget, target);
+}
 
-  // Ensure node_modules exists
+async function ensureCopySymlink(targetPath, linkPath) {
+  await replaceSymlink(targetPath, linkPath, copySymlink);
+}
+
+async function relinkModulesDir(sourceDir, targetDir, storePrefix, workspaceLinkTargetPathPrefix = "../") {
+  // Ensure directory exists
   try {
-    await fs.promises.mkdir(node_modules);
+    await fs.promises.mkdir(targetDir);
   } catch (err) {
     if (err.code !== "EEXIST") {
       throw err;
     }
   }
 
-  const files = await fs.promises.readdir(node_modules);
+  const files = await fs.promises.readdir(targetDir);
 
   // Get deny list of files that we don't manage.
   // We do manage nix store symlinks, but not other files.
   // For example: If a .vite was present in both our
   // source node_modules and the non-store node_modules we don't want to overwrite
   // the non-store one.
-  const unmanaged = await getUnmanagedFiles(storePrefix, files);
+  const unmanaged = await getUnmanagedFiles(storePrefix, targetDir, files);
   const managed = new Set(files.filter((file) => ! unmanaged.includes(file)));
 
-  const sourceFiles = await fs.promises.readdir(sourceModules);
+  const sourceFiles = await fs.promises.readdir(sourceDir);
   await Promise.all(
     sourceFiles.map(async (file) => {
-      const sourcePath = path.join(sourceModules, file);
-      const targetPath = path.join(node_modules, file);
-
-      // Skip file if it's not a symlink to a store path
-      if (unmanaged.includes(file)) {
-        console.log(`'${targetPath}' exists, cowardly refusing to link.`);
-        return;
-      }
+      const sourcePath = path.join(sourceDir, file);
+      const targetPath = path.join(targetDir, file);
+      // Is this a scoped directory?
+      if (file[0] === "@") {
+        // If so, walk it because it might also contain symlinks to workspace source directories (see below)
+        await relinkModulesDir(sourcePath, targetPath, storePrefix, path.join(workspaceLinkTargetPathPrefix, "../"));
+      } else {
+        // Is this a relative symlink, potentially pointing to a workspace source directory?
+        if (await isSymlinkWithTargetPathPrefix(sourcePath, workspaceLinkTargetPathPrefix)) {
+          // If so, copy it instead of linking to it so that it points to the local workspace source
+          // directory rather than the one in the nix store. This allows working on the workspace
+          // code without having to rebuild node_modules for every change.
+          await ensureCopySymlink(sourcePath, targetPath);
+        } else {
+          // Skip file if it's not a symlink to a store path
+          if (unmanaged.includes(file)) {
+            console.log(`'${targetPath}' exists, cowardly refusing to link.`);
+            return;
+          }
 
-      // Don't unlink this file, we just wrote it.
-      managed.delete(file);
+          // Otherwise, link it
+          await ensureSymlink(sourcePath, targetPath);
 
-      // No need to replace the symlink if it already points to the right target
-      try {
-        if (await fs.promises.readlink(targetPath) === sourcePath) {
-          return
-        }
-      } catch (err) {
-        // If the symlink doesn't already exist, keep going. If we get a
-        // different error trying to stat it, fail.
-        if (err.code !== "ENOENT") {
-          throw err;
+          // Don't unlink this file, we just wrote it.
+          managed.delete(file);
         }
       }
-      // Replace the link, if it exists, atomically.
-      const tmpPath = `${targetPath}.tmp.${process.pid}`
-      await fs.promises.symlink(sourcePath, tmpPath);
-      await fs.promises.rename(tmpPath, targetPath);
     })
   );
 
   // Clean up store symlinks not included in this generation of node_modules
   await Promise.all(
     Array.from(managed).map((file) =>
-      fs.promises.unlink(path.join(node_modules, file)),
+      fs.promises.unlink(path.join(targetDir, file)),
     )
   );
 }
 
+async function main() {
+  const args = process.argv.slice(2);
+  const storePrefix = args[0];
+  const sourceModules = args[1];
+  await relinkModulesDir(sourceModules, node_modules, storePrefix);
+}
+
 main();
