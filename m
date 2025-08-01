From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] etcd_3_5: use underscore for version directory name
Date: Fri, 01 Aug 2025 17:31:50 +0000
Message-ID: <430176.patch.6966a708226a@nixpkgs.nixlore.dev>
In-Reply-To: <430176@nixpkgs.nixlore.dev>
References: <430176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430176/commits/6966a708226a748caf01eb5801ad70591dcca587
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/etcd/3.5/default.nix | 113 ------------------------------
 pkgs/servers/etcd/3.5/update.sh   |  74 -------------------
 pkgs/servers/etcd/3_5/default.nix | 113 ++++++++++++++++++++++++++++++
 pkgs/servers/etcd/3_5/update.sh   |  74 +++++++++++++++++++
 pkgs/top-level/all-packages.nix   |   2 +-
 5 files changed, 188 insertions(+), 188 deletions(-)
 delete mode 100644 pkgs/servers/etcd/3.5/default.nix
 delete mode 100755 pkgs/servers/etcd/3.5/update.sh
 create mode 100644 pkgs/servers/etcd/3_5/default.nix
 create mode 100755 pkgs/servers/etcd/3_5/update.sh

diff --git a/pkgs/servers/etcd/3.5/default.nix b/pkgs/servers/etcd/3.5/default.nix
deleted file mode 100644
index 09b285a29e15..000000000000
--- a/pkgs/servers/etcd/3.5/default.nix
+++ /dev/null
@@ -1,113 +0,0 @@
-{
-  lib,
-  buildGo123Module,
-  fetchFromGitHub,
-  symlinkJoin,
-  nixosTests,
-  k3s,
-}:
-
-let
-  version = "3.5.22";
-  etcdSrcHash = "sha256-tS1IFMxfb8Vk9HJTAK+BGPZiVE3ls4Q2DQSerALOQCc=";
-  etcdServerVendorHash = "sha256-ul3R0c6RoCqLvlD2dfso1KwfHjsHfzQiUVJZJmz28ks=";
-  etcdUtlVendorHash = "sha256-S2pje2fTDaZwf6jnyE2YXWcs/fgqF51nxCVfEwg0Gsw=";
-  etcdCtlVendorHash = "sha256-lZ6o0oWUsc3WiCa87ynm7UAG6VxTf81a301QMSPOvW0=";
-
-  src = fetchFromGitHub {
-    owner = "etcd-io";
-    repo = "etcd";
-    rev = "v${version}";
-    hash = etcdSrcHash;
-  };
-
-  env = {
-    CGO_ENABLED = 0;
-  };
-
-  meta = with lib; {
-    description = "Distributed reliable key-value store for the most critical data of a distributed system";
-    license = licenses.asl20;
-    homepage = "https://etcd.io/";
-    maintainers = with maintainers; [ offline ];
-    platforms = platforms.darwin ++ platforms.linux;
-  };
-
-  etcdserver = buildGo123Module {
-    pname = "etcdserver";
-
-    inherit
-      env
-      meta
-      src
-      version
-      ;
-
-    vendorHash = etcdServerVendorHash;
-
-    modRoot = "./server";
-
-    preInstall = ''
-      mv $GOPATH/bin/{server,etcd}
-    '';
-
-    # We set the GitSHA to `GitNotFound` to match official build scripts when
-    # git is unavailable. This is to avoid doing a full Git Checkout of etcd.
-    # User facing version numbers are still available in the binary, just not
-    # the sha it was built from.
-    ldflags = [ "-X go.etcd.io/etcd/api/v3/version.GitSHA=GitNotFound" ];
-  };
-
-  etcdutl = buildGo123Module {
-    pname = "etcdutl";
-
-    inherit
-      env
-      meta
-      src
-      version
-      ;
-
-    vendorHash = etcdUtlVendorHash;
-
-    modRoot = "./etcdutl";
-  };
-
-  etcdctl = buildGo123Module {
-    pname = "etcdctl";
-
-    inherit
-      env
-      meta
-      src
-      version
-      ;
-
-    vendorHash = etcdCtlVendorHash;
-
-    modRoot = "./etcdctl";
-  };
-in
-symlinkJoin {
-  name = "etcd-${version}";
-
-  inherit meta version;
-
-  passthru = {
-    deps = {
-      inherit etcdserver etcdutl etcdctl;
-    };
-
-    tests = {
-      inherit (nixosTests) etcd etcd-cluster;
-      k3s = k3s.passthru.tests.etcd;
-    };
-    updateScript = ./update.sh;
-  };
-
-  paths = [
-    etcdserver
-    etcdutl
-    etcdctl
-  ];
-}
diff --git a/pkgs/servers/etcd/3.5/update.sh b/pkgs/servers/etcd/3.5/update.sh
deleted file mode 100755
index dc428420cbc9..000000000000
--- a/pkgs/servers/etcd/3.5/update.sh
+++ /dev/null
@@ -1,74 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnugrep gnused jq nurl
-
-set -x -eu -o pipefail
-
-MAJOR_VERSION=3
-MINOR_VERSION=5
-
-ETCD_PATH="$(dirname "$0")"
-ETCD_VERSION_MAJOR_MINOR=${MAJOR_VERSION}.${MINOR_VERSION}
-ETCD_PKG_NAME=etcd_${MAJOR_VERSION}_${MINOR_VERSION}
-NIXPKGS_PATH="$(git rev-parse --show-toplevel)"
-
-LATEST_TAG=$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} \
-    --silent https://api.github.com/repos/etcd-io/etcd/releases \
-    | jq -r 'map(select(.prerelease == false))' \
-    | jq -r 'map(.tag_name)' \
-    | grep "v${ETCD_VERSION_MAJOR_MINOR}." \
-    | sed 's|[", ]||g' \
-    | sort -rV | head -n1 )
-
-LATEST_VERSION=$(echo ${LATEST_TAG} | sed 's/^v//')
-
-OLD_VERSION="$(nix-instantiate --eval -E "with import $NIXPKGS_PATH {}; \
-    $ETCD_PKG_NAME.version or (builtins.parseDrvName $ETCD_PKG_NAME.name).version" | tr -d '"')"
-
-if [ ! "$OLD_VERSION" = "$LATEST_VERSION" ]; then
-    echo "Attempting to update etcd from $OLD_VERSION to $LATEST_VERSION"
-    ETCD_SRC_HASH=$(nix-prefetch-url --quiet --unpack https://github.com/etcd-io/etcd/archive/refs/tags/${LATEST_TAG}.tar.gz)
-    ETCD_SRC_HASH=$(nix --extra-experimental-features nix-command hash to-sri --type sha256 $ETCD_SRC_HASH)
-
-    setKV () {
-        sed -i "s|$1 = \".*\"|$1 = \"${2:-}\"|" "$ETCD_PATH/default.nix"
-    }
-
-    setKV version $LATEST_VERSION
-    setKV etcdSrcHash $ETCD_SRC_HASH
-
-    getAndSetVendorHash () {
-        local EMPTY_HASH="sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=" # Hash from lib.fakeHash
-        local VENDOR_HASH=$EMPTY_HASH
-        local PKG_KEY=$1
-        local INNER_PKG=$2
-
-        setKV $PKG_KEY $EMPTY_HASH
-
-        set +e
-        VENDOR_HASH=$(nurl -e "(import ${NIXPKGS_PATH}/. {}).$ETCD_PKG_NAME.passthru.deps.$INNER_PKG.goModules")
-        set -e
-
-        if [ -n "${VENDOR_HASH:-}" ]; then
-            setKV $PKG_KEY $VENDOR_HASH
-        else
-            echo "Update failed. $PKG_KEY is empty."
-            exit 1
-        fi
-    }
-
-    getAndSetVendorHash etcdServerVendorHash etcdserver
-    getAndSetVendorHash etcdUtlVendorHash etcdutl
-    getAndSetVendorHash etcdCtlVendorHash etcdctl
-
-    # `git` flag here is to be used by local maintainers to speed up the bump process
-    if [ $# -eq 1 ] && [ "$1" = "git" ]; then
-        git switch -c "package-$ETCD_PKG_NAME-$LATEST_VERSION"
-        git add "$ETCD_PATH"/default.nix
-        git commit -m "$ETCD_PKG_NAME: $OLD_VERSION -> $LATEST_VERSION
-
-Release: https://github.com/etcd-io/etcd/releases/tag/$LATEST_TAG"
-    fi
-
-else
-    echo "etcd is already up-to-date at $OLD_VERSION"
-fi
diff --git a/pkgs/servers/etcd/3_5/default.nix b/pkgs/servers/etcd/3_5/default.nix
new file mode 100644
index 000000000000..09b285a29e15
--- /dev/null
+++ b/pkgs/servers/etcd/3_5/default.nix
@@ -0,0 +1,113 @@
+{
+  lib,
+  buildGo123Module,
+  fetchFromGitHub,
+  symlinkJoin,
+  nixosTests,
+  k3s,
+}:
+
+let
+  version = "3.5.22";
+  etcdSrcHash = "sha256-tS1IFMxfb8Vk9HJTAK+BGPZiVE3ls4Q2DQSerALOQCc=";
+  etcdServerVendorHash = "sha256-ul3R0c6RoCqLvlD2dfso1KwfHjsHfzQiUVJZJmz28ks=";
+  etcdUtlVendorHash = "sha256-S2pje2fTDaZwf6jnyE2YXWcs/fgqF51nxCVfEwg0Gsw=";
+  etcdCtlVendorHash = "sha256-lZ6o0oWUsc3WiCa87ynm7UAG6VxTf81a301QMSPOvW0=";
+
+  src = fetchFromGitHub {
+    owner = "etcd-io";
+    repo = "etcd";
+    rev = "v${version}";
+    hash = etcdSrcHash;
+  };
+
+  env = {
+    CGO_ENABLED = 0;
+  };
+
+  meta = with lib; {
+    description = "Distributed reliable key-value store for the most critical data of a distributed system";
+    license = licenses.asl20;
+    homepage = "https://etcd.io/";
+    maintainers = with maintainers; [ offline ];
+    platforms = platforms.darwin ++ platforms.linux;
+  };
+
+  etcdserver = buildGo123Module {
+    pname = "etcdserver";
+
+    inherit
+      env
+      meta
+      src
+      version
+      ;
+
+    vendorHash = etcdServerVendorHash;
+
+    modRoot = "./server";
+
+    preInstall = ''
+      mv $GOPATH/bin/{server,etcd}
+    '';
+
+    # We set the GitSHA to `GitNotFound` to match official build scripts when
+    # git is unavailable. This is to avoid doing a full Git Checkout of etcd.
+    # User facing version numbers are still available in the binary, just not
+    # the sha it was built from.
+    ldflags = [ "-X go.etcd.io/etcd/api/v3/version.GitSHA=GitNotFound" ];
+  };
+
+  etcdutl = buildGo123Module {
+    pname = "etcdutl";
+
+    inherit
+      env
+      meta
+      src
+      version
+      ;
+
+    vendorHash = etcdUtlVendorHash;
+
+    modRoot = "./etcdutl";
+  };
+
+  etcdctl = buildGo123Module {
+    pname = "etcdctl";
+
+    inherit
+      env
+      meta
+      src
+      version
+      ;
+
+    vendorHash = etcdCtlVendorHash;
+
+    modRoot = "./etcdctl";
+  };
+in
+symlinkJoin {
+  name = "etcd-${version}";
+
+  inherit meta version;
+
+  passthru = {
+    deps = {
+      inherit etcdserver etcdutl etcdctl;
+    };
+
+    tests = {
+      inherit (nixosTests) etcd etcd-cluster;
+      k3s = k3s.passthru.tests.etcd;
+    };
+    updateScript = ./update.sh;
+  };
+
+  paths = [
+    etcdserver
+    etcdutl
+    etcdctl
+  ];
+}
diff --git a/pkgs/servers/etcd/3_5/update.sh b/pkgs/servers/etcd/3_5/update.sh
new file mode 100755
index 000000000000..dc428420cbc9
--- /dev/null
+++ b/pkgs/servers/etcd/3_5/update.sh
@@ -0,0 +1,74 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnugrep gnused jq nurl
+
+set -x -eu -o pipefail
+
+MAJOR_VERSION=3
+MINOR_VERSION=5
+
+ETCD_PATH="$(dirname "$0")"
+ETCD_VERSION_MAJOR_MINOR=${MAJOR_VERSION}.${MINOR_VERSION}
+ETCD_PKG_NAME=etcd_${MAJOR_VERSION}_${MINOR_VERSION}
+NIXPKGS_PATH="$(git rev-parse --show-toplevel)"
+
+LATEST_TAG=$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} \
+    --silent https://api.github.com/repos/etcd-io/etcd/releases \
+    | jq -r 'map(select(.prerelease == false))' \
+    | jq -r 'map(.tag_name)' \
+    | grep "v${ETCD_VERSION_MAJOR_MINOR}." \
+    | sed 's|[", ]||g' \
+    | sort -rV | head -n1 )
+
+LATEST_VERSION=$(echo ${LATEST_TAG} | sed 's/^v//')
+
+OLD_VERSION="$(nix-instantiate --eval -E "with import $NIXPKGS_PATH {}; \
+    $ETCD_PKG_NAME.version or (builtins.parseDrvName $ETCD_PKG_NAME.name).version" | tr -d '"')"
+
+if [ ! "$OLD_VERSION" = "$LATEST_VERSION" ]; then
+    echo "Attempting to update etcd from $OLD_VERSION to $LATEST_VERSION"
+    ETCD_SRC_HASH=$(nix-prefetch-url --quiet --unpack https://github.com/etcd-io/etcd/archive/refs/tags/${LATEST_TAG}.tar.gz)
+    ETCD_SRC_HASH=$(nix --extra-experimental-features nix-command hash to-sri --type sha256 $ETCD_SRC_HASH)
+
+    setKV () {
+        sed -i "s|$1 = \".*\"|$1 = \"${2:-}\"|" "$ETCD_PATH/default.nix"
+    }
+
+    setKV version $LATEST_VERSION
+    setKV etcdSrcHash $ETCD_SRC_HASH
+
+    getAndSetVendorHash () {
+        local EMPTY_HASH="sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=" # Hash from lib.fakeHash
+        local VENDOR_HASH=$EMPTY_HASH
+        local PKG_KEY=$1
+        local INNER_PKG=$2
+
+        setKV $PKG_KEY $EMPTY_HASH
+
+        set +e
+        VENDOR_HASH=$(nurl -e "(import ${NIXPKGS_PATH}/. {}).$ETCD_PKG_NAME.passthru.deps.$INNER_PKG.goModules")
+        set -e
+
+        if [ -n "${VENDOR_HASH:-}" ]; then
+            setKV $PKG_KEY $VENDOR_HASH
+        else
+            echo "Update failed. $PKG_KEY is empty."
+            exit 1
+        fi
+    }
+
+    getAndSetVendorHash etcdServerVendorHash etcdserver
+    getAndSetVendorHash etcdUtlVendorHash etcdutl
+    getAndSetVendorHash etcdCtlVendorHash etcdctl
+
+    # `git` flag here is to be used by local maintainers to speed up the bump process
+    if [ $# -eq 1 ] && [ "$1" = "git" ]; then
+        git switch -c "package-$ETCD_PKG_NAME-$LATEST_VERSION"
+        git add "$ETCD_PATH"/default.nix
+        git commit -m "$ETCD_PKG_NAME: $OLD_VERSION -> $LATEST_VERSION
+
+Release: https://github.com/etcd-io/etcd/releases/tag/$LATEST_TAG"
+    fi
+
+else
+    echo "etcd is already up-to-date at $OLD_VERSION"
+fi
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15b7b79653f4..1b017c8e5e7d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10137,7 +10137,7 @@ with pkgs;
 
   etcd = etcd_3_5;
   etcd_3_4 = callPackage ../servers/etcd/3.4.nix { };
-  etcd_3_5 = callPackage ../servers/etcd/3.5 { };
+  etcd_3_5 = callPackage ../servers/etcd/3_5 { };
 
   prosody = callPackage ../servers/xmpp/prosody {
     withExtraLibs = [ ];
