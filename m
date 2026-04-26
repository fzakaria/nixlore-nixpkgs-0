From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/35] outline: fix for Yarn 4.14
Date: Sun, 26 Apr 2026 17:17:01 +0000
Message-ID: <513745.patch.6d9c6c463fa0@nixpkgs.nixlore.dev>
In-Reply-To: <513745@nixpkgs.nixlore.dev>
References: <513745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513745/commits/6d9c6c463fa0d32e81fe12ec832abdea87ec3177
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ou/outline/package.nix           | 10 +++++++--
 .../ou/outline/yarn-4.14-support.patch        | 22 +++++++++++++++++++
 2 files changed, 30 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ou/outline/yarn-4.14-support.patch

diff --git a/pkgs/by-name/ou/outline/package.nix b/pkgs/by-name/ou/outline/package.nix
index 592ec0065733..b7889be1b65b 100644
--- a/pkgs/by-name/ou/outline/package.nix
+++ b/pkgs/by-name/ou/outline/package.nix
@@ -20,6 +20,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-LHU3OQglvxLVemDKoDxeI7cGyuSnIUYoPV3aj/LR9XA=";
   };
 
+  patches = [
+    # Remove after upstream updates to Yarn 4.14
+    # https://github.com/outline/outline/blob/main/package.json#L398
+    ./yarn-4.14-support.patch
+  ];
+
   missingHashes = ./missing-hashes.json;
 
   nativeBuildInputs = [
@@ -29,8 +35,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   offlineCache = yarn-berry_4.fetchYarnBerryDeps {
-    inherit (finalAttrs) src missingHashes;
-    hash = "sha256-j1MGkIJGjXsoT9aOADRtdywRNI2k5hKeD3O20iUh0sA=";
+    inherit (finalAttrs) src missingHashes patches;
+    hash = "sha256-yMHpM/1hQ/86MItCu8SP82CgF/ED97l6lVHF+Cf8h+U=";
   };
 
   buildPhase = ''
diff --git a/pkgs/by-name/ou/outline/yarn-4.14-support.patch b/pkgs/by-name/ou/outline/yarn-4.14-support.patch
new file mode 100644
index 000000000000..6c50d24297b0
--- /dev/null
+++ b/pkgs/by-name/ou/outline/yarn-4.14-support.patch
@@ -0,0 +1,22 @@
+--- a/.yarnrc.yml
++++ b/.yarnrc.yml
+@@ -12,3 +12,8 @@ npmPreapprovedPackages:
+ npmAuditIgnoreAdvisories:
+   - "1113517" # GHSA-mw96-cpmx-2vgc rollup <2.80.0 path traversal (workbox-build, build-time)
+   - "1113686" # GHSA-5c6j-r48x-rmvq serialize-javascript RCE (@rollup/plugin-terser, build-time)
++
++approvedGitRepositories:
++  - "**"
++
++enableScripts: true
+--- a/yarn.lock
++++ b/yarn.lock
+@@ -2,7 +2,7 @@
+ # Manual changes might be lost - proceed with caution!
+ 
+ __metadata:
+-  version: 8
++  version: 9
+   cacheKey: 10c0
+ 
+ "@antfu/install-pkg@npm:^1.1.0":
