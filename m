From: "Lemon Lam" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fetch-yarn-deps: remove prefetch-yarn-deps
Date: Wed, 07 Jan 2026 18:35:20 +0000
Message-ID: <477829.patch.1c9d9562f78e@nixpkgs.nixlore.dev>
In-Reply-To: <477829@nixpkgs.nixlore.dev>
References: <477829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477829/commits/1c9d9562f78e27521105b6772b2571818a3197b0
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node/fetch-yarn-deps/common.js            |  19 --
 .../node/fetch-yarn-deps/default.nix          | 108 +--------
 .../node/fetch-yarn-deps/fixup.js             |  56 +++--
 .../node/fetch-yarn-deps/index.js             | 223 ------------------
 4 files changed, 37 insertions(+), 369 deletions(-)
 delete mode 100644 pkgs/build-support/node/fetch-yarn-deps/common.js
 delete mode 100755 pkgs/build-support/node/fetch-yarn-deps/index.js

diff --git a/pkgs/build-support/node/fetch-yarn-deps/common.js b/pkgs/build-support/node/fetch-yarn-deps/common.js
deleted file mode 100644
index 7f56ec26f491..000000000000
--- a/pkgs/build-support/node/fetch-yarn-deps/common.js
+++ /dev/null
@@ -1,19 +0,0 @@
-const path = require('path')
-
-// This has to match the logic in pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/urlToName.js
-// so that fixup_yarn_lock produces the same paths
-const urlToName = url => {
-  const isCodeloadGitTarballUrl = url.startsWith('https://codeload.github.com/') && url.includes('/tar.gz/')
-
-  if (url.startsWith('file:')) {
-    return url
-  } else if (url.startsWith('git+') || isCodeloadGitTarballUrl) {
-    return path.basename(url)
-  } else {
-    return url
-      .replace(/https:\/\/(.)*(.com)\//g, '') // prevents having long directory names
-      .replace(/[@/%:-]/g, '_') // replace @ and : and - and % characters with underscore
-  }
-}
-
-module.exports = { urlToName };
diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
index 67ee1bb1ef09..b7355c828752 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/default.nix
+++ b/pkgs/build-support/node/fetch-yarn-deps/default.nix
@@ -1,5 +1,5 @@
 {
-  stdenv,
+  stdenvNoCC,
   lib,
   makeWrapper,
   installShellFiles,
@@ -29,43 +29,7 @@ let
   tests = callPackage ./tests { };
 in
 {
-  prefetch-yarn-deps = stdenv.mkDerivation {
-    name = "prefetch-yarn-deps";
-
-    dontUnpack = true;
-    dontBuild = true;
-
-    nativeBuildInputs = [ makeWrapper ];
-    buildInputs = [ nodejs-slim ];
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out/bin $out/libexec
-
-      tar --strip-components=1 -xf ${yarnpkg-lockfile-tar} package/index.js
-      mv index.js $out/libexec/yarnpkg-lockfile.js
-      cp ${./common.js} $out/libexec/common.js
-      cp ${./index.js} $out/libexec/index.js
-
-      patchShebangs $out/libexec
-      makeWrapper $out/libexec/index.js $out/bin/prefetch-yarn-deps \
-        --prefix PATH : ${
-          lib.makeBinPath [
-            coreutils
-            nix-prefetch-git
-          ]
-        }
-
-      runHook postInstall
-    '';
-
-    passthru = {
-      inherit tests;
-    };
-  };
-
-  fixup-yarn-lock = stdenv.mkDerivation {
+  fixup-yarn-lock = stdenvNoCC.mkDerivation {
     name = "fixup-yarn-lock";
 
     dontUnpack = true;
@@ -81,7 +45,6 @@ in
 
       tar --strip-components=1 -xf ${yarnpkg-lockfile-tar} package/index.js
       mv index.js $out/libexec/yarnpkg-lockfile.js
-      cp ${./common.js} $out/libexec/common.js
       cp ${./fixup.js} $out/libexec/fixup.js
 
       patchShebangs $out/libexec
@@ -95,73 +58,6 @@ in
     };
   };
 
-  fetchYarnDeps =
-    let
-      f =
-        {
-          name ? "offline",
-          src ? null,
-          hash ? "",
-          sha256 ? "",
-          ...
-        }@args:
-        let
-          hash_ =
-            if hash != "" then
-              {
-                outputHashAlgo = null;
-                outputHash = hash;
-              }
-            else if sha256 != "" then
-              {
-                outputHashAlgo = "sha256";
-                outputHash = sha256;
-              }
-            else
-              {
-                outputHashAlgo = "sha256";
-                outputHash = lib.fakeSha256;
-              };
-        in
-        stdenv.mkDerivation (
-          {
-            inherit name;
-
-            dontUnpack = src == null;
-            dontInstall = true;
-
-            nativeBuildInputs = [
-              prefetch-yarn-deps
-              cacert
-            ];
-            GIT_SSL_CAINFO = "${cacert}/etc/ssl/certs/ca-bundle.crt";
-            NODE_EXTRA_CA_CERTS = "${cacert}/etc/ssl/certs/ca-bundle.crt";
-
-            buildPhase = ''
-              runHook preBuild
-
-              yarnLock=''${yarnLock:=$PWD/yarn.lock}
-              mkdir -p $out
-              (cd $out; prefetch-yarn-deps --verbose --builder $yarnLock)
-
-              runHook postBuild
-            '';
-
-            outputHashMode = "recursive";
-          }
-          // hash_
-          // (removeAttrs args (
-            [
-              "name"
-              "hash"
-              "sha256"
-            ]
-            ++ (lib.optional (src == null) "src")
-          ))
-        );
-    in
-    lib.setFunctionArgs f (lib.functionArgs f) // { inherit tests; };
-
   yarnConfigHook = makeSetupHook {
     name = "yarn-config-hook";
     propagatedBuildInputs = [
diff --git a/pkgs/build-support/node/fetch-yarn-deps/fixup.js b/pkgs/build-support/node/fetch-yarn-deps/fixup.js
index b9c8c90b6169..385c9b294c75 100755
--- a/pkgs/build-support/node/fetch-yarn-deps/fixup.js
+++ b/pkgs/build-support/node/fetch-yarn-deps/fixup.js
@@ -2,39 +2,53 @@
 'use strict'
 
 const fs = require('fs')
+const path = require('path')
 const process = require('process')
 const lockfile = require('./yarnpkg-lockfile.js')
-const { urlToName } = require('./common.js')
+
+const urlToName = url => {
+  const isCodeloadGitTarballUrl = url.startsWith('https://codeload.github.com/') && url.includes('/tar.gz/')
+
+  if (url.startsWith('file:')) {
+    return url
+  } else if (url.startsWith('git+') || isCodeloadGitTarballUrl) {
+    return path.basename(url)
+  } else {
+    return url
+      .replace(/https:\/\/(.)*(.com)\//g, '') // prevents having long directory names
+      .replace(/[@/%:-]/g, '_') // replace @ and : and - and % characters with underscore
+  }
+}
 
 const fixupYarnLock = async (lockContents, verbose) => {
   const lockData = lockfile.parse(lockContents)
 
   const fixedData = Object.fromEntries(
     Object.entries(lockData.object)
-    .map(([dep, pkg]) => {
-      if (pkg.resolved === undefined) {
-        console.warn(`no resolved URL for package ${dep}`)
-        var maybeFile = dep.split("@", 2)[1]
-        if (maybeFile.startsWith("file:")) {
-          console.log(`Rewriting URL for local file dependency ${dep}`)
-          pkg.resolved = maybeFile
+      .map(([dep, pkg]) => {
+        if (pkg.resolved === undefined) {
+          console.warn(`no resolved URL for package ${dep}`)
+          var maybeFile = dep.split("@", 2)[1]
+          if (maybeFile.startsWith("file:")) {
+            console.log(`Rewriting URL for local file dependency ${dep}`)
+            pkg.resolved = maybeFile
+          }
+          return [dep, pkg]
         }
-        return [dep, pkg]
-      }
-      const [ url, hash ] = pkg.resolved.split("#", 2)
+        const [url, hash] = pkg.resolved.split("#", 2)
 
-      if (hash || url.startsWith("https://codeload.github.com/")) {
-        if (verbose) console.log(`Removing integrity for git dependency ${dep}`)
-        delete pkg.integrity
-      }
+        if (hash || url.startsWith("https://codeload.github.com/")) {
+          if (verbose) console.log(`Removing integrity for git dependency ${dep}`)
+          delete pkg.integrity
+        }
 
-      if (verbose) console.log(`Rewriting URL ${url} for dependency ${dep}`)
-      pkg.resolved = urlToName(url)
-      if (hash)
-        pkg.resolved += `#${hash}`
+        if (verbose) console.log(`Rewriting URL ${url} for dependency ${dep}`)
+        pkg.resolved = urlToName(url)
+        if (hash)
+          pkg.resolved += `#${hash}`
 
-      return [dep, pkg]
-    })
+        return [dep, pkg]
+      })
   )
 
   if (verbose) console.log('Done')
diff --git a/pkgs/build-support/node/fetch-yarn-deps/index.js b/pkgs/build-support/node/fetch-yarn-deps/index.js
deleted file mode 100755
index 1799fbc71d68..000000000000
--- a/pkgs/build-support/node/fetch-yarn-deps/index.js
+++ /dev/null
@@ -1,223 +0,0 @@
-#!/usr/bin/env node
-'use strict'
-
-const fs = require('fs')
-const crypto = require('crypto')
-const process = require('process')
-const https = require('https')
-const child_process = require('child_process')
-const path = require('path')
-const lockfile = require('./yarnpkg-lockfile.js')
-const { promisify } = require('util')
-const url = require('url')
-const { URL } = url;
-const { urlToName } = require('./common.js')
-
-const execFile = promisify(child_process.execFile)
-
-const exec = async (...args) => {
-  const res = await execFile(...args)
-  if (res.error) throw new Error(res.stderr)
-  return res
-}
-
-const downloadFileHttps = (fileName, url, expectedHash, verbose, hashType = 'sha1') => {
-  return new Promise((resolve, reject) => {
-    const get = (url, redirects = 0) => https.get(url, (res) => {
-      if(redirects > 10) {
-        reject('Too many redirects!');
-        return;
-      }
-      if(res.statusCode === 301 || res.statusCode === 302) {
-        const location = new URL(res.headers.location, url);
-        if (verbose) console.log('following redirect to ' + location);
-        return get(location, redirects + 1);
-      }
-      const file = fs.createWriteStream(fileName)
-      const hash = crypto.createHash(hashType)
-      res.pipe(file)
-      res.pipe(hash).setEncoding('hex')
-      res.on('end', () => {
-        file.close()
-        const h = hash.read()
-        if (expectedHash === undefined){
-          console.log(`Warning: lockfile url ${url} doesn't end in "#<hash>" to validate against. Downloaded file had hash ${h}.`);
-        } else if (h != expectedHash) return reject(new Error(`hash mismatch, expected ${expectedHash}, got ${h} for ${url}`))
-        resolve()
-      })
-      res.on('error', e => reject(e))
-    })
-    get(url)
-  })
-}
-
-const downloadGit = async (fileName, url, rev) => {
-  await exec('nix-prefetch-git', [
-    '--out', fileName + '.tmp',
-    '--url', url,
-    '--rev', rev,
-    '--builder'
-  ])
-
-  await exec('tar', [
-    // hopefully make it reproducible across runs and systems
-    '--owner=0', '--group=0', '--numeric-owner', '--format=gnu', '--sort=name', '--mtime=@1',
-
-    // Set u+w because tar-fs can't unpack archives with read-only dirs: https://github.com/mafintosh/tar-fs/issues/79
-    '--mode', 'u+w',
-
-    '-C', fileName + '.tmp',
-    '-cf', fileName, '.'
-  ])
-
-  await exec('rm', [ '-rf', fileName + '.tmp', ])
-}
-
-const isGitUrl = pattern => {
-  // https://github.com/yarnpkg/yarn/blob/3119382885ea373d3c13d6a846de743eca8c914b/src/resolvers/exotics/git-resolver.js#L15-L47
-  const GIT_HOSTS = ['github.com', 'gitlab.com', 'bitbucket.com', 'bitbucket.org']
-  const GIT_PATTERN_MATCHERS = [/^git:/, /^git\+.+:/, /^ssh:/, /^https?:.+\.git$/, /^https?:.+\.git#.+/]
-
-  for (const matcher of GIT_PATTERN_MATCHERS) if (matcher.test(pattern)) return true
-
-  const {hostname, path} = url.parse(pattern)
-  if (hostname && path && GIT_HOSTS.indexOf(hostname) >= 0
-    // only if dependency is pointing to a git repo,
-    // e.g. facebook/flow and not file in a git repo facebook/flow/archive/v1.0.0.tar.gz
-    && path.split('/').filter(p => !!p).length === 2
-  ) return true
-
-  return false
-}
-
-const downloadPkg = (pkg, verbose) => {
-  for (let marker of ['@file:', '@link:']) {
-    const split = pkg.key.split(marker)
-    if (split.length == 2) {
-      console.info(`ignoring lockfile entry "${split[0]}" which points at path "${split[1]}"`)
-      return
-    } else if (split.length > 2) {
-      throw new Error(`The lockfile entry key "${pkg.key}" contains "${marker}" more than once. Processing is not implemented.`)
-    }
-  }
-
-  if (pkg.resolved === undefined) {
-    throw new Error(`The lockfile entry with key "${pkg.key}" cannot be downloaded because it is missing the "resolved" attribute, which should contain the URL to download from. The lockfile might be invalid.`)
-  }
-
-  const [ url, hash ] = pkg.resolved.split('#')
-  if (verbose) console.log('downloading ' + url)
-  const fileName = urlToName(url)
-  const s = url.split('/')
-  if (url.startsWith('https://codeload.github.com/') && url.includes('/tar.gz/')) {
-    return downloadGit(fileName, `https://github.com/${s[3]}/${s[4]}.git`, s[s.length-1])
-  } else if (url.startsWith('https://github.com/') && url.endsWith('.tar.gz') &&
-    (
-      s.length <= 5 ||    // https://github.com/owner/repo.tgz#feedface...
-      s[5] == "archive"   // https://github.com/owner/repo/archive/refs/tags/v0.220.1.tar.gz
-    )) {
-    return downloadGit(fileName, `https://github.com/${s[3]}/${s[4]}.git`, s[s.length-1].replace(/.tar.gz$/, ''))
-  } else if (isGitUrl(url)) {
-    return downloadGit(fileName, url.replace(/^git\+/, ''), hash)
-  } else if (url.startsWith('https://')) {
-    if (typeof pkg.integrity === 'string' || pkg.integrity instanceof String) {
-      const [ type, checksum ] = pkg.integrity.split('-')
-      return downloadFileHttps(fileName, url, Buffer.from(checksum, 'base64').toString('hex'), verbose, type)
-    }
-    return downloadFileHttps(fileName, url, hash, verbose)
-  } else if (url.startsWith('file:')) {
-    console.warn(`ignoring unsupported file:path url "${url}"`)
-  } else {
-    throw new Error('don\'t know how to download "' + url + '"')
-  }
-}
-
-const performParallel = tasks => {
-  const worker = async () => {
-    while (tasks.length > 0) await tasks.shift()()
-  }
-
-  const workers = []
-  for (let i = 0; i < 4; i++) {
-    workers.push(worker())
-  }
-
-  return Promise.all(workers)
-}
-
-// This could be implemented using [`Map.groupBy`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Map/groupBy),
-// but that method is only supported starting with Node 21
-const uniqueBy = (arr, callback) => {
-  const map = new Map()
-  for (const elem of arr) {
-    map.set(callback(elem), elem)
-  }
-  return [...map.values()]
-}
-
-const prefetchYarnDeps = async (lockContents, verbose) => {
-  const lockData = lockfile.parse(lockContents)
-  await performParallel(
-    uniqueBy(Object.entries(lockData.object), ([_, value]) => value.resolved)
-    .map(([key, value]) => () => downloadPkg({ key, ...value }, verbose))
-  )
-  await fs.promises.writeFile('yarn.lock', lockContents)
-  if (verbose) console.log('Done')
-}
-
-const showUsage = async () => {
-  process.stderr.write(`
-syntax: prefetch-yarn-deps [path to yarn.lock] [options]
-
-Options:
-  -h --help         Show this help
-  -v --verbose      Verbose output
-  --builder         Only perform the download to current directory, then exit
-`)
-  process.exit(1)
-}
-
-const main = async () => {
-  const args = process.argv.slice(2)
-  let next, lockFile, verbose, isBuilder
-  while (next = args.shift()) {
-    if (next == '--builder') {
-      isBuilder = true
-    } else if (next == '--verbose' || next == '-v') {
-      verbose = true
-    } else if (next == '--help' || next == '-h') {
-      showUsage()
-    } else if (!lockFile) {
-      lockFile = next
-    } else {
-      showUsage()
-    }
-  }
-  let lockContents
-  try {
-    lockContents = await fs.promises.readFile(lockFile || 'yarn.lock', 'utf-8')
-  } catch {
-    showUsage()
-  }
-
-  if (isBuilder) {
-    await prefetchYarnDeps(lockContents, verbose)
-  } else {
-    const { stdout: tmpDir } = await exec('mktemp', [ '-d' ])
-
-    try {
-      process.chdir(tmpDir.trim())
-      await prefetchYarnDeps(lockContents, verbose)
-      const { stdout: hash } = await exec('nix-hash', [ '--type', 'sha256', '--base32', tmpDir.trim() ])
-      console.log(hash)
-    } finally {
-      await exec('rm', [ '-rf', tmpDir.trim() ])
-    }
-  }
-}
-
-main()
-  .catch(e => {
-    console.error(e)
-    process.exit(1)
-  })
