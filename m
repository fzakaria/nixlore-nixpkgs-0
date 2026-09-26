From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prefetch-yarn-deps: use undici and EnvHttpProxyAgent to support proxies
Date: Sat, 26 Sep 2026 12:53:59 +0000
Message-ID: <567156.patch.3fbe54564dbb@nixpkgs.nixlore.dev>
In-Reply-To: <567156@nixpkgs.nixlore.dev>
References: <567156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567156/commits/3fbe54564dbb203dc6ebb1ec0ee4ade8ea4f3cf1
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../node/fetch-yarn-deps/default.nix          |  9 +++
 .../node/fetch-yarn-deps/index.js             | 66 +++++++++----------
 2 files changed, 41 insertions(+), 34 deletions(-)

diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
index bb91d1d54ccc..dbce2bbbc166 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/default.nix
+++ b/pkgs/build-support/node/fetch-yarn-deps/default.nix
@@ -24,6 +24,10 @@ let
     url = "https://registry.yarnpkg.com/@yarnpkg/lockfile/-/lockfile-1.1.0.tgz";
     hash = "sha512-GpSwvyXOcOOlV70vbnzjj4fW5xW/FdUF6nQEt1ENy7m4ZCczi1+/buVUPAqmGfqznsORNFzUMjctTIp8a9tuCQ==";
   };
+  undici = fetchurl {
+    url = "https://registry.yarnpkg.com/undici/-/undici-8.12.3.tgz";
+    hash = "sha512-+fdndUTwBP86cVjihTp21hZHo7d6oj1c/47XPA3lL8mM0XHs+C4EkcjmgRsFnFk2f/UONGDy9ItBItmXsLOQHw==";
+  };
 
   tests = callPackage ./tests { };
 in
@@ -45,6 +49,11 @@ in
 
       tar --strip-components=1 -xf ${yarnpkg-lockfile-tar} package/index.js
       mv index.js $out/libexec/yarnpkg-lockfile.js
+
+      mkdir -p $out/libexec/undici
+      tar --strip-components=1 -xf ${undici} -C $out/libexec/undici
+      rm -r $out/libexec/undici/{types,docs}
+
       cp ${./common.js} $out/libexec/common.js
       cp ${./index.js} $out/libexec/index.js
 
diff --git a/pkgs/build-support/node/fetch-yarn-deps/index.js b/pkgs/build-support/node/fetch-yarn-deps/index.js
index 4b0fca4d37b3..7a6452fc2993 100755
--- a/pkgs/build-support/node/fetch-yarn-deps/index.js
+++ b/pkgs/build-support/node/fetch-yarn-deps/index.js
@@ -4,14 +4,15 @@
 const fs = require('fs')
 const crypto = require('crypto')
 const process = require('process')
-const https = require('https')
 const child_process = require('child_process')
-const path = require('path')
 const lockfile = require('./yarnpkg-lockfile.js')
+const { EnvHttpProxyAgent, install, setGlobalDispatcher, getGlobalDispatcher, interceptors, request } = require('./undici')
 const { promisify } = require('util')
-const url = require('url')
-const { URL } = url;
 const { urlToName } = require('./common.js')
+const { pipeline } = require('stream/promises')
+
+install();
+setGlobalDispatcher(new EnvHttpProxyAgent());
 
 const execFile = promisify(child_process.execFile)
 
@@ -27,40 +28,37 @@ function ensureTrailingSlash(str) {
   return str.endsWith('/') ? str : str + '/';
 }
 
-const downloadFileHttps = (fileName, url, expectedHash, verbose, hashType = 'sha1', mirrorRegistryUrl = null) => {
-
+const downloadFileHttps = async (fileName, url, expectedHash, verbose, hashType = 'sha1', mirrorRegistryUrl = null) => {
   const registryUrl =
     mirrorRegistryUrl && url.startsWith(yarnRegistryUrl)
       ? url.replace(yarnRegistryUrl, ensureTrailingSlash(mirrorRegistryUrl))
       : url;
 
-  return new Promise((resolve, reject) => {
-    const get = (registryUrl, redirects = 0) => https.get(registryUrl, (res) => {
-      if(redirects > 10) {
-        reject('Too many redirects!');
-        return;
-      }
-      if(res.statusCode === 301 || res.statusCode === 302) {
-        const location = new URL(res.headers.location, registryUrl);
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
-          console.log(`Warning: lockfile url ${registryUrl} doesn't end in "#<hash>" to validate against. Downloaded file had hash ${h}.`);
-        } else if (h != expectedHash) return reject(new Error(`hash mismatch, expected ${expectedHash}, got ${h} for ${registryUrl}`))
-        resolve()
-      })
-      res.on('error', e => reject(e))
-    })
-    get(registryUrl)
+  const agent = getGlobalDispatcher().compose([
+    interceptors.redirect({ maxRedirections: 10 })
+  ]);
+
+  const res = await request(registryUrl, {
+    dispatcher: agent,
   })
+
+  const file = fs.createWriteStream(fileName)
+  const hash = crypto.createHash(hashType)
+
+  // defer writing file so we can deal with the hash first
+  const fileWrite = pipeline(res.body, file);
+  await pipeline(res.body, hash);
+
+  hash.setEncoding('hex');
+  const h = hash.read();
+
+  if (expectedHash === undefined) {
+    console.log(`Warning: lockfile url ${registryUrl} doesn't end in "#<hash>" to validate against. Downloaded file had hash ${h}.`);
+  } else if (h != expectedHash) {
+    throw new Error(`hash mismatch, expected ${expectedHash}, got ${h} for ${registryUrl}`)
+  }
+
+  await fileWrite;
 }
 
 const downloadGit = async (fileName, url, rev) => {
@@ -92,8 +90,8 @@ const isGitUrl = pattern => {
 
   for (const matcher of GIT_PATTERN_MATCHERS) if (matcher.test(pattern)) return true
 
-  const {hostname, path} = url.parse(pattern)
-  if (hostname && path && GIT_HOSTS.indexOf(hostname) >= 0
+  const url = new URL(pattern)
+  if (url.hostname && url.path && GIT_HOSTS.indexOf(url.hostname) >= 0
     // only if dependency is pointing to a git repo,
     // e.g. facebook/flow and not file in a git repo facebook/flow/archive/v1.0.0.tar.gz
     && path.split('/').filter(p => !!p).length === 2
