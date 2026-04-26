From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/35] joplin-cli: fix for Yarn 4.14
Date: Sun, 26 Apr 2026 17:17:12 +0000
Message-ID: <513745.patch.3e85b9bd7502@nixpkgs.nixlore.dev>
In-Reply-To: <513745@nixpkgs.nixlore.dev>
References: <513745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513745/commits/3e85b9bd750249468db4f773f84862246d2e8096
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/joplin-cli/package.nix        | 15 +++++++++--
 .../jo/joplin-cli/yarn-4.14-support.patch     | 26 +++++++++++++++++++
 2 files changed, 39 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/jo/joplin-cli/yarn-4.14-support.patch

diff --git a/pkgs/by-name/jo/joplin-cli/package.nix b/pkgs/by-name/jo/joplin-cli/package.nix
index 8722e160fb1e..fd2748722c5e 100644
--- a/pkgs/by-name/jo/joplin-cli/package.nix
+++ b/pkgs/by-name/jo/joplin-cli/package.nix
@@ -28,11 +28,22 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-NNtdY6ajMfcMWj/AIo+b2nhylBCqyOIwCepYx/ZNCBY=";
   };
 
+  patches = [
+    # Remove after upstream updates to Yarn 4.14
+    # https://github.com/laurent22/joplin/blob/dev/package.json#L103
+    ./yarn-4.14-support.patch
+  ];
+
   missingHashes = ./missing-hashes.json;
 
   offlineCache = yarn-berry_4.fetchYarnBerryDeps {
-    inherit (finalAttrs) src missingHashes postPatch;
-    hash = "sha256-EGP/nnz4u6I0efTQu41lgmk0tuHpiavVKHRdiSYdEUs=";
+    inherit (finalAttrs)
+      src
+      missingHashes
+      patches
+      postPatch
+      ;
+    hash = "sha256-qTDrNoOnlrceIJZ/VGAYnMozQsURbCdtAA4ZV3NQYmc=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/jo/joplin-cli/yarn-4.14-support.patch b/pkgs/by-name/jo/joplin-cli/yarn-4.14-support.patch
new file mode 100644
index 000000000000..dfcc07f08841
--- /dev/null
+++ b/pkgs/by-name/jo/joplin-cli/yarn-4.14-support.patch
@@ -0,0 +1,26 @@
+diff --git a/.yarnrc.yml b/.yarnrc.yml
+--- a/.yarnrc.yml
++++ b/.yarnrc.yml
+@@ -5,7 +5,10 @@ nodeLinker: node-modules
+ compressionLevel: mixed
+ enableGlobalCache: false
+ 
+-yarnPath: .yarn/releases/yarn-4.9.2.cjs
++approvedGitRepositories:
++  - "**"
++
++enableScripts: true
+ 
+ logFilters:
+   # Disable useless non-actionable warnings.
+diff --git a/yarn.lock b/yarn.lock
+--- a/yarn.lock
++++ b/yarn.lock
+@@ -2,6 +2,6 @@
+ # Manual changes might be lost - proceed with caution!
+ 
+ __metadata:
+-  version: 8
++  version: 9
+   cacheKey: 10
+ 
