From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] prefetchYarnDeps: add support for NIX_MIRRORS_npm
Date: Sat, 28 Mar 2026 11:38:35 +0000
Message-ID: <504349.patch.8c00770e8049@nixpkgs.nixlore.dev>
In-Reply-To: <504349@nixpkgs.nixlore.dev>
References: <504349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504349/commits/8c00770e8049c5e4cfa856908fc867b4bf77efbf
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../node/fetch-yarn-deps/default.nix             |  3 +++
 pkgs/build-support/node/fetch-yarn-deps/index.js | 16 ++++++++++++++++
 2 files changed, 19 insertions(+)

diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
index 9bce7d2f628d..3977be820197 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/default.nix
+++ b/pkgs/build-support/node/fetch-yarn-deps/default.nix
@@ -142,6 +142,8 @@ in
               NODE_EXTRA_CA_CERTS = "${cacert}/etc/ssl/certs/ca-bundle.crt";
             };
 
+            impureEnvVars = [ "NIX_MIRRORS_npm" ] ++ args.impureEnvVars or [ ];
+
             buildPhase = ''
               runHook preBuild
 
@@ -160,6 +162,7 @@ in
               "name"
               "hash"
               "sha256"
+              "impureEnvVars"
             ]
             ++ (lib.optional (src == null) "src")
           ))
diff --git a/pkgs/build-support/node/fetch-yarn-deps/index.js b/pkgs/build-support/node/fetch-yarn-deps/index.js
index 1799fbc71d68..0918ee4f6102 100755
--- a/pkgs/build-support/node/fetch-yarn-deps/index.js
+++ b/pkgs/build-support/node/fetch-yarn-deps/index.js
@@ -21,7 +21,23 @@ const exec = async (...args) => {
   return res
 }
 
+// Expand this with yarn and jsr in the future?
+const getMirrorsFromEnv = () => {
+  return {
+    "registry.npmjs.org": process.env.NIX_MIRRORS_npm,
+  };
+}
+
 const downloadFileHttps = (fileName, url, expectedHash, verbose, hashType = 'sha1') => {
+  const mirrors = getMirrorsFromEnv();
+  const parsedUrl = new URL(url);
+  const mirror = mirrors[parsedUrl.hostname];
+
+  if (mirror) {
+    const newUrl = new URL(`${parsedUrl.pathname}${parsedUrl.search}${parsedUrl.hash}`, mirror);
+    url = newUrl.toString();
+  }
+
   return new Promise((resolve, reject) => {
     const get = (url, redirects = 0) => https.get(url, (res) => {
       if(redirects > 10) {
