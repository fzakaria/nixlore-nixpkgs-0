From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] monotone: 1.1-unstable-2021-05-01 -> 1.1-unstable-2025-12-11
Date: Thu, 06 Aug 2026 01:52:26 +0000
Message-ID: <549719.patch.c689055e076b@nixpkgs.nixlore.dev>
In-Reply-To: <549719@nixpkgs.nixlore.dev>
References: <549719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549719/commits/c689055e076b86374e97ae56480a5bdaf5a7c31b
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update to botan3

add tests (mostly enable package tests, but run them separately)
---
 pkgs/by-name/mo/monotone/botan2.nix           | 108 -------------
 ...ne-1.1-Adapt-to-changes-in-pcre-8.42.patch |  66 --------
 .../monotone-1.1-adapt-to-botan2.patch        |  15 --
 .../monotone-base64-error-reporting.patch     |  13 ++
 .../monotone-botan-error-reporting.patch      |  17 +++
 .../monotone/monotone-botan-key-format.patch  |  12 ++
 .../monotone-test-nop-migration.patch         |  13 ++
 .../monotone-test-passphrase-botan3.patch     |  29 ++++
 pkgs/by-name/mo/monotone/package.nix          | 142 +++++++++++++++---
 9 files changed, 202 insertions(+), 213 deletions(-)
 delete mode 100644 pkgs/by-name/mo/monotone/botan2.nix
 delete mode 100644 pkgs/by-name/mo/monotone/monotone-1.1-Adapt-to-changes-in-pcre-8.42.patch
 delete mode 100644 pkgs/by-name/mo/monotone/monotone-1.1-adapt-to-botan2.patch
 create mode 100644 pkgs/by-name/mo/monotone/monotone-base64-error-reporting.patch
 create mode 100644 pkgs/by-name/mo/monotone/monotone-botan-error-reporting.patch
 create mode 100644 pkgs/by-name/mo/monotone/monotone-botan-key-format.patch
 create mode 100644 pkgs/by-name/mo/monotone/monotone-test-nop-migration.patch
 create mode 100644 pkgs/by-name/mo/monotone/monotone-test-passphrase-botan3.patch

