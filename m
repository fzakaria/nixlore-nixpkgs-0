From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] monotone: migrate to by-name
Date: Mon, 08 Jun 2026 16:15:14 +0000
Message-ID: <529588.patch.d1436a513956@nixpkgs.nixlore.dev>
In-Reply-To: <529588@nixpkgs.nixlore.dev>
References: <529588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529588/commits/d1436a5139567ac9864afac60ee1456ae9332d49
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
---
 .../version-management/monotone/botan2.nix    | 108 ----------------
 .../version-management/monotone/default.nix   | 119 ------------------
 ...ne-1.1-Adapt-to-changes-in-pcre-8.42.patch |  66 ----------
 .../monotone-1.1-adapt-to-botan2.patch        |  15 ---
 .../monotone/monotone-1.1-gcc-14.patch        |  17 ---
 pkgs/by-name/mo/monotone/botan2.nix           | 108 ++++++++++++++++
 ...ne-1.1-Adapt-to-changes-in-pcre-8.42.patch |  66 ++++++++++
 .../monotone-1.1-adapt-to-botan2.patch        |  15 +++
 .../mo/monotone/monotone-1.1-gcc-14.patch     |  17 +++
 pkgs/by-name/mo/monotone/package.nix          | 119 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 11 files changed, 325 insertions(+), 327 deletions(-)
 delete mode 100644 pkgs/applications/version-management/monotone/botan2.nix
 delete mode 100644 pkgs/applications/version-management/monotone/default.nix
 delete mode 100644 pkgs/applications/version-management/monotone/monotone-1.1-Adapt-to-changes-in-pcre-8.42.patch
 delete mode 100644 pkgs/applications/version-management/monotone/monotone-1.1-adapt-to-botan2.patch
 delete mode 100644 pkgs/applications/version-management/monotone/monotone-1.1-gcc-14.patch
 create mode 100644 pkgs/by-name/mo/monotone/botan2.nix
 create mode 100644 pkgs/by-name/mo/monotone/monotone-1.1-Adapt-to-changes-in-pcre-8.42.patch
 create mode 100644 pkgs/by-name/mo/monotone/monotone-1.1-adapt-to-botan2.patch
 create mode 100644 pkgs/by-name/mo/monotone/monotone-1.1-gcc-14.patch
 create mode 100644 pkgs/by-name/mo/monotone/package.nix

