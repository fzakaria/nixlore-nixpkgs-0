From: "Dominique Martinet" <asmadeus@codewreck.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cryptpad: restore install-onlyoffice.sh
Date: Mon, 10 Nov 2025 09:56:25 +0000
Message-ID: <460298.patch.cb36793826af@nixpkgs.nixlore.dev>
In-Reply-To: <460298@nixpkgs.nixlore.dev>
References: <460298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460298/commits/cb36793826af234a66a10a2436042b74c87dcb94
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix script --check mode and use it
---
 ...ce.sh-fix-check-for-new-install_vers.patch | 50 +++++++++++++++++++
 pkgs/by-name/cr/cryptpad/package.nix          | 11 ++--
 2 files changed, 58 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/cr/cryptpad/0001-install-onlyoffice.sh-fix-check-for-new-install_vers.patch

diff --git a/pkgs/by-name/cr/cryptpad/0001-install-onlyoffice.sh-fix-check-for-new-install_vers.patch b/pkgs/by-name/cr/cryptpad/0001-install-onlyoffice.sh-fix-check-for-new-install_vers.patch
new file mode 100644
index 000000000000..324970ae26a7
--- /dev/null
+++ b/pkgs/by-name/cr/cryptpad/0001-install-onlyoffice.sh-fix-check-for-new-install_vers.patch
@@ -0,0 +1,50 @@
+From 711aa33dbc75c68ce2184d7c9ed522c0b0358cc6 Mon Sep 17 00:00:00 2001
+From: Dominique Martinet <asmadeus@codewreck.org>
+Date: Sat, 8 Nov 2025 07:09:39 +0900
+Subject: [PATCH] install-onlyoffice.sh: fix --check for new install_version
+ function
+
+---
+ install-onlyoffice.sh | 20 +++++++++++++++-----
+ 1 file changed, 15 insertions(+), 5 deletions(-)
+
+diff --git a/install-onlyoffice.sh b/install-onlyoffice.sh
+index 757be5437a74..c26d98d73b48 100755
+--- a/install-onlyoffice.sh
++++ b/install-onlyoffice.sh
+@@ -271,17 +271,27 @@ install_old_version() {
+ }
+ 
+ install_version() {
+-    ensure_command_available curl
+-    ensure_command_available sha512sum
+-    ensure_command_available unzip
+-
+     local DIR=$1
+     local VERSION=$2
+     local HASH=$3
+     local FULL_DIR=$OO_DIR/$DIR
+     local LAST_DIR=$(pwd)
+ 
+-    if [ ! -e "$FULL_DIR"/.version ] || [ "$(cat "$FULL_DIR"/.version)" != "$VERSION" ]; then
++    local ACTUAL_VERSION="not installed"
++    if [ -e "$FULL_DIR"/.version ]; then
++        ACTUAL_VERSION="$(cat "$FULL_DIR"/.version)"
++    fi
++
++    if [ "$ACTUAL_VERSION" != "$VERSION" ]; then
++        if [ ${CHECK+x} ]; then
++            echo "Wrong version in $FULL_DIR. Expected: $VERSION. Found: $ACTUAL_VERSION"
++            exit 1
++        fi
++
++        ensure_command_available sha512sum
++        ensure_command_available curl
++        ensure_command_available unzip
++
+         rm -rf "$FULL_DIR"
+         mkdir -p "$FULL_DIR"
+ 
+-- 
+2.51.1
+
diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
index 5d79f7b01a20..1a9f6ea7d5bb 100644
--- a/pkgs/by-name/cr/cryptpad/package.nix
+++ b/pkgs/by-name/cr/cryptpad/package.nix
@@ -143,6 +143,9 @@ buildNpmPackage {
     # fix httpSafePort setting
     # https://github.com/cryptpad/cryptpad/pull/1571
     ./0001-env.js-fix-httpSafePort-handling.patch
+    # fix install-onlyyofice.sh check
+    # https://github.com/cryptpad/cryptpad/pull/2097
+    ./0001-install-onlyoffice.sh-fix-check-for-new-install_vers.patch
   ];
 
   # cryptpad build tries to write in cache dir
@@ -179,9 +182,11 @@ buildNpmPackage {
     # verify that we've installed the correct versions of the various
     # OnlyOffice components.
 
-    # TODO: Patch the new install method to only verify versions;
-    # patchShebangs --build $out_cryptpad/install-onlyoffice.sh
-    # $out_cryptpad/install-onlyoffice.sh --accept-license --check --rdfind
+    patchShebangs --build $out_cryptpad/install-onlyoffice.sh
+    mkdir -p $out_cryptpad/onlyoffice-conf
+    # Need to set this to verify older versions - next commit will optimize
+    echo oldest_needed_version=v1 > $out_cryptpad/onlyoffice-conf/onlyoffice.properties
+    $out_cryptpad/install-onlyoffice.sh --accept-license --check --rdfind
 
     # cryptpad assumes it runs in the source directory and also outputs
     # its state files there, which is not exactly great for us.
