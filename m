From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/35] home-assistant-custom-lovelace-modules.horizon-card: fix for Yarn 4.14
Date: Sun, 26 Apr 2026 17:17:22 +0000
Message-ID: <513745.patch.50d89dd6c15f@nixpkgs.nixlore.dev>
In-Reply-To: <513745@nixpkgs.nixlore.dev>
References: <513745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513745/commits/50d89dd6c15fc9fd2d4ebd9adec9ed3cdb9b35dc
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../horizon-card/package.nix                  | 10 ++++++++--
 .../horizon-card/yarn-4.14-support.patch      | 20 +++++++++++++++++++
 2 files changed, 28 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/yarn-4.14-support.patch

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix
index 15555be3ee4b..7664dfc4f47a 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix
@@ -16,14 +16,20 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-z2cJ6BIhNnzUo9nIFxVyrPBVWSKf35fyLXK72pE8TJw=";
   };
 
+  patches = [
+    # Remove after upstream updates to Yarn 4.14
+    # https://github.com/rejuvenate/lovelace-horizon-card/blob/main/package.json#L4
+    ./yarn-4.14-support.patch
+  ];
+
   nativeBuildInputs = [
     yarn-berry
     yarn-berry.yarnBerryConfigHook
   ];
 
   offlineCache = yarn-berry.fetchYarnBerryDeps {
-    inherit (finalAttrs) src;
-    hash = "sha256-LYPHBnDRcGeXo2btx1A4/e7fr7MYg/2G5GkuG/xDG+I=";
+    inherit (finalAttrs) src patches;
+    hash = "sha256-KWbXvivHxoV4xQuY2m/wpajjIZcypeh6nuvRVnrtFM0=";
   };
 
   buildPhase = ''
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/yarn-4.14-support.patch b/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/yarn-4.14-support.patch
new file mode 100644
index 000000000000..75225db95b78
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/yarn-4.14-support.patch
@@ -0,0 +1,20 @@
+diff --git a/.yarnrc.yml b/.yarnrc.yml
+--- a/.yarnrc.yml
++++ b/.yarnrc.yml
+@@ -1,2 +1,5 @@
+ nodeLinker: node-modules
+ nmMode: hardlinks-local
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
