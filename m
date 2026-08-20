From: "Ben Richeson" <benricheson101@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchYarnDeps: fix filename collisions for same-repo git deps with different revisions
Date: Thu, 20 Aug 2026 15:42:55 +0000
Message-ID: <554725.patch.6a30e5b7d320@nixpkgs.nixlore.dev>
In-Reply-To: <554725@nixpkgs.nixlore.dev>
References: <554725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554725/commits/6a30e5b7d3206c873db5d07a24e242ac0ab1c3cd
X-GitHub-Login: Benricheson101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/node/fetch-yarn-deps/common.js          | 7 +++++--
 pkgs/build-support/node/fetch-yarn-deps/fixup.js           | 2 +-
 pkgs/build-support/node/fetch-yarn-deps/index.js           | 2 +-
 pkgs/build-support/node/fetch-yarn-deps/tests/default.nix  | 6 +++++-
 .../node/fetch-yarn-deps/tests/git-multi-rev.lock          | 7 +++++++
 5 files changed, 19 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/build-support/node/fetch-yarn-deps/tests/git-multi-rev.lock

diff --git a/pkgs/build-support/node/fetch-yarn-deps/common.js b/pkgs/build-support/node/fetch-yarn-deps/common.js
index 08168a508760..749394a291fa 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/common.js
+++ b/pkgs/build-support/node/fetch-yarn-deps/common.js
@@ -1,11 +1,14 @@
 const path = require('path')
 
-const urlToName = url => {
+const urlToName = (url, hash) => {
   const isCodeloadGitTarballUrl = url.startsWith('https://codeload.github.com/') && url.includes('/tar.gz/')
 
   if (url.startsWith('file:')) {
     return url
-  } else if (url.startsWith('git+') || isCodeloadGitTarballUrl) {
+  } else if (url.startsWith('git+')) {
+    const base = path.basename(url);
+    return hash ? `${base}-${hash}` : base;
+  } else if (isCodeloadGitTarballUrl) {
     return path.basename(url)
   } else {
     return url
diff --git a/pkgs/build-support/node/fetch-yarn-deps/fixup.js b/pkgs/build-support/node/fetch-yarn-deps/fixup.js
index b9c8c90b6169..5429c61b73dd 100755
--- a/pkgs/build-support/node/fetch-yarn-deps/fixup.js
+++ b/pkgs/build-support/node/fetch-yarn-deps/fixup.js
@@ -29,7 +29,7 @@ const fixupYarnLock = async (lockContents, verbose) => {
       }
 
       if (verbose) console.log(`Rewriting URL ${url} for dependency ${dep}`)
-      pkg.resolved = urlToName(url)
+      pkg.resolved = urlToName(url, hash)
       if (hash)
         pkg.resolved += `#${hash}`
 
diff --git a/pkgs/build-support/node/fetch-yarn-deps/index.js b/pkgs/build-support/node/fetch-yarn-deps/index.js
index 1799fbc71d68..85cac8817abb 100755
--- a/pkgs/build-support/node/fetch-yarn-deps/index.js
+++ b/pkgs/build-support/node/fetch-yarn-deps/index.js
@@ -107,7 +107,7 @@ const downloadPkg = (pkg, verbose) => {
 
   const [ url, hash ] = pkg.resolved.split('#')
   if (verbose) console.log('downloading ' + url)
-  const fileName = urlToName(url)
+  const fileName = urlToName(url, hash)
   const s = url.split('/')
   if (url.startsWith('https://codeload.github.com/') && url.includes('/tar.gz/')) {
     return downloadGit(fileName, `https://github.com/${s[3]}/${s[4]}.git`, s[s.length-1])
diff --git a/pkgs/build-support/node/fetch-yarn-deps/tests/default.nix b/pkgs/build-support/node/fetch-yarn-deps/tests/default.nix
index 2d563dac87dc..af14b5bd84d4 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/tests/default.nix
+++ b/pkgs/build-support/node/fetch-yarn-deps/tests/default.nix
@@ -11,7 +11,7 @@
   };
   gitDep = testers.invalidateFetcherByDrvHash fetchYarnDeps {
     yarnLock = ./git.lock;
-    sha256 = "sha256-f90IiEzHDiBdswWewRBHcJfqqpPipaMg8N0DVLq2e8Q=";
+    sha256 = "sha256-PsCQGLc5NCXJBU+eSE+OLymX5iEZyKTw8ZET8gefGhs=";
   };
   githubDep = testers.invalidateFetcherByDrvHash fetchYarnDeps {
     yarnLock = ./github.lock;
@@ -25,4 +25,8 @@
     yarnLock = ./giturl.lock;
     sha256 = "sha256-VPnyqN6lePQZGXwR7VhbFnP7/0/LB621RZwT1F+KzVQ=";
   };
+  gitMultiRevDep = testers.invalidateFetcherByDrvHash fetchYarnDeps {
+    yarnLock = ./git-multi-rev.lock;
+    sha256 = "sha256-y4ulvP99lMjmjnjoSSivWW/1iQBsvvLLwT5zwqSrmn8=";
+  };
 }
diff --git a/pkgs/build-support/node/fetch-yarn-deps/tests/git-multi-rev.lock b/pkgs/build-support/node/fetch-yarn-deps/tests/git-multi-rev.lock
new file mode 100644
index 000000000000..3ca045a8dc9f
--- /dev/null
+++ b/pkgs/build-support/node/fetch-yarn-deps/tests/git-multi-rev.lock
@@ -0,0 +1,7 @@
+"semver-new@git+https://github.com/npm/node-semver.git#6e05b7637396ac66522cff8731f07cfe0ef49a29":
+  version "7.8.5"
+  resolved "git+https://github.com/npm/node-semver.git#6e05b7637396ac66522cff8731f07cfe0ef49a29"
+
+"semver-old@git+https://github.com/npm/node-semver.git#8640bd68f1653e504b53e9be4030eccdfe4c307a":
+  version "7.8.4"
+  resolved "git+https://github.com/npm/node-semver.git#8640bd68f1653e504b53e9be4030eccdfe4c307a"
