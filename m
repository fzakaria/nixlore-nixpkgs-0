From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] etcd_3_5: scope passthru dependencies
Date: Fri, 01 Aug 2025 17:31:48 +0000
Message-ID: <430176.patch.43e2724cfdd5@nixpkgs.nixlore.dev>
In-Reply-To: <430176@nixpkgs.nixlore.dev>
References: <430176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430176/commits/43e2724cfdd5353e090394bbc5b631f55c631bae
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Remove unused rec keyword to suppress editor warnings
---
 pkgs/servers/etcd/3.5/default.nix | 9 ++++++---
 pkgs/servers/etcd/3.5/update.sh   | 2 +-
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/etcd/3.5/default.nix b/pkgs/servers/etcd/3.5/default.nix
index a27fd3c750de..f45f15028b4c 100644
--- a/pkgs/servers/etcd/3.5/default.nix
+++ b/pkgs/servers/etcd/3.5/default.nix
@@ -58,7 +58,7 @@ let
     ldflags = [ "-X go.etcd.io/etcd/api/v3/version.GitSHA=GitNotFound" ];
   };
 
-  etcdutl = buildGo123Module rec {
+  etcdutl = buildGo123Module {
     pname = "etcdutl";
 
     inherit
@@ -73,7 +73,7 @@ let
     modRoot = "./etcdutl";
   };
 
-  etcdctl = buildGo123Module rec {
+  etcdctl = buildGo123Module {
     pname = "etcdctl";
 
     inherit
@@ -94,7 +94,10 @@ symlinkJoin {
   inherit meta version;
 
   passthru = {
-    inherit etcdserver etcdutl etcdctl;
+    deps = {
+      inherit etcdserver etcdutl etcdctl;
+    };
+
     tests = {
       inherit (nixosTests) etcd etcd-cluster;
       k3s = k3s.passthru.tests.etcd;
diff --git a/pkgs/servers/etcd/3.5/update.sh b/pkgs/servers/etcd/3.5/update.sh
index 2a3d9b108707..dc428420cbc9 100755
--- a/pkgs/servers/etcd/3.5/update.sh
+++ b/pkgs/servers/etcd/3.5/update.sh
@@ -45,7 +45,7 @@ if [ ! "$OLD_VERSION" = "$LATEST_VERSION" ]; then
         setKV $PKG_KEY $EMPTY_HASH
 
         set +e
-        VENDOR_HASH=$(nurl -e "(import ${NIXPKGS_PATH}/. {}).$ETCD_PKG_NAME.passthru.$INNER_PKG.goModules")
+        VENDOR_HASH=$(nurl -e "(import ${NIXPKGS_PATH}/. {}).$ETCD_PKG_NAME.passthru.deps.$INNER_PKG.goModules")
         set -e
 
         if [ -n "${VENDOR_HASH:-}" ]; then
