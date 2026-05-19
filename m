From: "Samir Talwar" <samir@functional.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] import-npm-lock: fixes to correctly package Git dependencies
Date: Tue, 19 May 2026 21:51:54 +0000
Message-ID: <522083.patch.3cf242adde7a@nixpkgs.nixlore.dev>
In-Reply-To: <522083@nixpkgs.nixlore.dev>
References: <522083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522083/commits/3cf242adde7adef35c33f01db04e392627b9f0f3
X-GitHub-Login: SamirTalwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to use `importNpmLock.buildNodeModules` with an NPM
dependency from a (public) GitHub repository, I ran into a couple of
issues.

1.  I needed to pass `allRefs = true;` to the fetcher, but
    `buildNodeModules` does not expose `fetcherOpts` (unlike
    `importNpmLock`).
2.  My `package-lock.json` file contains a URL along the lines of
    `git+https://...`,  but `fetchGit` adds an extra `git+`, causing it
    to break. We therefore need to remove the `git+` prefix.
2.  The resulting `node_modules` directory contained a symbolic link to
    the built dependency, outside the `node_modules` directory. This
    meant that node.js would not honor the dependency's transient
    dependencies, as after following the symlink, it was not within the
    `node_modules` confines.

This therefore includes two patches, firstly to add `fetcherOpts` and
`packageSourceOverrides` to `buildNodeModules`, and secondly to replace
symlinks with copies where necessary.
---
 .../node/import-npm-lock/default.nix          | 21 ++++++++---
 .../hooks/canonicalize-symlinks.js            | 36 ++++++++++---------
 2 files changed, 36 insertions(+), 21 deletions(-)

diff --git a/pkgs/build-support/node/import-npm-lock/default.nix b/pkgs/build-support/node/import-npm-lock/default.nix
index e2f853d24e37..2aa8d5ab639b 100644
--- a/pkgs/build-support/node/import-npm-lock/default.nix
+++ b/pkgs/build-support/node/import-npm-lock/default.nix
@@ -57,17 +57,19 @@ let
                 }
                 // fetcherOpts
               ))
-            else if lib.hasPrefix "git" module.resolved then
+            else if lib.strings.hasPrefix "git" module.resolved then
               let
+                # `fetchGit` will add the `git+` prefix back.
+                schemeWithoutPrefix = lib.strings.removePrefix "git+" scheme;
                 url = elemAt mUrl 1;
-                urlParts = lib.splitString "#" url;
+                urlParts = lib.strings.splitString "#" url;
                 commit = if builtins.length urlParts == 2 then elemAt urlParts 1 else null;
               in
               (fetchGit (
                 {
-                  url = "${scheme}://${elemAt urlParts 0}";
+                  url = "${schemeWithoutPrefix}://${elemAt urlParts 0}";
                 }
-                // lib.optionalAttrs (commit != null) {
+                // lib.attrsets.optionalAttrs (commit != null) {
                   rev = commit;
                 }
                 // fetcherOpts
@@ -190,6 +192,9 @@ lib.fix (self: {
       packageLock ? importJSON (npmRoot + "/package-lock.json"),
       nodejs,
       derivationArgs ? { },
+      # The following arguments are just forwarded to `importNpmLock`
+      fetcherOpts ? { },
+      packageSourceOverrides ? { },
     }:
     let
       # Backwards compatibility: if derivationArgs contains passAsFile,
@@ -204,7 +209,13 @@ lib.fix (self: {
         dontUnpack = true;
 
         npmDeps = self.importNpmLock {
-          inherit npmRoot package packageLock;
+          inherit
+            npmRoot
+            package
+            packageLock
+            fetcherOpts
+            packageSourceOverrides
+            ;
         };
 
         package = toJSON package;
diff --git a/pkgs/build-support/node/import-npm-lock/hooks/canonicalize-symlinks.js b/pkgs/build-support/node/import-npm-lock/hooks/canonicalize-symlinks.js
index c5f731b54910..cf13927c0811 100644
--- a/pkgs/build-support/node/import-npm-lock/hooks/canonicalize-symlinks.js
+++ b/pkgs/build-support/node/import-npm-lock/hooks/canonicalize-symlinks.js
@@ -6,37 +6,41 @@ const path = require("path");
 // npm writes the symlinks relative to the build directory.
 //
 // This makes relocating node_modules tricky when refering to the store.
-// This script walks node_modules and canonicalizes symlinks.
+// This script walks node_modules and replaces symlinks to targets outside the
+// node_modules directory with copies.
 
-async function canonicalize(storePrefix, root) {
-  const entries = await fs.promises.readdir(root);
-  const paths = entries.map((entry) => path.join(root, entry));
+async function canonicalize(storePrefix, dir, root = path.resolve(dir)) {
+  const entries = await fs.promises.readdir(dir);
+  const paths = entries.map((entry) => path.join(dir, entry));
 
   const stats = await Promise.all(
     paths.map(async (path) => {
-      return {
-        path: path,
-        stat: await fs.promises.lstat(path),
-      };
-    })
+      return { path: path, stat: await fs.promises.lstat(path) };
+    }),
   );
 
   const symlinks = stats.filter((stat) => stat.stat.isSymbolicLink());
-  const dirs = stats.filter((stat) => stat.stat.isDirectory());
+  const subdirs = stats.filter((stat) => stat.stat.isDirectory());
 
-  // Canonicalize symlinks to their real path
+  // Replace symlinks outside the root directory with a copy of their target.
   await Promise.all(
     symlinks.map(async (stat) => {
       const target = await fs.promises.realpath(stat.path);
-      if (target.startsWith(storePrefix)) {
+      // We assume that symlinks within the root can remain without issue.
+      if (!target.startsWith(root + "/")) {
         await fs.promises.unlink(stat.path);
-        await fs.promises.symlink(target, stat.path);
+        await fs.promises.cp(target, stat.path, {
+          errorOnExist: true,
+          recursive: true,
+        });
       }
-    })
+    }),
   );
 
-  // Recurse into directories
-  await Promise.all(dirs.map((dir) => canonicalize(storePrefix, dir.path)));
+  // Recurse into directories.
+  await Promise.all(
+    subdirs.map((subdir) => canonicalize(storePrefix, subdir.path, root)),
+  );
 }
 
 async function main() {
