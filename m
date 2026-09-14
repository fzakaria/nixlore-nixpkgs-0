From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarn-berry: patch `got` dependency
Date: Mon, 14 Sep 2026 13:59:32 +0000
Message-ID: <563221.patch.aab8b77ebcf2@nixpkgs.nixlore.dev>
In-Reply-To: <563221@nixpkgs.nixlore.dev>
References: <563221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563221/commits/aab8b77ebcf262cd9f3801c71e823c3163fb0aef
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 80dbcc8cd2ba7d0f0ec864898961600ccd2d1d28)
---
 .../ya/yarn-berry/got-npm-11.8.2.patch        | 49 +++++++++++++++++++
 pkgs/by-name/ya/yarn-berry/package.nix        | 17 +++++++
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/ya/yarn-berry/got-npm-11.8.2.patch

diff --git a/pkgs/by-name/ya/yarn-berry/got-npm-11.8.2.patch b/pkgs/by-name/ya/yarn-berry/got-npm-11.8.2.patch
new file mode 100644
index 000000000000..371f8f949ccf
--- /dev/null
+++ b/pkgs/by-name/ya/yarn-berry/got-npm-11.8.2.patch
@@ -0,0 +1,49 @@
+diff --git a/dist/source/as-promise/index.js b/dist/source/as-promise/index.js
+index 9575c09d653037596ddf945afccedbbc672c4ee6..4560ce3bdcfdca11b7eaeaba1ff83a28f7a0caac 100644
+--- a/dist/source/as-promise/index.js
++++ b/dist/source/as-promise/index.js
+@@ -30,6 +30,7 @@ function asPromise(normalizedOptions) {
+     let globalRequest;
+     let globalResponse;
+     const emitter = new events_1.EventEmitter();
++    let promiseSettled = false;
+     const promise = new PCancelable((resolve, reject, onCancel) => {
+         const makeRequest = (retryCount) => {
+             const request = new core_1.default(undefined, normalizedOptions);
+@@ -37,7 +38,10 @@ function asPromise(normalizedOptions) {
+             request._noPipe = true;
+             onCancel(() => request.destroy());
+             onCancel.shouldReject = false;
+-            onCancel(() => reject(new types_1.CancelError(request)));
++            onCancel(() => {
++                promiseSettled = true;
++                reject(new types_1.CancelError(request))
++            });
+             globalRequest = request;
+             request.once('response', async (response) => {
+                 var _a;
+@@ -118,12 +122,14 @@ function asPromise(normalizedOptions) {
+                     return;
+                 }
+                 globalResponse = response;
++                promiseSettled = true;
+                 resolve(request.options.resolveBodyOnly ? response.body : response);
+             });
+             const onError = (error) => {
+                 if (promise.isCanceled) {
+                     return;
+                 }
++                promiseSettled = true;
+                 const { options } = request;
+                 if (error instanceof types_1.HTTPError && !options.throwHttpErrors) {
+                     const { response } = error;
+@@ -135,6 +141,9 @@ function asPromise(normalizedOptions) {
+             request.once('error', onError);
+             const previousBody = request.options.body;
+             request.once('retry', (newRetryCount, error) => {
++                if (promiseSettled) {
++                    return;
++                }
+                 var _a, _b;
+                 if (previousBody === ((_a = error.request) === null || _a === void 0 ? void 0 : _a.options.body) && is_1.default.nodeStream((_b = error.request) === null || _b === void 0 ? void 0 : _b.options.body)) {
+                     onError(error);
diff --git a/pkgs/by-name/ya/yarn-berry/package.nix b/pkgs/by-name/ya/yarn-berry/package.nix
index 1237c3ae9bbb..573fefd4774a 100644
--- a/pkgs/by-name/ya/yarn-berry/package.nix
+++ b/pkgs/by-name/ya/yarn-berry/package.nix
@@ -1,5 +1,7 @@
 {
   fetchFromGitHub,
+  unzip,
+  zip,
   lib,
   pkgs,
   nodejs,
@@ -35,6 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     nodejs
     yarn
+    unzip
+    zip
   ];
 
   strictDeps = true;
@@ -43,6 +47,19 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildPhase = ''
     runHook preBuild
+
+    (
+      # Remove when Yarn updates or removes the `got` dependency
+      # https://github.com/yarnpkg/berry/issues/7245#issuecomment-5538874542
+      GOT_CACHE_PATH=$(printf '%s' $(pwd)/.yarn/cache/got-npm-11.8.2-c1eb105458-*.zip)
+      cd $(mktemp -d)
+      unzip $GOT_CACHE_PATH -d .
+      rm $GOT_CACHE_PATH
+      patch -p1 -d node_modules/got < ${./got-npm-11.8.2.patch}
+      zip -Xr got-patched.zip node_modules
+      mv got-patched.zip $GOT_CACHE_PATH
+    )
+
     yarn workspace @yarnpkg/cli build:cli
     runHook postBuild
   '';
