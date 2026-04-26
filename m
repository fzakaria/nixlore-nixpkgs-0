From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/35] element-call: fix for Yarn 4.14
Date: Sun, 26 Apr 2026 17:17:09 +0000
Message-ID: <513745.patch.b321ab9f6767@nixpkgs.nixlore.dev>
In-Reply-To: <513745@nixpkgs.nixlore.dev>
References: <513745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513745/commits/b321ab9f6767aa494c7ee81ea32cb062eca9ccf2
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/element-call/package.nix      | 10 +++++++--
 .../el/element-call/yarn-4.14-support.patch   | 21 +++++++++++++++++++
 2 files changed, 29 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/el/element-call/yarn-4.14-support.patch

diff --git a/pkgs/by-name/el/element-call/package.nix b/pkgs/by-name/el/element-call/package.nix
index f5604b92bba8..be6a7c822c9d 100644
--- a/pkgs/by-name/el/element-call/package.nix
+++ b/pkgs/by-name/el/element-call/package.nix
@@ -21,6 +21,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-/5RkZNf/ErSxNwW0ZfPwF52k3fZzAQAFMmbJ9xM7f74=";
   };
 
+  patches = [
+    # Remove after updating since project has moved to pnpm
+    # https://github.com/element-hq/element-call/blob/v0.19.2/package.json#L159
+    ./yarn-4.14-support.patch
+  ];
+
   matrixJsSdkRevision = "6e3efef0c5f660df47cf00874927dec1c75cc3cf";
   matrixJsSdkOfflineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.offlineCache}/checkouts/${finalAttrs.matrixJsSdkRevision}/yarn.lock";
@@ -47,8 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   missingHashes = ./missing-hashes.json;
   offlineCache = yarn-berry.fetchYarnBerryDeps {
-    inherit (finalAttrs) src missingHashes;
-    hash = "sha256-Ose2PlsNHlCllynl+aIx/nToqtsqs7f43znOTLm2WEE=";
+    inherit (finalAttrs) src missingHashes patches;
+    hash = "sha256-2P4kwccT2WP2SlJJ1biZCRU8O+Y43sGJmfRTUujklUg=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/el/element-call/yarn-4.14-support.patch b/pkgs/by-name/el/element-call/yarn-4.14-support.patch
new file mode 100644
index 000000000000..bb64eb874448
--- /dev/null
+++ b/pkgs/by-name/el/element-call/yarn-4.14-support.patch
@@ -0,0 +1,21 @@
+diff --git a/.yarnrc.yml b/.yarnrc.yml
+--- a/.yarnrc.yml
++++ b/.yarnrc.yml
+@@ -1,3 +1,6 @@
+ nodeLinker: node-modules
+ plugins:
+   - .yarn/plugins/linker.cjs
++approvedGitRepositories:
++  - "**"
++enableScripts: true
+diff --git a/yarn.lock b/yarn.lock
+--- a/yarn.lock
++++ b/yarn.lock
+@@ -2,6 +2,6 @@
+ # Manual changes might be lost - proceed with caution!
+ 
+ __metadata:
+-  version: 8
++  version: 9
+   cacheKey: 10c0
+ 