diff --git a/pkgs/applications/version-management/monotone/botan2.nix b/pkgs/applications/version-management/monotone/botan2.nix
deleted file mode 100644
index e97561f0a058..000000000000
--- a/pkgs/applications/version-management/monotone/botan2.nix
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
diff --git a/pkgs/applications/version-management/monotone/default.nix b/pkgs/applications/version-management/monotone/default.nix
deleted file mode 100644
index 6d745a221080..000000000000
--- a/pkgs/applications/version-management/monotone/default.nix
+++ /dev/null
@@ -1,119 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  boost,
-  zlib,
-  libidn,
-  lua,
-  pcre,
-  sqlite,
-  perl,
-  pkg-config,
-  expect,
-  less,
-  bzip2,
-  gmp,
-  openssl,
-  autoreconfHook,
-  texinfo,
-  fetchpatch,
-  callPackage,
-}:
-
-let
-  perlVersion = lib.getVersion perl;
-
-  botan = callPackage ./botan2.nix { enableForMonotone = true; };
-in
-
-assert perlVersion != "";
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "monotone";
-  version = "1.1-unstable-2021-05-01";
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  #  src = fetchurl {
-  #    url = "http://monotone.ca/downloads/${version}/monotone-${version}.tar.bz2";
-  #    hash = "sha256-+Vz2CiLU5GG+ydDnL102CcmkV2+xzEX1U9AgLOLjjIg=";
-  #  };
-
-  # My mirror of upstream Monotone repository
-  # Could fetchmtn, but circular dependency; snapshot requested
-  # https://lists.nongnu.org/archive/html/monotone-devel/2021-05/msg00000.html
-  src = fetchFromGitHub {
-    owner = "7c6f434c";
-    repo = "monotone-mirror";
-    rev = "b30b0e1c16def043d2dad57d1467d5bfdecdb070";
-    hash = "sha256-rb5dWCGqwuzStwIbNlsUKbGjGvgQD3gaIyiMq9RG3sE=";
-  };
-
-  patches = [
-    ./monotone-1.1-Adapt-to-changes-in-pcre-8.42.patch
-    ./monotone-1.1-adapt-to-botan2.patch
-    (fetchpatch {
-      name = "rm-clang-float128-hack.patch";
-      url = "https://github.com/7c6f434c/monotone-mirror/commit/5f01a3a9326a8dbdae7fc911b208b7c319e5f456.patch";
-      revert = true;
-      hash = "sha256-7MjkzICYUDOBIgq6BSDq/CnGJgVl7gnx/rT0lshu8js=";
-    })
-    ./monotone-1.1-gcc-14.patch
-  ];
-
-  postPatch = ''
-    sed -e 's@/usr/bin/less@${less}/bin/less@' -i src/unix/terminal.cc
-  ''
-  + lib.optionalString (lib.versionAtLeast boost.version "1.73") ''
-    find . -type f -exec sed -i \
-      -e 's/ E(/ internal_E(/g' \
-      -e 's/{E(/{internal_E(/g' \
-      {} +
-  '';
-
-  env.CXXFLAGS = " --std=c++11 ";
-
-  nativeBuildInputs = [
-    pkg-config
-    autoreconfHook
-    texinfo
-  ];
-  buildInputs = [
-    boost
-    zlib
-    botan
-    libidn
-    lua
-    pcre
-    sqlite
-    expect
-    openssl
-    gmp
-    bzip2
-    perl
-  ];
-
-  postInstall = ''
-    mkdir -p $out/share/monotone-${finalAttrs.version}
-    cp -rv contrib/ $out/share/monotone-${finalAttrs.version}/contrib
-    mkdir -p $out/${perl.libPrefix}/${perlVersion}
-    cp -v contrib/Monotone.pm $out/${perl.libPrefix}/${perlVersion}
-
-    patchShebangs "$out/share/monotone"
-    patchShebangs "$out/share/monotone-${finalAttrs.version}"
-
-    find "$out"/share/{doc/monotone,monotone-${finalAttrs.version}}/contrib/ -type f | xargs sed -e 's@! */usr/bin/@!/usr/bin/env @; s@! */bin/bash@!/usr/bin/env bash@' -i
-  '';
-
-  #doCheck = true; # some tests fail (and they take VERY long)
-
-  meta = {
-    description = "Free distributed version control system";
-    homepage = "https://github.com/7c6f434c/monotone-mirror";
-    maintainers = [ lib.maintainers.raskin ];
-    platforms = lib.platforms.unix;
-    license = lib.licenses.gpl2Plus;
-  };
-})
diff --git a/pkgs/applications/version-management/monotone/monotone-1.1-Adapt-to-changes-in-pcre-8.42.patch b/pkgs/applications/version-management/monotone/monotone-1.1-Adapt-to-changes-in-pcre-8.42.patch
deleted file mode 100644
index 1ecda436c251..000000000000
--- a/pkgs/applications/version-management/monotone/monotone-1.1-Adapt-to-changes-in-pcre-8.42.patch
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
diff --git a/pkgs/applications/version-management/monotone/monotone-1.1-adapt-to-botan2.patch b/pkgs/applications/version-management/monotone/monotone-1.1-adapt-to-botan2.patch
deleted file mode 100644
index 1df6a4717d5a..000000000000
--- a/pkgs/applications/version-management/monotone/monotone-1.1-adapt-to-botan2.patch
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
diff --git a/pkgs/applications/version-management/monotone/monotone-1.1-gcc-14.patch b/pkgs/applications/version-management/monotone/monotone-1.1-gcc-14.patch
deleted file mode 100644
index a5b79b6d02fb..000000000000
--- a/pkgs/applications/version-management/monotone/monotone-1.1-gcc-14.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-Unsetting __STRICT_ANSI__ is not a supported configuration for gcc
-nowadays. gcc-14 started failing libstdc++ build as it uses gcc
-extensions without __STRICT_ANSI__: https://gcc.gnu.org/PR111824
---- a/src/base.hh
-+++ b/src/base.hh
-@@ -34,11 +34,6 @@
- #define WIN32_LEAN_AND_MEAN
- #endif
- 
--// Cygwin somehow enables strict ansi, which we don't want.
--#ifdef __STRICT_ANSI__
--#undef __STRICT_ANSI__
--#endif
--
- #include <iosfwd>
- #include <string>  // it would be nice if there were a <stringfwd>
- 
diff --git a/pkgs/by-name/mo/monotone/botan2.nix b/pkgs/by-name/mo/monotone/botan2.nix
new file mode 100644
index 000000000000..e97561f0a058
--- /dev/null
+++ b/pkgs/by-name/mo/monotone/botan2.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkgsStatic,
+  python3,
+  docutils,
+  bzip2,
+  zlib,
+  darwin,
+  static ? stdenv.hostPlatform.isStatic, # generates static libraries *only*
+  enableForMonotone ? false, # Is it being imported for Monotone use?
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "botan";
+  version = "2.19.5";
+
+  __structuredAttrs = true;
+  enableParallelBuilding = true;
+  strictDeps = true;
+
+  outputs = [
+    "bin"
+    "out"
+    "dev"
+    "doc"
+    "man"
+  ];
+
+  src = fetchurl {
+    url = "http://botan.randombit.net/releases/Botan-${finalAttrs.version}.tar.xz";
+    hash = "sha256-3+6g4KbybWckxK8B2pp7iEh62y2Bunxy/K9S21IsmtQ=";
+  };
+
+  postPatch = ''
+    sed -e '1i#include <cstdint>' -i src/cli/cli.h
+  '';
+
+  nativeBuildInputs = [
+    python3
+    docutils
+  ];
+
+  buildInputs = [
+    bzip2
+    zlib
+  ];
+
+  buildTargets = [
+    "cli"
+  ]
+  ++ lib.optionals finalAttrs.finalPackage.doCheck [ "tests" ]
+  ++ lib.optionals static [ "static" ]
+  ++ lib.optionals (!static) [ "shared" ];
+
+  botanConfigureFlags = [
+    "--prefix=${placeholder "out"}"
+    "--bindir=${placeholder "bin"}/bin"
+    "--docdir=${placeholder "doc"}/share/doc"
+    "--mandir=${placeholder "man"}/share/man"
+    "--no-install-python-module"
+    "--build-targets=${lib.concatStringsSep "," finalAttrs.buildTargets}"
+    "--with-bzip2"
+    "--with-zlib"
+    "--with-rst2man"
+    "--cpu=${stdenv.hostPlatform.parsed.cpu.name}"
+  ]
+  ++ lib.optionals stdenv.cc.isClang [
+    "--cc=clang"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isMinGW) [
+    "--os=mingw"
+  ];
+
+  configurePhase = ''
+    runHook preConfigure
+    python configure.py ''${botanConfigureFlags[@]}
+    runHook postConfigure
+  '';
+
+  preInstall = ''
+    if [ -d src/scripts ]; then
+      patchShebangs src/scripts
+    fi
+  '';
+
+  postInstall = ''
+    cd "$out"/lib/pkgconfig
+    ln -s botan-*.pc botan.pc || true
+  '';
+
+  doCheck = true;
+
+  meta = {
+    description = "Cryptographic algorithms library";
+    homepage = "https://botan.randombit.net";
+    mainProgram = "botan";
+    maintainers = with lib.maintainers; [
+      raskin
+    ];
+    platforms = lib.platforms.unix;
+    license = lib.licenses.bsd2;
+    knownVulnerabilities = lib.optional (
+      !enableForMonotone
+    ) "Botan2 is EOL and its full interface surface contains unpatched vulnerabilities";
+  };
+})
diff --git a/pkgs/by-name/mo/monotone/monotone-1.1-Adapt-to-changes-in-pcre-8.42.patch b/pkgs/by-name/mo/monotone/monotone-1.1-Adapt-to-changes-in-pcre-8.42.patch
new file mode 100644
index 000000000000..1ecda436c251
--- /dev/null
+++ b/pkgs/by-name/mo/monotone/monotone-1.1-Adapt-to-changes-in-pcre-8.42.patch
@@ -0,0 +1,66 @@
+From 70f209ad582121750d54e3692b1e62c7f36af6f9 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Petr=20P=C3=ADsa=C5=99?= <ppisar@redhat.com>
+Date: Mon, 7 May 2018 14:09:06 +0200
+Subject: [PATCH] Adapt to changes in pcre-8.42
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+pcre-8.42 replaced internal real_pcre with real_pcre8_or_16. This
+broke monotone that decided not to use the public "pcre" type.
+
+This patch adapts monotone to the pcre >= 8.42.
+
+Signed-off-by: Petr Písař <ppisar@redhat.com>
+---
+ src/pcrewrap.cc | 4 ++--
+ src/pcrewrap.hh | 4 ++--
+ 2 files changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/src/pcrewrap.cc b/src/pcrewrap.cc
+index 8c0c9d1..30bafff 100644
+--- a/src/pcrewrap.cc
++++ b/src/pcrewrap.cc
+@@ -74,7 +74,7 @@ get_capturecount(void const * bd)
+ namespace pcre
+ {
+   typedef map<char const *,
+-              pair<struct real_pcre const *, struct pcre_extra const *> >
++              pair<struct real_pcre8_or_16 const *, struct pcre_extra const *> >
+               regex_cache;
+ 
+   class regex_cache_manager
+@@ -86,7 +86,7 @@ public:
+       }
+ 
+     void store(char const * pattern,
+-               pair<struct real_pcre const *, struct pcre_extra const *>
++               pair<struct real_pcre8_or_16 const *, struct pcre_extra const *>
+                data)
+       {
+         cache[pattern] = data;
+diff --git a/src/pcrewrap.hh b/src/pcrewrap.hh
+index 3359cdd..5008e88 100644
+--- a/src/pcrewrap.hh
++++ b/src/pcrewrap.hh
+@@ -18,7 +18,7 @@
+ // definitions and so we don't actually expose it here. Unfortunately, this
+ // means we have to hope this pair of forward declarations will not change...
+ 
+-struct real_pcre;
++struct real_pcre8_or_16;
+ struct pcre_extra;
+ 
+ namespace pcre
+@@ -61,7 +61,7 @@ namespace pcre
+     regex & operator=(regex const &);
+ 
+     // data
+-    struct real_pcre const * basedat;
++    struct real_pcre8_or_16 const * basedat;
+     struct pcre_extra const * extradat;
+ 
+     // used by constructors
+-- 
+2.14.3
+
diff --git a/pkgs/by-name/mo/monotone/monotone-1.1-adapt-to-botan2.patch b/pkgs/by-name/mo/monotone/monotone-1.1-adapt-to-botan2.patch
new file mode 100644
index 000000000000..1df6a4717d5a
--- /dev/null
+++ b/pkgs/by-name/mo/monotone/monotone-1.1-adapt-to-botan2.patch
@@ -0,0 +1,15 @@
+Botan2 has switched the parameter order in encryption descriptions
+
+--- monotone-upstream/src/botan_glue.hh 2021-08-17 19:06:32.736753732 +0200
++++ monotone-patched/src/botan_glue.hh  2021-08-17 19:07:44.437750535 +0200
+@@ -45,7 +45,9 @@
+ // In Botan revision d8021f3e (back when it still used monotone) the name
+ // of SHA-1 changed to SHA-160.
+ const static char * PBE_PKCS5_KEY_FORMAT =
+-#if BOTAN_VERSION_CODE >= BOTAN_VERSION_CODE_FOR(1,11,0)
++#if BOTAN_VERSION_CODE >= BOTAN_VERSION_CODE_FOR(2,0,0)
++  "PBE-PKCS5v20(TripleDES/CBC,SHA-160)";
++#elif BOTAN_VERSION_CODE >= BOTAN_VERSION_CODE_FOR(1,11,0)
+   "PBE-PKCS5v20(SHA-160,TripleDES/CBC)";
+ #else
+   "PBE-PKCS5v20(SHA-1,TripleDES/CBC)";
diff --git a/pkgs/by-name/mo/monotone/monotone-1.1-gcc-14.patch b/pkgs/by-name/mo/monotone/monotone-1.1-gcc-14.patch
new file mode 100644
index 000000000000..a5b79b6d02fb
--- /dev/null
+++ b/pkgs/by-name/mo/monotone/monotone-1.1-gcc-14.patch
@@ -0,0 +1,17 @@
+Unsetting __STRICT_ANSI__ is not a supported configuration for gcc
+nowadays. gcc-14 started failing libstdc++ build as it uses gcc
+extensions without __STRICT_ANSI__: https://gcc.gnu.org/PR111824
+--- a/src/base.hh
++++ b/src/base.hh
+@@ -34,11 +34,6 @@
+ #define WIN32_LEAN_AND_MEAN
+ #endif
+ 
+-// Cygwin somehow enables strict ansi, which we don't want.
+-#ifdef __STRICT_ANSI__
+-#undef __STRICT_ANSI__
+-#endif
+-
+ #include <iosfwd>
+ #include <string>  // it would be nice if there were a <stringfwd>
+ 
diff --git a/pkgs/by-name/mo/monotone/package.nix b/pkgs/by-name/mo/monotone/package.nix
new file mode 100644
index 000000000000..6d745a221080
--- /dev/null
+++ b/pkgs/by-name/mo/monotone/package.nix
@@ -0,0 +1,119 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  boost,
+  zlib,
+  libidn,
+  lua,
+  pcre,
+  sqlite,
+  perl,
+  pkg-config,
+  expect,
+  less,
+  bzip2,
+  gmp,
+  openssl,
+  autoreconfHook,
+  texinfo,
+  fetchpatch,
+  callPackage,
+}:
+
+let
+  perlVersion = lib.getVersion perl;
+
+  botan = callPackage ./botan2.nix { enableForMonotone = true; };
+in
+
+assert perlVersion != "";
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "monotone";
+  version = "1.1-unstable-2021-05-01";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  #  src = fetchurl {
+  #    url = "http://monotone.ca/downloads/${version}/monotone-${version}.tar.bz2";
+  #    hash = "sha256-+Vz2CiLU5GG+ydDnL102CcmkV2+xzEX1U9AgLOLjjIg=";
+  #  };
+
+  # My mirror of upstream Monotone repository
+  # Could fetchmtn, but circular dependency; snapshot requested
+  # https://lists.nongnu.org/archive/html/monotone-devel/2021-05/msg00000.html
+  src = fetchFromGitHub {
+    owner = "7c6f434c";
+    repo = "monotone-mirror";
+    rev = "b30b0e1c16def043d2dad57d1467d5bfdecdb070";
+    hash = "sha256-rb5dWCGqwuzStwIbNlsUKbGjGvgQD3gaIyiMq9RG3sE=";
+  };
+
+  patches = [
+    ./monotone-1.1-Adapt-to-changes-in-pcre-8.42.patch
+    ./monotone-1.1-adapt-to-botan2.patch
+    (fetchpatch {
+      name = "rm-clang-float128-hack.patch";
+      url = "https://github.com/7c6f434c/monotone-mirror/commit/5f01a3a9326a8dbdae7fc911b208b7c319e5f456.patch";
+      revert = true;
+      hash = "sha256-7MjkzICYUDOBIgq6BSDq/CnGJgVl7gnx/rT0lshu8js=";
+    })
+    ./monotone-1.1-gcc-14.patch
+  ];
+
+  postPatch = ''
+    sed -e 's@/usr/bin/less@${less}/bin/less@' -i src/unix/terminal.cc
+  ''
+  + lib.optionalString (lib.versionAtLeast boost.version "1.73") ''
+    find . -type f -exec sed -i \
+      -e 's/ E(/ internal_E(/g' \
+      -e 's/{E(/{internal_E(/g' \
+      {} +
+  '';
+
+  env.CXXFLAGS = " --std=c++11 ";
+
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+    texinfo
+  ];
+  buildInputs = [
+    boost
+    zlib
+    botan
+    libidn
+    lua
+    pcre
+    sqlite
+    expect
+    openssl
+    gmp
+    bzip2
+    perl
+  ];
+
+  postInstall = ''
+    mkdir -p $out/share/monotone-${finalAttrs.version}
+    cp -rv contrib/ $out/share/monotone-${finalAttrs.version}/contrib
+    mkdir -p $out/${perl.libPrefix}/${perlVersion}
+    cp -v contrib/Monotone.pm $out/${perl.libPrefix}/${perlVersion}
+
+    patchShebangs "$out/share/monotone"
+    patchShebangs "$out/share/monotone-${finalAttrs.version}"
+
+    find "$out"/share/{doc/monotone,monotone-${finalAttrs.version}}/contrib/ -type f | xargs sed -e 's@! */usr/bin/@!/usr/bin/env @; s@! */bin/bash@!/usr/bin/env bash@' -i
+  '';
+
+  #doCheck = true; # some tests fail (and they take VERY long)
+
+  meta = {
+    description = "Free distributed version control system";
+    homepage = "https://github.com/7c6f434c/monotone-mirror";
+    maintainers = [ lib.maintainers.raskin ];
+    platforms = lib.platforms.unix;
+    license = lib.licenses.gpl2Plus;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5cecfaa6753a..d9818226307e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9029,8 +9029,6 @@ with pkgs;
 
   mercurialFull = mercurial.override { fullBuild = true; };
 
-  monotone = callPackage ../applications/version-management/monotone { };
-
   mopidyPackages = recurseIntoAttrs (
     callPackages ../applications/audio/mopidy {
       python = python3;
