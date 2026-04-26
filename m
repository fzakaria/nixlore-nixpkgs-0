From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/35] synapse-admin: fix for Yarn 4.14
Date: Sun, 26 Apr 2026 17:17:16 +0000
Message-ID: <513745.patch.6eae1f325724@nixpkgs.nixlore.dev>
In-Reply-To: <513745@nixpkgs.nixlore.dev>
References: <513745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513745/commits/6eae1f32572408b4971fab3bf69c56cdf935621c
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/synapse-admin/package.nix     |  8 +++++++-
 .../sy/synapse-admin/yarn-4.14-support.patch  | 20 +++++++++++++++++++
 2 files changed, 27 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/sy/synapse-admin/yarn-4.14-support.patch

diff --git a/pkgs/by-name/sy/synapse-admin/package.nix b/pkgs/by-name/sy/synapse-admin/package.nix
index 7b983139f945..0115d0533378 100644
--- a/pkgs/by-name/sy/synapse-admin/package.nix
+++ b/pkgs/by-name/sy/synapse-admin/package.nix
@@ -27,10 +27,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-rK1Tc1K3wx6/1J8TEw5Lb9g09gbt/1HoZdDrEFzxTQQ=";
   };
 
+  patches = [
+    # Remove after upstream updates to Yarn 4.14
+    # https://github.com/Awesome-Technologies/synapse-admin/blob/master/package.json#L13
+    ./yarn-4.14-support.patch
+  ];
+
   # we cannot use fetchYarnDeps because that doesn't support yarn 2/berry lockfiles
   yarnOfflineCache = stdenv.mkDerivation {
     pname = "yarn-deps";
-    inherit (finalAttrs) version src;
+    inherit (finalAttrs) version src patches;
 
     nativeBuildInputs = [ yarn-berry ];
 
diff --git a/pkgs/by-name/sy/synapse-admin/yarn-4.14-support.patch b/pkgs/by-name/sy/synapse-admin/yarn-4.14-support.patch
new file mode 100644
index 000000000000..7acf8fd001bc
--- /dev/null
+++ b/pkgs/by-name/sy/synapse-admin/yarn-4.14-support.patch
@@ -0,0 +1,20 @@
+diff --git a/.yarnrc.yml b/.yarnrc.yml
+--- a/.yarnrc.yml
++++ b/.yarnrc.yml
+@@ -1 +1,4 @@
+-yarnPath: .yarn/releases/yarn-4.4.1.cjs
++approvedGitRepositories:
++  - "**"
++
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