diff --git a/pkgs/by-name/mo/monotone/botan2.nix b/pkgs/by-name/mo/monotone/botan2.nix
deleted file mode 100644
index e97561f0a058..000000000000
--- a/pkgs/by-name/mo/monotone/botan2.nix
+++ /dev/null
@@ -1,108 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkgsStatic,
-  python3,
-  docutils,
-  bzip2,
-  zlib,
-  darwin,
-  static ? stdenv.hostPlatform.isStatic, # generates static libraries *only*
-  enableForMonotone ? false, # Is it being imported for Monotone use?
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "botan";
-  version = "2.19.5";
-
-  __structuredAttrs = true;
-  enableParallelBuilding = true;
-  strictDeps = true;
-
-  outputs = [
-    "bin"
-    "out"
-    "dev"
-    "doc"
-    "man"
-  ];
-
-  src = fetchurl {
-    url = "http://botan.randombit.net/releases/Botan-${finalAttrs.version}.tar.xz";
-    hash = "sha256-3+6g4KbybWckxK8B2pp7iEh62y2Bunxy/K9S21IsmtQ=";
-  };
-
-  postPatch = ''
-    sed -e '1i#include <cstdint>' -i src/cli/cli.h
-  '';
-
-  nativeBuildInputs = [
-    python3
-    docutils
-  ];
-
-  buildInputs = [
-    bzip2
-    zlib
-  ];
-
-  buildTargets = [
-    "cli"
-  ]
-  ++ lib.optionals finalAttrs.finalPackage.doCheck [ "tests" ]
-  ++ lib.optionals static [ "static" ]
-  ++ lib.optionals (!static) [ "shared" ];
-
-  botanConfigureFlags = [
-    "--prefix=${placeholder "out"}"
-    "--bindir=${placeholder "bin"}/bin"
-    "--docdir=${placeholder "doc"}/share/doc"
-    "--mandir=${placeholder "man"}/share/man"
-    "--no-install-python-module"
-    "--build-targets=${lib.concatStringsSep "," finalAttrs.buildTargets}"
-    "--with-bzip2"
-    "--with-zlib"
-    "--with-rst2man"
-    "--cpu=${stdenv.hostPlatform.parsed.cpu.name}"
-  ]
-  ++ lib.optionals stdenv.cc.isClang [
-    "--cc=clang"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isMinGW) [
-    "--os=mingw"
-  ];
-
-  configurePhase = ''
-    runHook preConfigure
-    python configure.py ''${botanConfigureFlags[@]}
-    runHook postConfigure
-  '';
-
-  preInstall = ''
-    if [ -d src/scripts ]; then
-      patchShebangs src/scripts
-    fi
-  '';
-
-  postInstall = ''
-    cd "$out"/lib/pkgconfig
-    ln -s botan-*.pc botan.pc || true
-  '';
-
-  doCheck = true;
-
-  meta = {
-    description = "Cryptographic algorithms library";
-    homepage = "https://botan.randombit.net";
-    mainProgram = "botan";
-    maintainers = with lib.maintainers; [
-      raskin
-    ];
-    platforms = lib.platforms.unix;
-    license = lib.licenses.bsd2;
-    knownVulnerabilities = lib.optional (
-      !enableForMonotone
-    ) "Botan2 is EOL and its full interface surface contains unpatched vulnerabilities";
-  };
-})
diff --git a/pkgs/by-name/mo/monotone/monotone-1.1-Adapt-to-changes-in-pcre-8.42.patch b/pkgs/by-name/mo/monotone/monotone-1.1-Adapt-to-changes-in-pcre-8.42.patch
deleted file mode 100644
index 1ecda436c251..000000000000
--- a/pkgs/by-name/mo/monotone/monotone-1.1-Adapt-to-changes-in-pcre-8.42.patch
+++ /dev/null
@@ -1,66 +0,0 @@
-From 70f209ad582121750d54e3692b1e62c7f36af6f9 Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Petr=20P=C3=ADsa=C5=99?= <ppisar@redhat.com>
-Date: Mon, 7 May 2018 14:09:06 +0200
-Subject: [PATCH] Adapt to changes in pcre-8.42
-MIME-Version: 1.0
-Content-Type: text/plain; charset=UTF-8
-Content-Transfer-Encoding: 8bit
-
-pcre-8.42 replaced internal real_pcre with real_pcre8_or_16. This
-broke monotone that decided not to use the public "pcre" type.
-
-This patch adapts monotone to the pcre >= 8.42.
-
-Signed-off-by: Petr Písař <ppisar@redhat.com>
----
- src/pcrewrap.cc | 4 ++--
- src/pcrewrap.hh | 4 ++--
- 2 files changed, 4 insertions(+), 4 deletions(-)
-
-diff --git a/src/pcrewrap.cc b/src/pcrewrap.cc
-index 8c0c9d1..30bafff 100644
---- a/src/pcrewrap.cc
-+++ b/src/pcrewrap.cc
-@@ -74,7 +74,7 @@ get_capturecount(void const * bd)
- namespace pcre
- {
-   typedef map<char const *,
--              pair<struct real_pcre const *, struct pcre_extra const *> >
-+              pair<struct real_pcre8_or_16 const *, struct pcre_extra const *> >
-               regex_cache;
- 
-   class regex_cache_manager
-@@ -86,7 +86,7 @@ public:
-       }
- 
-     void store(char const * pattern,
--               pair<struct real_pcre const *, struct pcre_extra const *>
-+               pair<struct real_pcre8_or_16 const *, struct pcre_extra const *>
-                data)
-       {
-         cache[pattern] = data;
-diff --git a/src/pcrewrap.hh b/src/pcrewrap.hh
-index 3359cdd..5008e88 100644
---- a/src/pcrewrap.hh
-+++ b/src/pcrewrap.hh
-@@ -18,7 +18,7 @@
- // definitions and so we don't actually expose it here. Unfortunately, this
- // means we have to hope this pair of forward declarations will not change...
- 
--struct real_pcre;
-+struct real_pcre8_or_16;
- struct pcre_extra;
- 
- namespace pcre
-@@ -61,7 +61,7 @@ namespace pcre
-     regex & operator=(regex const &);
- 
-     // data
--    struct real_pcre const * basedat;
-+    struct real_pcre8_or_16 const * basedat;
-     struct pcre_extra const * extradat;
- 
-     // used by constructors
--- 
-2.14.3
-
diff --git a/pkgs/by-name/mo/monotone/monotone-1.1-adapt-to-botan2.patch b/pkgs/by-name/mo/monotone/monotone-1.1-adapt-to-botan2.patch
deleted file mode 100644
index 1df6a4717d5a..000000000000
--- a/pkgs/by-name/mo/monotone/monotone-1.1-adapt-to-botan2.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-Botan2 has switched the parameter order in encryption descriptions
-
---- monotone-upstream/src/botan_glue.hh 2021-08-17 19:06:32.736753732 +0200
-+++ monotone-patched/src/botan_glue.hh  2021-08-17 19:07:44.437750535 +0200
-@@ -45,7 +45,9 @@
- // In Botan revision d8021f3e (back when it still used monotone) the name
- // of SHA-1 changed to SHA-160.
- const static char * PBE_PKCS5_KEY_FORMAT =
--#if BOTAN_VERSION_CODE >= BOTAN_VERSION_CODE_FOR(1,11,0)
-+#if BOTAN_VERSION_CODE >= BOTAN_VERSION_CODE_FOR(2,0,0)
-+  "PBE-PKCS5v20(TripleDES/CBC,SHA-160)";
-+#elif BOTAN_VERSION_CODE >= BOTAN_VERSION_CODE_FOR(1,11,0)
-   "PBE-PKCS5v20(SHA-160,TripleDES/CBC)";
- #else
-   "PBE-PKCS5v20(SHA-1,TripleDES/CBC)";
diff --git a/pkgs/by-name/mo/monotone/monotone-base64-error-reporting.patch b/pkgs/by-name/mo/monotone/monotone-base64-error-reporting.patch
new file mode 100644
index 000000000000..7d1d911bf0ec
--- /dev/null
+++ b/pkgs/by-name/mo/monotone/monotone-base64-error-reporting.patch
@@ -0,0 +1,13 @@
+Error reporting of broken Base64 has changed
+
+--- mtn-src/test/func/schema_migration_error_recovery/__driver__.lua	2026-08-05 21:39:46.432609427 +0200
++++ mtn-src/test/func/schema_migration_error_recovery/__driver__.lua	2026-08-05 21:40:07.650450675 +0200
+@@ -15,7 +15,7 @@
+ 
+ -- migrate_files_BLOB
+ test_one("bad_base64", "1db80c7cee8fa966913db1a463ed50bf1b0e5b0e", 
+-	 "invalid base64 character")
++	 "base64 decode: invalid character")
+ test_one("tmp_in_the_way", "1db80c7cee8fa966913db1a463ed50bf1b0e5b0e",
+ 	 "already another table")
+ test_one("column_missing", "1db80c7cee8fa966913db1a463ed50bf1b0e5b0e",
diff --git a/pkgs/by-name/mo/monotone/monotone-botan-error-reporting.patch b/pkgs/by-name/mo/monotone/monotone-botan-error-reporting.patch
new file mode 100644
index 000000000000..395538ca24f9
--- /dev/null
+++ b/pkgs/by-name/mo/monotone/monotone-botan-error-reporting.patch
@@ -0,0 +1,17 @@
+Botan3 no longer adds the prefixes that Monotone tries to clear
+
+--- mtn-src/src/transforms.cc	2026-08-05 21:59:22.344598683 +0200
++++ mtn-src/src/transforms.cc	2026-08-05 21:59:52.318528753 +0200
+@@ -67,12 +67,7 @@
+       || typeid(e) == typeid(Botan::Invalid_Argument)
+       || typeid(e) == typeid(Botan::Integrity_Failure))
+     {
+-      // clean up the what() string a little: throw away the
+-      // "botan: TYPE: " part...
+       string w(e.what());
+-      string::size_type pos = w.find(':');
+-      pos = w.find(':', pos+1);
+-      w = string(w.begin() + pos + 2, w.end());
+ 
+       // ... downcase the rest of it and replace underscores with spaces.
+       for (string::iterator p = w.begin(); p != w.end(); p++)
diff --git a/pkgs/by-name/mo/monotone/monotone-botan-key-format.patch b/pkgs/by-name/mo/monotone/monotone-botan-key-format.patch
new file mode 100644
index 000000000000..ddf356a261d2
--- /dev/null
+++ b/pkgs/by-name/mo/monotone/monotone-botan-key-format.patch
@@ -0,0 +1,12 @@
+Botan2 has switched the parameter order in encryption descriptions
+--- monotone-upstream/src/botan_glue.hh	2026-08-05 16:03:52.756485699 +0200
++++ monotone-upstream/src/botan_glue.hh	2026-08-05 16:05:29.735127399 +0200
+@@ -38,7 +38,7 @@
+ // In Botan revision d8021f3e (back when it still used monotone) the name
+ // of SHA-1 changed to SHA-160.
+ const static char * PBE_PKCS5_KEY_FORMAT =
+-  "PBE-PKCS5v20(SHA-160,TripleDES/CBC)";
++  "PBE-PKCS5v20(TripleDES/CBC,SHA-1)";
+ 
+ 
+ typedef Botan::secure_vector<Botan::byte> secure_byte_vector;
diff --git a/pkgs/by-name/mo/monotone/monotone-test-nop-migration.patch b/pkgs/by-name/mo/monotone/monotone-test-nop-migration.patch
new file mode 100644
index 000000000000..4c97c5cae191
--- /dev/null
+++ b/pkgs/by-name/mo/monotone/monotone-test-nop-migration.patch
@@ -0,0 +1,13 @@
+Do not expect a nothing-to-do migration to fail on a read-only DB file
+
+--- mtn-src/test/func/fail_cleanly_on_unreadable_db/__driver__.lua	2026-08-05 21:29:54.727038442 +0200
++++ mtn-src/test/func/fail_cleanly_on_unreadable_db/__driver__.lua	2026-08-05 21:30:33.397412828 +0200
+@@ -23,7 +23,7 @@
+ check(mtn("ls", "branches"), 0, false, false)
+ check(mtn("db", "info"), 0, false, false)
+ check(mtn("db", "version"), 0, false, false)
+-check(mtn("db", "migrate"), 1, false, false)
++check(mtn("db", "migrate"), 0, false, false) -- A migration is a NOP, RO is OK
+ check(mtn("commit", "-mfoo"), 1, false, false)
+ check(mtn("db", "load"), 1, false, false)
+ check({"chmod", "a+w", "test.db"})
diff --git a/pkgs/by-name/mo/monotone/monotone-test-passphrase-botan3.patch b/pkgs/by-name/mo/monotone/monotone-test-passphrase-botan3.patch
new file mode 100644
index 000000000000..d9e0291aa228
--- /dev/null
+++ b/pkgs/by-name/mo/monotone/monotone-test-passphrase-botan3.patch
@@ -0,0 +1,29 @@
+Passphrase errors now trigger a Botan error changing the exit code
+
+--- mtn-src/test/func/changing_passphrase_of_a_private_key/__driver__.lua	2026-08-05 21:18:01.996782227 +0200
++++ mtn-src/test/func/changing_passphrase_of_a_private_key/__driver__.lua	2026-08-05 21:18:06.973363633 +0200
+@@ -7,10 +7,10 @@
+ check(mtn("genkey", tkey), 0, false, false, string.rep(tkey.."\n", 2))
+ 
+ -- fail to enter any passphrase
+-check(mtn("passphrase", tkey), 1, false, false)
++check(mtn("passphrase", tkey), 3, false, false)
+ 
+ -- fail to give correct old passphrase
+-check(mtn("passphrase", tkey), 1, false, false, string.rep("bad\n", 3))
++check(mtn("passphrase", tkey), 3, false, false, string.rep("bad\n", 3))
+ 
+ -- fail to repeat new password
+ check(mtn("passphrase", tkey), 1, false, false,
+
+--- mtn-src/test/func/disallowing_persistence_of_passphrase/__driver__.lua	2026-08-05 21:20:28.892980316 +0200
++++ mtn-src/test/func/disallowing_persistence_of_passphrase/__driver__.lua	2026-08-05 21:20:35.546373425 +0200
+@@ -9,7 +9,7 @@
+ 
+ check(mtn("--ssh-sign=no", "--branch=testbranch", "--rcfile=persist.lua",
+           "commit", "--message=blah-blah"),
+-      1, false, false, "tester@test.net\n")
++      3, false, false, "tester@test.net\n")
+ 
+ check(mtn("--ssh-sign=no", "--branch=testbranch", "--rcfile=persist.lua",
+           "commit", "--message=blah-blah"),
diff --git a/pkgs/by-name/mo/monotone/package.nix b/pkgs/by-name/mo/monotone/package.nix
index 6d745a221080..2fc6c6b95963 100644
--- a/pkgs/by-name/mo/monotone/package.nix
+++ b/pkgs/by-name/mo/monotone/package.nix
@@ -1,7 +1,8 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchFromForgejo,
+  botan3,
   boost,
   zlib,
   libidn,
@@ -19,19 +20,18 @@
   texinfo,
   fetchpatch,
   callPackage,
+  runCommand,
 }:
 
 let
   perlVersion = lib.getVersion perl;
-
-  botan = callPackage ./botan2.nix { enableForMonotone = true; };
 in
 
 assert perlVersion != "";
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "monotone";
-  version = "1.1-unstable-2021-05-01";
+  version = "1.1-unstable-2025-12-11";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -41,26 +41,20 @@ stdenv.mkDerivation (finalAttrs: {
   #    hash = "sha256-+Vz2CiLU5GG+ydDnL102CcmkV2+xzEX1U9AgLOLjjIg=";
   #  };
 
-  # My mirror of upstream Monotone repository
-  # Could fetchmtn, but circular dependency; snapshot requested
-  # https://lists.nongnu.org/archive/html/monotone-devel/2021-05/msg00000.html
-  src = fetchFromGitHub {
-    owner = "7c6f434c";
-    repo = "monotone-mirror";
-    rev = "b30b0e1c16def043d2dad57d1467d5bfdecdb070";
-    hash = "sha256-rb5dWCGqwuzStwIbNlsUKbGjGvgQD3gaIyiMq9RG3sE=";
+  # Upstream developer's mirror for easier access
+  # Could fetchmtn, but circular dependency
+  src = fetchFromForgejo {
+    domain = "git.lapo.it";
+    owner = "lapo";
+    repo = "monotone";
+    rev = "f93a19184e0c6c6ca5842ab050fcd62f2376c4ca";
+    hash = "sha256-PT0DfVFDTHIWH1hZlaxpceoG94pytqFbjJvHVpIBNHs=";
   };
 
   patches = [
-    ./monotone-1.1-Adapt-to-changes-in-pcre-8.42.patch
-    ./monotone-1.1-adapt-to-botan2.patch
-    (fetchpatch {
-      name = "rm-clang-float128-hack.patch";
-      url = "https://github.com/7c6f434c/monotone-mirror/commit/5f01a3a9326a8dbdae7fc911b208b7c319e5f456.patch";
-      revert = true;
-      hash = "sha256-7MjkzICYUDOBIgq6BSDq/CnGJgVl7gnx/rT0lshu8js=";
-    })
+    ./monotone-botan-key-format.patch
     ./monotone-1.1-gcc-14.patch
+    ./monotone-botan-error-reporting.patch
   ];
 
   postPatch = ''
@@ -73,8 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
       {} +
   '';
 
-  env.CXXFLAGS = " --std=c++11 ";
-
   nativeBuildInputs = [
     pkg-config
     autoreconfHook
@@ -83,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     boost
     zlib
-    botan
+    botan3
     libidn
     lua
     pcre
@@ -109,9 +101,111 @@ stdenv.mkDerivation (finalAttrs: {
 
   #doCheck = true; # some tests fail (and they take VERY long)
 
+  passthru.tests = {
+    basicEndToEnd =
+      runCommand "monotone-test-end-to-end" { nativeBuildInputs = [ finalAttrs.finalPackage ]; }
+        ''
+          mkdir -p "$out/share/monotone-test/log/"
+          target="$out/share/monotone-test/log/monotone-test-end-to-end.log"
+
+          (
+            export HOME="$PWD"
+            set -x
+
+            mtn genkey test@localhost
+
+            mkdir a b c
+
+            mtn -d :test1 db init
+            mtn -d :test2 db init
+
+            (
+              cd a
+              mtn -d :test1 -b test setup
+              echo 123 > aaa
+              mtn add aaa
+              mtn ci -m 'add aaa'
+              mtn log
+            )
+
+            (
+              cd b
+              mtn -d :test2 sync file:///$HOME/.monotone/databases/test1.mtn'?*'
+              mtn -d :test2 co -r h:test -b test .
+              mtn up
+              echo 456 > bbb
+              mtn add bbb
+              mtn ci -m 'add bbb'
+              mtn log
+            )
+
+            (
+              cd a
+              echo 789 > ccc
+              mtn add ccc
+              mtn ci -m 'add ccc'
+              mtn log
+            )
+
+            (
+              cd c
+              mtn -d :test1 sync file:///$HOME/.monotone/databases/test2.mtn'?*'
+              mtn -d :test1 merge -b test
+              mtn -d :test1 co -r h:test -b test .
+              mtn up
+              mtn log
+              cat aaa bbb ccc | xargs | grep '123 456 789'
+            )
+
+          ) 2>&1 | tee "$target"
+        '';
+    packageTests-unit = finalAttrs.finalPackage.overrideAttrs {
+      pname = "monotone-test";
+      doCheck = true;
+      buildPhase = " cp -iv ${finalAttrs.finalPackage}/bin/* . ";
+      installPhase = " true; ";
+      postCheck = " touch $out; ";
+      checkPhase = ''
+        runHook preCheck
+
+        make test/unit.status
+
+        runHook postCheck
+        grep '^0$' test/unit.status
+      '';
+    };
+    packageTests-func = finalAttrs.finalPackage.overrideAttrs {
+      pname = "monotone-test";
+      doCheck = true;
+      nativeBuildInputs = finalAttrs.nativeBuildInputs ++ [ finalAttrs.finalPackage ];
+      buildPhase = " cp -iv ${finalAttrs.finalPackage}/bin/* . ";
+      installPhase = " true; ";
+      postCheck = " touch $out; ";
+      checkPhase = ''
+        runHook preCheck
+
+        make test/func.status -j $NIX_CORES
+
+        runHook postCheck
+        grep '^0$' test/func.status || {
+          cat test/work/*.log
+          exit 1
+        }
+      '';
+      preCheck = ''
+        sed -e 's@test/func.status *: *mtn$(EXEEXT)@test/func.status : @' -i Makefile*
+      '';
+      patches = [
+        ./monotone-test-passphrase-botan3.patch
+        ./monotone-test-nop-migration.patch
+        ./monotone-base64-error-reporting.patch
+      ];
+    };
+  };
+
   meta = {
     description = "Free distributed version control system";
-    homepage = "https://github.com/7c6f434c/monotone-mirror";
+    homepage = "https://git.lapo.it/lapo/monotone";
     maintainers = [ lib.maintainers.raskin ];
     platforms = lib.platforms.unix;
     license = lib.licenses.gpl2Plus;
