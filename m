From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] rsync: migrate to by-name
Date: Sun, 31 May 2026 13:58:50 +0000
Message-ID: <526371.patch.94aa1c85e90b@nixpkgs.nixlore.dev>
In-Reply-To: <526371@nixpkgs.nixlore.dev>
References: <526371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526371/commits/94aa1c85e90bc1fe0f70ff8be3e7f678d3526902
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit c99417ee25b457d6acb1bd6435a61f457aadd55a)
---
 .../networking/sync/rsync/default.nix         | 102 -----------------
 .../rsync/fix-tests-in-darwin-sandbox.patch   |  56 ---------
 .../rsync/fix-tests-in-darwin-sandbox.patch   |  56 +++++++++
 pkgs/by-name/rs/rsync/package.nix             | 108 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 5 files changed, 164 insertions(+), 160 deletions(-)
 delete mode 100644 pkgs/applications/networking/sync/rsync/default.nix
 delete mode 100644 pkgs/applications/networking/sync/rsync/fix-tests-in-darwin-sandbox.patch
 create mode 100644 pkgs/by-name/rs/rsync/fix-tests-in-darwin-sandbox.patch
 create mode 100644 pkgs/by-name/rs/rsync/package.nix

diff --git a/pkgs/applications/networking/sync/rsync/default.nix b/pkgs/applications/networking/sync/rsync/default.nix
deleted file mode 100644
index ddfb056d101c..000000000000
--- a/pkgs/applications/networking/sync/rsync/default.nix
+++ /dev/null
@@ -1,102 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchpatch,
-  fetchurl,
-  updateAutotoolsGnuConfigScriptsHook,
-  perl,
-  libiconv,
-  zlib,
-  popt,
-  enableACLs ? lib.meta.availableOn stdenv.hostPlatform acl,
-  acl,
-  enableLZ4 ? true,
-  lz4,
-  enableOpenSSL ? true,
-  openssl,
-  enableXXHash ? true,
-  xxhash,
-  enableZstd ? true,
-  zstd,
-  nixosTests,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "rsync";
-  version = "3.4.1";
-
-  src = fetchurl {
-    # signed with key 9FEF 112D CE19 A0DC 7E88  2CB8 1BB2 4997 A853 5F6F
-    url = "mirror://samba/rsync/src/rsync-${version}.tar.gz";
-    hash = "sha256-KSS8s6Hti1UfwQH3QLnw/gogKxFQJ2R89phQ1l/YjFI=";
-  };
-
-  patches = [
-    # See: <https://github.com/RsyncProject/rsync/pull/790>
-    ./fix-tests-in-darwin-sandbox.patch
-    # fix compilation with gcc15
-    (fetchpatch {
-      url = "https://github.com/RsyncProject/rsync/commit/a4b926dcdce96b0f2cc0dc7744e95747b233500a.patch";
-      hash = "sha256-UiEQJ+p2gtIDYNJqnxx4qKgItKIZzCpkHnvsgoxBmSE=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    updateAutotoolsGnuConfigScriptsHook
-    perl
-  ];
-
-  buildInputs = [
-    libiconv
-    zlib
-    popt
-  ]
-  ++ lib.optional enableACLs acl
-  ++ lib.optional enableZstd zstd
-  ++ lib.optional enableLZ4 lz4
-  ++ lib.optional enableOpenSSL openssl
-  ++ lib.optional enableXXHash xxhash;
-
-  configureFlags = [
-    (lib.enableFeature enableLZ4 "lz4")
-    (lib.enableFeature enableOpenSSL "openssl")
-    (lib.enableFeature enableXXHash "xxhash")
-    (lib.enableFeature enableZstd "zstd")
-    # Feature detection does a runtime check which varies according to ipv6
-    # availability, so force it on to make reproducible, see #360152.
-    (lib.enableFeature true "ipv6")
-    "--with-nobody-group=nogroup"
-
-    # disable the included zlib explicitly as it otherwise still compiles and
-    # links them even.
-    "--with-included-zlib=no"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isMusl && stdenv.hostPlatform.isx86_64) [
-    # fix `multiversioning needs 'ifunc' which is not supported on this target` error
-    "--disable-roll-simd"
-  ];
-
-  enableParallelBuilding = true;
-
-  passthru.tests = { inherit (nixosTests) rsyncd; };
-
-  doCheck = true;
-
-  __darwinAllowLocalNetworking = true;
-
-  meta = {
-    description = "Fast incremental file transfer utility";
-    homepage = "https://rsync.samba.org/";
-    license = lib.licenses.gpl3Plus;
-    mainProgram = "rsync";
-    maintainers = [
-    ];
-    teams = [ lib.teams.security-review ];
-    platforms = lib.platforms.unix;
-    identifiers.cpeParts = {
-      vendor = "samba";
-      inherit version;
-      update = "-";
-    };
-  };
-}
diff --git a/pkgs/applications/networking/sync/rsync/fix-tests-in-darwin-sandbox.patch b/pkgs/applications/networking/sync/rsync/fix-tests-in-darwin-sandbox.patch
deleted file mode 100644
index d9209a97c1ed..000000000000
--- a/pkgs/applications/networking/sync/rsync/fix-tests-in-darwin-sandbox.patch
+++ /dev/null
@@ -1,56 +0,0 @@
-From 9b104ed9859f17b6ed4c4ad01806c75a0c197dd7 Mon Sep 17 00:00:00 2001
-From: Emily <hello@emily.moe>
-Date: Tue, 5 Aug 2025 15:55:24 +0100
-Subject: [PATCH] Allow `ls(1)` to fail in test setup
-
-This can happen when the tests are unable to `stat(2)` some files in
-`/etc`, `/bin`, or `/`, due to Unix permissions or other sandboxing. We
-still guard against serious errors, which use exit code 2.
----
- testsuite/longdir.test | 4 ++--
- testsuite/rsync.fns    | 8 ++++----
- 2 files changed, 6 insertions(+), 6 deletions(-)
-
-diff --git a/testsuite/longdir.test b/testsuite/longdir.test
-index 8d66bb5f..26747292 100644
---- a/testsuite/longdir.test
-+++ b/testsuite/longdir.test
-@@ -16,9 +16,9 @@ makepath "$longdir" || test_skipped "unable to create long directory"
- touch "$longdir/1" || test_skipped "unable to create files in long directory"
- date > "$longdir/1"
- if [ -r /etc ]; then
--    ls -la /etc >"$longdir/2"
-+    ls -la /etc >"$longdir/2" || [ $? -eq 1 ]
- else
--    ls -la / >"$longdir/2"
-+    ls -la / >"$longdir/2" || [ $? -eq 1 ]
- fi
- checkit "$RSYNC --delete -avH '$fromdir/' '$todir'" "$fromdir/" "$todir"
- 
-diff --git a/testsuite/rsync.fns b/testsuite/rsync.fns
-index 2ab97b69..f7da363f 100644
---- a/testsuite/rsync.fns
-+++ b/testsuite/rsync.fns
-@@ -195,15 +195,15 @@ hands_setup() {
-     echo some data > "$fromdir/dir/subdir/foobar.baz"
-     mkdir "$fromdir/dir/subdir/subsubdir"
-     if [ -r /etc ]; then
--	ls -ltr /etc > "$fromdir/dir/subdir/subsubdir/etc-ltr-list"
-+	ls -ltr /etc > "$fromdir/dir/subdir/subsubdir/etc-ltr-list" || [ $? -eq 1 ]
-     else
--	ls -ltr / > "$fromdir/dir/subdir/subsubdir/etc-ltr-list"
-+	ls -ltr / > "$fromdir/dir/subdir/subsubdir/etc-ltr-list" || [ $? -eq 1 ]
-     fi
-     mkdir "$fromdir/dir/subdir/subsubdir2"
-     if [ -r /bin ]; then
--	ls -lt /bin > "$fromdir/dir/subdir/subsubdir2/bin-lt-list"
-+	ls -lt /bin > "$fromdir/dir/subdir/subsubdir2/bin-lt-list" || [ $? -eq 1 ]
-     else
--	ls -lt / > "$fromdir/dir/subdir/subsubdir2/bin-lt-list"
-+	ls -lt / > "$fromdir/dir/subdir/subsubdir2/bin-lt-list" || [ $? -eq 1 ]
-     fi
- 
- #      echo testing head:
--- 
-2.50.1
-
diff --git a/pkgs/by-name/rs/rsync/fix-tests-in-darwin-sandbox.patch b/pkgs/by-name/rs/rsync/fix-tests-in-darwin-sandbox.patch
new file mode 100644
index 000000000000..d9209a97c1ed
--- /dev/null
+++ b/pkgs/by-name/rs/rsync/fix-tests-in-darwin-sandbox.patch
@@ -0,0 +1,56 @@
+From 9b104ed9859f17b6ed4c4ad01806c75a0c197dd7 Mon Sep 17 00:00:00 2001
+From: Emily <hello@emily.moe>
+Date: Tue, 5 Aug 2025 15:55:24 +0100
+Subject: [PATCH] Allow `ls(1)` to fail in test setup
+
+This can happen when the tests are unable to `stat(2)` some files in
+`/etc`, `/bin`, or `/`, due to Unix permissions or other sandboxing. We
+still guard against serious errors, which use exit code 2.
+---
+ testsuite/longdir.test | 4 ++--
+ testsuite/rsync.fns    | 8 ++++----
+ 2 files changed, 6 insertions(+), 6 deletions(-)
+
+diff --git a/testsuite/longdir.test b/testsuite/longdir.test
+index 8d66bb5f..26747292 100644
+--- a/testsuite/longdir.test
++++ b/testsuite/longdir.test
+@@ -16,9 +16,9 @@ makepath "$longdir" || test_skipped "unable to create long directory"
+ touch "$longdir/1" || test_skipped "unable to create files in long directory"
+ date > "$longdir/1"
+ if [ -r /etc ]; then
+-    ls -la /etc >"$longdir/2"
++    ls -la /etc >"$longdir/2" || [ $? -eq 1 ]
+ else
+-    ls -la / >"$longdir/2"
++    ls -la / >"$longdir/2" || [ $? -eq 1 ]
+ fi
+ checkit "$RSYNC --delete -avH '$fromdir/' '$todir'" "$fromdir/" "$todir"
+ 
+diff --git a/testsuite/rsync.fns b/testsuite/rsync.fns
+index 2ab97b69..f7da363f 100644
+--- a/testsuite/rsync.fns
++++ b/testsuite/rsync.fns
+@@ -195,15 +195,15 @@ hands_setup() {
+     echo some data > "$fromdir/dir/subdir/foobar.baz"
+     mkdir "$fromdir/dir/subdir/subsubdir"
+     if [ -r /etc ]; then
+-	ls -ltr /etc > "$fromdir/dir/subdir/subsubdir/etc-ltr-list"
++	ls -ltr /etc > "$fromdir/dir/subdir/subsubdir/etc-ltr-list" || [ $? -eq 1 ]
+     else
+-	ls -ltr / > "$fromdir/dir/subdir/subsubdir/etc-ltr-list"
++	ls -ltr / > "$fromdir/dir/subdir/subsubdir/etc-ltr-list" || [ $? -eq 1 ]
+     fi
+     mkdir "$fromdir/dir/subdir/subsubdir2"
+     if [ -r /bin ]; then
+-	ls -lt /bin > "$fromdir/dir/subdir/subsubdir2/bin-lt-list"
++	ls -lt /bin > "$fromdir/dir/subdir/subsubdir2/bin-lt-list" || [ $? -eq 1 ]
+     else
+-	ls -lt / > "$fromdir/dir/subdir/subsubdir2/bin-lt-list"
++	ls -lt / > "$fromdir/dir/subdir/subsubdir2/bin-lt-list" || [ $? -eq 1 ]
+     fi
+ 
+ #      echo testing head:
+-- 
+2.50.1
+
diff --git a/pkgs/by-name/rs/rsync/package.nix b/pkgs/by-name/rs/rsync/package.nix
new file mode 100644
index 000000000000..90380b486916
--- /dev/null
+++ b/pkgs/by-name/rs/rsync/package.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  stdenv,
+  fetchpatch,
+  fetchurl,
+
+  updateAutotoolsGnuConfigScriptsHook,
+  perl,
+
+  libiconv,
+  zlib,
+  popt,
+
+  config,
+
+  enableACLs ? config.rsync.enableACLs or (lib.meta.availableOn stdenv.hostPlatform acl),
+  acl,
+  enableLZ4 ? config.rsync.enableLZ4 or true,
+  lz4,
+  enableOpenSSL ? config.rsync.enableOpenSSL or true,
+  openssl,
+  enableXXHash ? config.rsync.enableXXHash or true,
+  xxhash,
+  enableZstd ? config.rsync.enableZstd or true,
+  zstd,
+
+  nixosTests,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rsync";
+  version = "3.4.1";
+
+  src = fetchurl {
+    # signed with key 9FEF 112D CE19 A0DC 7E88  2CB8 1BB2 4997 A853 5F6F
+    url = "mirror://samba/rsync/src/rsync-${finalAttrs.version}.tar.gz";
+    hash = "sha256-KSS8s6Hti1UfwQH3QLnw/gogKxFQJ2R89phQ1l/YjFI=";
+  };
+
+  patches = [
+    # See: <https://github.com/RsyncProject/rsync/pull/790>
+    ./fix-tests-in-darwin-sandbox.patch
+    # fix compilation with gcc15
+    (fetchpatch {
+      url = "https://github.com/RsyncProject/rsync/commit/a4b926dcdce96b0f2cc0dc7744e95747b233500a.patch";
+      hash = "sha256-UiEQJ+p2gtIDYNJqnxx4qKgItKIZzCpkHnvsgoxBmSE=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    updateAutotoolsGnuConfigScriptsHook
+    perl
+  ];
+
+  buildInputs = [
+    libiconv
+    zlib
+    popt
+  ]
+  ++ lib.optional enableACLs acl
+  ++ lib.optional enableZstd zstd
+  ++ lib.optional enableLZ4 lz4
+  ++ lib.optional enableOpenSSL openssl
+  ++ lib.optional enableXXHash xxhash;
+
+  configureFlags = [
+    (lib.enableFeature enableLZ4 "lz4")
+    (lib.enableFeature enableOpenSSL "openssl")
+    (lib.enableFeature enableXXHash "xxhash")
+    (lib.enableFeature enableZstd "zstd")
+    # Feature detection does a runtime check which varies according to ipv6
+    # availability, so force it on to make reproducible, see #360152.
+    (lib.enableFeature true "ipv6")
+    "--with-nobody-group=nogroup"
+
+    # disable the included zlib explicitly as it otherwise still compiles and
+    # links them even.
+    "--with-included-zlib=no"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isMusl && stdenv.hostPlatform.isx86_64) [
+    # fix `multiversioning needs 'ifunc' which is not supported on this target` error
+    "--disable-roll-simd"
+  ];
+
+  enableParallelBuilding = true;
+
+  passthru.tests = { inherit (nixosTests) rsyncd; };
+
+  doCheck = true;
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Fast incremental file transfer utility";
+    homepage = "https://rsync.samba.org/";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "rsync";
+    maintainers = [
+    ];
+    teams = [ lib.teams.security-review ];
+    platforms = lib.platforms.unix;
+    identifiers.cpeParts = {
+      vendor = "samba";
+      inherit (finalAttrs) version;
+      update = "-";
+    };
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20e7fc3719a0..76e878666d12 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9890,8 +9890,6 @@ with pkgs;
 
   rstudio-server = rstudio.override { server = true; };
 
-  rsync = callPackage ../applications/networking/sync/rsync (config.rsync or { });
-
   inherit (callPackages ../applications/radio/rtl-sdr { })
     rtl-sdr-librtlsdr
     rtl-sdr-osmocom
