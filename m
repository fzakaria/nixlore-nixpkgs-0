From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cryptpad: 2025.9.0 -> 2026.10.1
Date: Sun, 29 Nov 2026 03:19:50 +0000
Message-ID: <594859.patch.fd56bf1b8b02@nixpkgs.nixlore.dev>
In-Reply-To: <594859@nixpkgs.nixlore.dev>
References: <594859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594859/commits/fd56bf1b8b02f4178d7a168c057f8b64f7a4c82b
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...001-env.js-fix-httpSafePort-handling.patch | 56 -------------------
 ...ce.sh-fix-check-for-new-install_vers.patch | 50 -----------------
 pkgs/by-name/cr/cryptpad/package.nix          | 34 +++++------
 3 files changed, 15 insertions(+), 125 deletions(-)
 delete mode 100644 pkgs/by-name/cr/cryptpad/0001-env.js-fix-httpSafePort-handling.patch
 delete mode 100644 pkgs/by-name/cr/cryptpad/0001-install-onlyoffice.sh-fix-check-for-new-install_vers.patch

diff --git a/pkgs/by-name/cr/cryptpad/0001-env.js-fix-httpSafePort-handling.patch b/pkgs/by-name/cr/cryptpad/0001-env.js-fix-httpSafePort-handling.patch
deleted file mode 100644
index 838ee033871f..000000000000
--- a/pkgs/by-name/cr/cryptpad/0001-env.js-fix-httpSafePort-handling.patch
+++ /dev/null
@@ -1,56 +0,0 @@
-From 4bf0be64fe51a9c9fd9e410ada15251378b743bf Mon Sep 17 00:00:00 2001
-From: Dominique Martinet <asmadeus@codewreck.org>
-Date: Sat, 26 Aug 2023 09:28:59 +0900
-Subject: [PATCH] env.js: fix httpSafePort handling
-
-It has been clarified that this is only a dev option that should not be
-used in production, but setting the value in config was still ignored,
-so fix the init code to consider the config value and make it clear that
-this port is not bound if safeOrigin is set.
----
- config/config.example.js | 3 ++-
- lib/env.js               | 5 +++--
- 2 files changed, 5 insertions(+), 3 deletions(-)
-
-diff --git a/config/config.example.js b/config/config.example.js
-index 7c8184c6c2f6..77263643c354 100644
---- a/config/config.example.js
-+++ b/config/config.example.js
-@@ -89,8 +89,9 @@ module.exports = {
- 
- /*  httpSafePort purpose is to emulate another origin for the sandbox when
-  *  you don't have two domains at hand (i.e. when httpSafeOrigin not defined).
-- *  It is meant to be used only in case where you are working on a local 
-+ *  It is meant to be used only in case where you are working on a local
-  *  development instance. The default value is your httpPort + 1.
-+ *  Setting this to 0 or setting httpSafeOrigin disables this listener.
-  *
-  */
-     //httpSafePort: 3001,
-diff --git a/lib/env.js b/lib/env.js
-index d3748750f21e..f0660cba3e11 100644
---- a/lib/env.js
-+++ b/lib/env.js
-@@ -74,8 +74,9 @@ module.exports.create = function (config) {
- 
-     if (typeof(config.httpSafeOrigin) !== 'string') {
-         NO_SANDBOX = true;
--        if (typeof(config.httpSafePort) !== 'number') { httpSafePort = httpPort + 1; }
-         httpSafeOrigin = deriveSandboxOrigin(httpUnsafeOrigin, httpSafePort);
-+        // only set if httpSafeOrigin isn't set.
-+        httpSafePort = isValidPort(config.httpSafePort) ? config.httpSafePort : (httpPort + 1);
-     } else {
-         httpSafeOrigin = canonicalizeOrigin(config.httpSafeOrigin);
-     }
-@@ -115,7 +116,7 @@ module.exports.create = function (config) {
-         permittedEmbedders: typeof(permittedEmbedders) === 'string' && permittedEmbedders? permittedEmbedders: httpSafeOrigin,
- 
-         removeDonateButton: config.removeDonateButton,
--        httpPort: isValidPort(config.httpPort)? config.httpPort: 3000,
-+        httpPort: httpPort,
-         httpAddress: typeof(config.httpAddress) === 'string'? config.httpAddress: 'localhost',
-         websocketPath: config.externalWebsocketURL,
-         logIP: config.logIP,
--- 
-2.45.2
-
diff --git a/pkgs/by-name/cr/cryptpad/0001-install-onlyoffice.sh-fix-check-for-new-install_vers.patch b/pkgs/by-name/cr/cryptpad/0001-install-onlyoffice.sh-fix-check-for-new-install_vers.patch
deleted file mode 100644
index 324970ae26a7..000000000000
--- a/pkgs/by-name/cr/cryptpad/0001-install-onlyoffice.sh-fix-check-for-new-install_vers.patch
+++ /dev/null
@@ -1,50 +0,0 @@
-From 711aa33dbc75c68ce2184d7c9ed522c0b0358cc6 Mon Sep 17 00:00:00 2001
-From: Dominique Martinet <asmadeus@codewreck.org>
-Date: Sat, 8 Nov 2025 07:09:39 +0900
-Subject: [PATCH] install-onlyoffice.sh: fix --check for new install_version
- function
-
----
- install-onlyoffice.sh | 20 +++++++++++++++-----
- 1 file changed, 15 insertions(+), 5 deletions(-)
-
-diff --git a/install-onlyoffice.sh b/install-onlyoffice.sh
-index 757be5437a74..c26d98d73b48 100755
---- a/install-onlyoffice.sh
-+++ b/install-onlyoffice.sh
-@@ -271,17 +271,27 @@ install_old_version() {
- }
- 
- install_version() {
--    ensure_command_available curl
--    ensure_command_available sha512sum
--    ensure_command_available unzip
--
-     local DIR=$1
-     local VERSION=$2
-     local HASH=$3
-     local FULL_DIR=$OO_DIR/$DIR
-     local LAST_DIR=$(pwd)
- 
--    if [ ! -e "$FULL_DIR"/.version ] || [ "$(cat "$FULL_DIR"/.version)" != "$VERSION" ]; then
-+    local ACTUAL_VERSION="not installed"
-+    if [ -e "$FULL_DIR"/.version ]; then
-+        ACTUAL_VERSION="$(cat "$FULL_DIR"/.version)"
-+    fi
-+
-+    if [ "$ACTUAL_VERSION" != "$VERSION" ]; then
-+        if [ ${CHECK+x} ]; then
-+            echo "Wrong version in $FULL_DIR. Expected: $VERSION. Found: $ACTUAL_VERSION"
-+            exit 1
-+        fi
-+
-+        ensure_command_available sha512sum
-+        ensure_command_available curl
-+        ensure_command_available unzip
-+
-         rm -rf "$FULL_DIR"
-         mkdir -p "$FULL_DIR"
- 
--- 
-2.51.1
-
diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
index 6a7576478dd7..5541bfd7ceaa 100644
--- a/pkgs/by-name/cr/cryptpad/package.nix
+++ b/pkgs/by-name/cr/cryptpad/package.nix
@@ -26,8 +26,8 @@
 }:
 
 let
-  version = "2025.9.0";
-  # nix version of install-onlyoffice.sh
+  version = "2026.10.1";
+  # nix version of install-office.sh
   # a later version could rebuild from sdkjs/web-apps as per
   # https://github.com/cryptpad/onlyoffice-builds/blob/main/build.sh
   onlyoffice_fetch =
@@ -123,12 +123,17 @@ let
       version = "v8.3.3.23+5";
       hash = "sha256-+53jzvmGltD1yjXAimLl8zL1V4YDc1qF1PUFSeyiUm8=";
     }
+    {
+      subdir = "v9";
+      version = "v9.3.2+3";
+      hash = "sha256-aG5lJ7dyUIZBF+fCSZES7vMZWN9XN8bhs/Ob+Yqcuzo=";
+    }
   ];
 
-  x2t_version = "v7.3+1";
+  x2t_version = "v9.3.2+3";
   x2t = fetchurl {
     url = "https://github.com/cryptpad/onlyoffice-x2t-wasm/releases/download/${x2t_version}/x2t.zip";
-    hash = "sha256-hrbxrI8RC1pBatGZ76TAiVfUbZid7+eRuXk6lmz7OgQ=";
+    hash = "sha256-n+4xtglk2BRTlr8fuZLzjqO/CZocZOlJ+kl2xcT90pA=";
   };
   x2t_install = ''
     echo "Installing x2t"
@@ -146,14 +151,14 @@ buildNpmPackage {
     owner = "cryptpad";
     repo = "cryptpad";
     tag = version;
-    hash = "sha256-C5vj8vgSzR81NJhCSlY9sEoSAQs3ckeoCrChrSTTIso=";
+    hash = "sha256-cNBIPVbLpwsjlUcQduENUQOn6bf13UZfeGBlUvNyr2w=";
     # case-insensitive file results in different hash on darwin, delete to avoid collision
     postFetch = ''
       find $out -iname "funding.json" -delete
     '';
   };
 
-  npmDepsHash = "sha256-d/2JKGdC/tgDOo4Qr/0g83lh5gW6Varr0vkZUZe+WTA=";
+  npmDepsHash = "sha256-722S1I6uKPbeMVNwF2puSJxfCKqqp+sSQfvyIUfZVIM=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
@@ -162,15 +167,6 @@ buildNpmPackage {
     bash
   ];
 
-  patches = [
-    # fix httpSafePort setting
-    # https://github.com/cryptpad/cryptpad/pull/1571
-    ./0001-env.js-fix-httpSafePort-handling.patch
-    # fix install-onlyyofice.sh check
-    # https://github.com/cryptpad/cryptpad/pull/2097
-    ./0001-install-onlyoffice.sh-fix-check-for-new-install_vers.patch
-  ];
-
   # cryptpad build tries to write in cache dir
   makeCacheWritable = true;
 
@@ -197,19 +193,19 @@ buildNpmPackage {
       ln -Tfs "../../node_modules/$d" "$out_cryptpad/www/components/$d"
     done
 
-    # install OnlyOffice (install-onlyoffice.sh without network)
+    # install OnlyOffice (install-office.sh without network)
     mkdir -p "$out_cryptpad/www/common/onlyoffice/dist"
     ${lib.concatMapStringsSep "\n" onlyoffice_install onlyoffice_versions}
     ${x2t_install}
-    # Run upstream's `install-onlyoffice.sh` script in `--check` mode to
+    # Run upstream's `install-office.sh` script in `--check` mode to
     # verify that we've installed the correct versions of the various
     # OnlyOffice components.
 
-    patchShebangs --build $out_cryptpad/install-onlyoffice.sh
+    patchShebangs --build $out_cryptpad/install-office.sh
     mkdir -p $out_cryptpad/onlyoffice-conf
     # Need to set this before running the check script
     echo oldest_needed_version=${oldest_needed_version} > $out_cryptpad/onlyoffice-conf/onlyoffice.properties
-    $out_cryptpad/install-onlyoffice.sh --accept-license --check --rdfind
+    $out_cryptpad/install-office.sh --accept-license --check --rdfind
 
     # cryptpad assumes it runs in the source directory and also outputs
     # its state files there, which is not exactly great for us.
