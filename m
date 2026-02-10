From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarnConfigHook: rewrite git URLs in package.json
Date: Tue, 10 Feb 2026 10:55:11 +0000
Message-ID: <489040.patch.e0cccf48ac61@nixpkgs.nixlore.dev>
In-Reply-To: <489040@nixpkgs.nixlore.dev>
References: <489040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489040/commits/e0cccf48ac611d35fc393d01ccc2a84ffc65b495
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node/fetch-yarn-deps/fixup.js             | 54 ++++++++++++++++++-
 1 file changed, 52 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/node/fetch-yarn-deps/fixup.js b/pkgs/build-support/node/fetch-yarn-deps/fixup.js
index b9c8c90b6169..55f5a4d79d3c 100755
--- a/pkgs/build-support/node/fetch-yarn-deps/fixup.js
+++ b/pkgs/build-support/node/fetch-yarn-deps/fixup.js
@@ -2,12 +2,14 @@
 'use strict'
 
 const fs = require('fs')
+const path = require('path')
 const process = require('process')
 const lockfile = require('./yarnpkg-lockfile.js')
 const { urlToName } = require('./common.js')
 
 const fixupYarnLock = async (lockContents, verbose) => {
   const lockData = lockfile.parse(lockContents)
+  const urlRewrites = new Map()
 
   const fixedData = Object.fromEntries(
     Object.entries(lockData.object)
@@ -33,13 +35,58 @@ const fixupYarnLock = async (lockContents, verbose) => {
       if (hash)
         pkg.resolved += `#${hash}`
 
+      // Yarn uses the lockfile entry key to decide which resolver to use.
+      // Keys containing "git+" or ending in ".git" trigger the git resolver,
+      // which tries to run the git binary. Strip these so yarn treats the
+      // dependency as a regular tarball resolved from the offline cache.
+      let fixedDep = dep.replace(/@git\+/, '@').replace(/\.git(#|$)/, '$1')
+      if (fixedDep !== dep) {
+        // Record the version URL rewrite so we can apply it to internal refs and package.json
+        const oldVersion = dep.match(/^@?[^@]+@(.+)$/)[1]
+        const newVersion = fixedDep.match(/^@?[^@]+@(.+)$/)[1]
+        urlRewrites.set(oldVersion, newVersion)
+        return [fixedDep, pkg]
+      }
       return [dep, pkg]
     })
   )
 
+  // Other lockfile entries may reference git dependencies in their
+  // dependencies/optionalDependencies fields. These references must match the
+  // rewritten keys above, otherwise yarn can't find the entry and falls back
+  // to the git resolver.
+  if (urlRewrites.size > 0) {
+    for (const pkg of Object.values(fixedData)) {
+      for (const depField of ['dependencies', 'optionalDependencies']) {
+        if (!pkg[depField]) continue
+        for (const [name, version] of Object.entries(pkg[depField])) {
+          if (urlRewrites.has(version)) pkg[depField][name] = urlRewrites.get(version)
+        }
+      }
+    }
+  }
+
   if (verbose) console.log('Done')
 
-  return fixedData
+  return { fixedData, urlRewrites }
+}
+
+// package.json may also reference git dependencies. Apply the same rewrites
+// so that yarn's lookup keys match the rewritten lockfile entry keys.
+const fixupPackageJson = async (pkgJsonPath, urlRewrites, verbose) => {
+  if (urlRewrites.size === 0 || !fs.existsSync(pkgJsonPath)) return
+
+  const pkgJson = JSON.parse(await fs.promises.readFile(pkgJsonPath, 'utf-8'))
+  for (const field of ['dependencies', 'devDependencies', 'optionalDependencies']) {
+    if (!pkgJson[field]) continue
+    for (const [name, version] of Object.entries(pkgJson[field])) {
+      if (urlRewrites.has(version)) {
+        if (verbose) console.log(`Rewriting package.json ${field}.${name}: ${version} -> ${urlRewrites.get(version)}`)
+        pkgJson[field][name] = urlRewrites.get(version)
+      }
+    }
+  }
+  await fs.promises.writeFile(pkgJsonPath, JSON.stringify(pkgJson, null, 2) + '\n')
 }
 
 const showUsage = async () => {
@@ -74,8 +121,11 @@ const main = async () => {
     showUsage()
   }
 
-  const fixedData = await fixupYarnLock(lockContents, verbose)
+  const { fixedData, urlRewrites } = await fixupYarnLock(lockContents, verbose)
   await fs.promises.writeFile(lockFile || 'yarn.lock', lockfile.stringify(fixedData))
+
+  const pkgJsonPath = path.join(path.dirname(lockFile || 'yarn.lock'), 'package.json')
+  await fixupPackageJson(pkgJsonPath, urlRewrites, verbose)
 }
 
 main()
