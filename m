From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] etcd_3_5: move to pkgs/by-name
Date: Sun, 19 Oct 2025 13:25:24 +0000
Message-ID: <453537.patch.abbae8ced32b@nixpkgs.nixlore.dev>
In-Reply-To: <453537@nixpkgs.nixlore.dev>
References: <453537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453537/commits/abbae8ced32ba0ef9bb34121defdded1a8170bd0
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etcd_3_5/package.nix | 127 +++++++++++++++++++++++++++
 pkgs/by-name/et/etcd_3_5/update.sh   |  74 ++++++++++++++++
 pkgs/servers/etcd/3_5/default.nix    | 127 ---------------------------
 pkgs/servers/etcd/3_5/update.sh      |  74 ----------------
 pkgs/top-level/all-packages.nix      |   1 -
 5 files changed, 201 insertions(+), 202 deletions(-)
 create mode 100644 pkgs/by-name/et/etcd_3_5/package.nix
 create mode 100755 pkgs/by-name/et/etcd_3_5/update.sh
 delete mode 100644 pkgs/servers/etcd/3_5/default.nix
 delete mode 100755 pkgs/servers/etcd/3_5/update.sh

diff --git a/pkgs/by-name/et/etcd_3_5/package.nix b/pkgs/by-name/et/etcd_3_5/package.nix
new file mode 100644
index 000000000000..c7a96d2af453
--- /dev/null
+++ b/pkgs/by-name/et/etcd_3_5/package.nix
@@ -0,0 +1,127 @@
+{
+  applyPatches,
+  buildGoModule,
+  fetchFromGitHub,
+  fetchpatch,
+  k3s,
+  lib,
+  nixosTests,
+  symlinkJoin,
+}:
+
+let
+  version = "3.5.22";
+  etcdSrcHash = "sha256-tS1IFMxfb8Vk9HJTAK+BGPZiVE3ls4Q2DQSerALOQCc=";
+  etcdServerVendorHash = "sha256-ul3R0c6RoCqLvlD2dfso1KwfHjsHfzQiUVJZJmz28ks=";
+  etcdUtlVendorHash = "sha256-S2pje2fTDaZwf6jnyE2YXWcs/fgqF51nxCVfEwg0Gsw=";
+  etcdCtlVendorHash = "sha256-lZ6o0oWUsc3WiCa87ynm7UAG6VxTf81a301QMSPOvW0=";
+
+  src = applyPatches {
+    src = fetchFromGitHub {
+      owner = "etcd-io";
+      repo = "etcd";
+      tag = "v${version}";
+      hash = etcdSrcHash;
+    };
+
+    patches = [
+      (fetchpatch {
+        url = "https://github.com/etcd-io/etcd/commit/31650ab0c8df43af05fc4c13b48ffee59271eec7.patch";
+        hash = "sha256-Q94HOLFx2fnb61wMQsAUT4sIBXfxXqW9YEayukQXX18=";
+      })
+    ];
+  };
+  env = {
+    CGO_ENABLED = 0;
+  };
+
+  meta = with lib; {
+    description = "Distributed reliable key-value store for the most critical data of a distributed system";
+    license = licenses.asl20;
+    homepage = "https://etcd.io/";
+    maintainers = with maintainers; [
+      dtomvan
+    ];
+    platforms = platforms.darwin ++ platforms.linux;
+  };
+
+  etcdserver = buildGoModule {
+    pname = "etcdserver";
+
+    inherit
+      env
+      meta
+      src
+      version
+      ;
+
+    __darwinAllowLocalNetworking = true;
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
+  etcdutl = buildGoModule {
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
+  etcdctl = buildGoModule {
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
diff --git a/pkgs/by-name/et/etcd_3_5/update.sh b/pkgs/by-name/et/etcd_3_5/update.sh
new file mode 100755
index 000000000000..7cc2632205fb
--- /dev/null
+++ b/pkgs/by-name/et/etcd_3_5/update.sh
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
+        sed -i "s|$1 = \".*\"|$1 = \"${2:-}\"|" "$ETCD_PATH/package.nix"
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
+        git add "$ETCD_PATH"/package.nix
+        git commit -m "$ETCD_PKG_NAME: $OLD_VERSION -> $LATEST_VERSION
+
+Release: https://github.com/etcd-io/etcd/releases/tag/$LATEST_TAG"
+    fi
+
+else
+    echo "etcd is already up-to-date at $OLD_VERSION"
+fi
diff --git a/pkgs/servers/etcd/3_5/default.nix b/pkgs/servers/etcd/3_5/default.nix
deleted file mode 100644
index c7a96d2af453..000000000000
--- a/pkgs/servers/etcd/3_5/default.nix
+++ /dev/null
@@ -1,127 +0,0 @@
-{
-  applyPatches,
-  buildGoModule,
-  fetchFromGitHub,
-  fetchpatch,
-  k3s,
-  lib,
-  nixosTests,
-  symlinkJoin,
-}:
-
-let
-  version = "3.5.22";
-  etcdSrcHash = "sha256-tS1IFMxfb8Vk9HJTAK+BGPZiVE3ls4Q2DQSerALOQCc=";
-  etcdServerVendorHash = "sha256-ul3R0c6RoCqLvlD2dfso1KwfHjsHfzQiUVJZJmz28ks=";
-  etcdUtlVendorHash = "sha256-S2pje2fTDaZwf6jnyE2YXWcs/fgqF51nxCVfEwg0Gsw=";
-  etcdCtlVendorHash = "sha256-lZ6o0oWUsc3WiCa87ynm7UAG6VxTf81a301QMSPOvW0=";
-
-  src = applyPatches {
-    src = fetchFromGitHub {
-      owner = "etcd-io";
-      repo = "etcd";
-      tag = "v${version}";
-      hash = etcdSrcHash;
-    };
-
-    patches = [
-      (fetchpatch {
-        url = "https://github.com/etcd-io/etcd/commit/31650ab0c8df43af05fc4c13b48ffee59271eec7.patch";
-        hash = "sha256-Q94HOLFx2fnb61wMQsAUT4sIBXfxXqW9YEayukQXX18=";
-      })
-    ];
-  };
-  env = {
-    CGO_ENABLED = 0;
-  };
-
-  meta = with lib; {
-    description = "Distributed reliable key-value store for the most critical data of a distributed system";
-    license = licenses.asl20;
-    homepage = "https://etcd.io/";
-    maintainers = with maintainers; [
-      dtomvan
-    ];
-    platforms = platforms.darwin ++ platforms.linux;
-  };
-
-  etcdserver = buildGoModule {
-    pname = "etcdserver";
-
-    inherit
-      env
-      meta
-      src
-      version
-      ;
-
-    __darwinAllowLocalNetworking = true;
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
-  etcdutl = buildGoModule {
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
-  etcdctl = buildGoModule {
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
diff --git a/pkgs/servers/etcd/3_5/update.sh b/pkgs/servers/etcd/3_5/update.sh
deleted file mode 100755
index dc428420cbc9..000000000000
--- a/pkgs/servers/etcd/3_5/update.sh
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1084db40b90f..3792378c18dc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9293,7 +9293,6 @@ with pkgs;
   dodgy = with python3Packages; toPythonApplication dodgy;
 
   etcd = etcd_3_5;
-  etcd_3_5 = callPackage ../servers/etcd/3_5 { };
 
   prosody = callPackage ../servers/xmpp/prosody {
     withExtraLibs = [ ];
