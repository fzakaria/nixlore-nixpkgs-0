From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] dovecot_2_4: init at 2.4.2
Date: Mon, 09 Feb 2026 09:59:47 +0000
Message-ID: <488676.patch.b205effddc3b@nixpkgs.nixlore.dev>
In-Reply-To: <488676@nixpkgs.nixlore.dev>
References: <488676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488676/commits/b205effddc3b00f60148193a1be4d71332c7d5ca
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jappie3 <jappie3+git@jappie.dev>
---
 pkgs/by-name/do/dovecot/2.3.nix     |  18 +++
 pkgs/by-name/do/dovecot/2.4.nix     |   8 +
 pkgs/by-name/do/dovecot/generic.nix | 223 ++++++++++++++++++++++++++++
 pkgs/by-name/do/dovecot/package.nix | 209 --------------------------
 pkgs/top-level/all-packages.nix     |   4 +
 5 files changed, 253 insertions(+), 209 deletions(-)
 create mode 100644 pkgs/by-name/do/dovecot/2.3.nix
 create mode 100644 pkgs/by-name/do/dovecot/2.4.nix
 create mode 100644 pkgs/by-name/do/dovecot/generic.nix
 delete mode 100644 pkgs/by-name/do/dovecot/package.nix

diff --git a/pkgs/by-name/do/dovecot/2.3.nix b/pkgs/by-name/do/dovecot/2.3.nix
new file mode 100644
index 000000000000..3b8ad371034e
--- /dev/null
+++ b/pkgs/by-name/do/dovecot/2.3.nix
@@ -0,0 +1,18 @@
+import ./generic.nix {
+  version = "2.3.21.1";
+  hash = "sha256-1THBB401r6AnZbnHGhIq+o+nR8v94O0mIX68Pv0miiE=";
+  patches = fetchpatch: [
+    # Fix loading extended modules.
+    ./load-extended-modules.patch
+    # fix openssl 3.0 compatibility
+    (fetchpatch {
+      url = "https://salsa.debian.org/debian/dovecot/-/raw/debian/1%252.3.19.1+dfsg1-2/debian/patches/Support-openssl-3.0.patch";
+      hash = "sha256-PbBB1jIY3jIC8Js1NY93zkV0gISGUq7Nc67Ul5tN7sw=";
+    })
+    (fetchpatch {
+      name = "dovecot-test-data-stack-drop-bogus-assertion.patch";
+      url = "https://github.com/dovecot/core/commit/9f642dd868db6e7401f24e4fb4031b5bdca8aae7.patch";
+      hash = "sha256-dAX80dRqOba9Fkzl11ChYJ6vqcgfkaw/o+TOQKCnnns=";
+    })
+  ];
+}
diff --git a/pkgs/by-name/do/dovecot/2.4.nix b/pkgs/by-name/do/dovecot/2.4.nix
new file mode 100644
index 000000000000..388cb6101cc4
--- /dev/null
+++ b/pkgs/by-name/do/dovecot/2.4.nix
@@ -0,0 +1,8 @@
+import ./generic.nix {
+  version = "2.4.2";
+  hash = "sha256-uOW0gOernPRb+3fkupTISiQ34An0HEMFrdH0mjmFLKQ=";
+  patches = _: [
+    # Fix loading extended modules.
+    ./load-extended-modules.patch
+  ];
+}
diff --git a/pkgs/by-name/do/dovecot/generic.nix b/pkgs/by-name/do/dovecot/generic.nix
new file mode 100644
index 000000000000..f57ed92c4f0c
--- /dev/null
+++ b/pkgs/by-name/do/dovecot/generic.nix
@@ -0,0 +1,223 @@
+{
+  version,
+  hash,
+  patches,
+}:
+{
+  stdenv,
+  lib,
+  fetchzip,
+  flex,
+  bison,
+  perl,
+  pkg-config,
+  systemd,
+  openssl,
+  bzip2,
+  lz4,
+  zlib,
+  zstd,
+  xz,
+  inotify-tools,
+  pam,
+  libcap,
+  coreutils,
+  clucene-core_2,
+  icu75,
+  libexttextcat,
+  libsodium,
+  libxcrypt,
+  libstemmer,
+  cyrus_sasl,
+  nixosTests,
+  fetchpatch,
+  rpcsvc-proto,
+  libtirpc,
+  withApparmor ? false,
+  libapparmor,
+  withLDAP ? true,
+  openldap,
+  withPCRE2 ? lib.strings.versionAtLeast version "2.4",
+  pcre2,
+  withUnwind ? false,
+  libunwind,
+  # Auth modules
+  withMySQL ? false,
+  libmysqlclient,
+  withPgSQL ? false,
+  libpq,
+  withSQLite ? true,
+  sqlite,
+  withLua ? false,
+  lua5_3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dovecot";
+  inherit version;
+
+  nativeBuildInputs = [
+    flex
+    bison
+    perl
+    pkg-config
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isDarwin) [ rpcsvc-proto ];
+
+  buildInputs = [
+    openssl
+    bzip2
+    lz4
+    zlib
+    zstd
+    xz
+    clucene-core_2
+    icu75
+    libexttextcat
+    libsodium
+    libxcrypt
+    libstemmer
+    cyrus_sasl.dev
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux) [
+    systemd
+    pam
+    libcap
+    inotify-tools
+  ]
+  ++ lib.optional (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isDarwin) libtirpc
+  ++ lib.optional withApparmor libapparmor
+  ++ lib.optional withLDAP openldap
+  ++ lib.optional withPCRE2 pcre2
+  ++ lib.optional withUnwind libunwind
+  ++ lib.optional withMySQL libmysqlclient
+  ++ lib.optional withPgSQL libpq
+  ++ lib.optional withSQLite sqlite
+  ++ lib.optional withLua lua5_3;
+
+  src = fetchzip {
+    url = "https://dovecot.org/releases/${lib.versions.majorMinor finalAttrs.version}/dovecot-${finalAttrs.version}.tar.gz";
+    inherit hash;
+  };
+
+  enableParallelBuilding = true;
+
+  postConfigure = lib.optionalString (lib.strings.versionAtLeast version "2.4") ''
+    substituteInPlace src/lib-regex/Makefile --replace-fail \
+      "test_regex_DEPENDENCIES = libdregex.la \$(LIBPCRE_LIBS)" \
+      "test_regex_DEPENDENCIES = libdregex.la"
+  '';
+
+  postPatch = ''
+    sed -i -E \
+      -e 's!/bin/sh\b!${stdenv.shell}!g' \
+      -e 's!([^[:alnum:]/_-])/bin/([[:alnum:]]+)\b!\1${coreutils}/bin/\2!g' \
+      -e 's!([^[:alnum:]/_-])(head|sleep|cat)\b!\1${coreutils}/bin/\2!g' \
+      src/lib-program-client/test-program-client-local.c
+
+    patchShebangs src/lib-smtp/test-bin/*.sh
+    sed -i -s -E 's!\bcat\b!${coreutils}/bin/cat!g' src/lib-smtp/test-bin/*.sh
+
+    patchShebangs src/config/settings-get.pl
+  ''
+  + (
+    let
+      filePath =
+        if lib.strings.versionAtLeast version "2.4" then
+          "src/lib-auth/test-password-scheme.c"
+        else
+          "src/auth/test-libpassword.c";
+    in
+    ''
+      # DES-encrypted passwords are not supported by Nixpkgs anymore
+      sed '/test_password_scheme("CRYPT"/d' -i ${filePath}
+    ''
+  )
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    export systemdsystemunitdir=$out/etc/systemd/system
+  '';
+
+  # We need this for sysconfdir, see remark below.
+  installFlags = [ "DESTDIR=$(out)" ];
+
+  postInstall = ''
+    cp -r $out/$out/* $out
+    rm -rf $out/$(echo "$out" | cut -d "/" -f2)
+  '';
+
+  patches =
+    (patches fetchpatch)
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # fix timespec calls
+      ./timespec.patch
+    ];
+
+  configureFlags = [
+    # It will hardcode this for /var/lib/dovecot.
+    # http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=626211
+    "--localstatedir=/var"
+    # We need this so utilities default to reading /etc/dovecot/dovecot.conf file.
+    "--sysconfdir=/etc"
+    "--with-moduledir=${placeholder "out"}/lib/dovecot/modules"
+    "--with-ssl=openssl"
+    "--with-zlib"
+    "--with-bzlib"
+    "--with-lz4"
+    "--with-lucene"
+    "--with-icu"
+    "--with-textcat"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    "i_cv_epoll_works=${lib.boolToYesNo stdenv.hostPlatform.isLinux}"
+    "i_cv_posix_fallocate_works=${lib.boolToYesNo stdenv.hostPlatform.isDarwin}"
+    "i_cv_inotify_works=${lib.boolToYesNo stdenv.hostPlatform.isLinux}"
+    "i_cv_signed_size_t=no"
+    "i_cv_signed_time_t=yes"
+    "i_cv_c99_vsnprintf=yes"
+    "lib_cv_va_copy=yes"
+    "i_cv_mmap_plays_with_write=yes"
+    "i_cv_gmtime_max_time_t=${toString stdenv.hostPlatform.parsed.cpu.bits}"
+    "i_cv_signed_time_t=yes"
+    "i_cv_fd_passing=yes"
+    "lib_cv_va_copy=yes"
+    "lib_cv___va_copy=yes"
+    "lib_cv_va_val_copy=yes"
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux "--with-systemd"
+  ++ lib.optional stdenv.hostPlatform.isDarwin "--enable-static"
+  ++ lib.optional withLDAP "--with-ldap"
+  ++ lib.optional withPCRE2 "--with-pcre2"
+  ++ lib.optional withLua "--with-lua"
+  ++ lib.optional withMySQL "--with-mysql"
+  ++ lib.optional withPgSQL "--with-pgsql"
+  ++ lib.optional withSQLite "--with-sqlite";
+
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  strictDeps = true;
+
+  meta = {
+    homepage = "https://dovecot.org/";
+    description = "Open source IMAP and POP3 email server written with security primarily in mind";
+    license = with lib.licenses; [
+      mit
+      publicDomain
+      lgpl21Only
+      bsd3
+      bsdOriginal
+    ];
+    mainProgram = "dovecot";
+    maintainers = with lib.maintainers; [
+      das_j
+      fpletz
+      helsinki-Jo
+      jappie3
+      prince213
+    ];
+    platforms = lib.platforms.unix;
+  };
+  passthru.tests = {
+    opensmtpd-interaction = nixosTests.opensmtpd;
+    inherit (nixosTests) dovecot;
+  };
+})
diff --git a/pkgs/by-name/do/dovecot/package.nix b/pkgs/by-name/do/dovecot/package.nix
deleted file mode 100644
index de811df59304..000000000000
--- a/pkgs/by-name/do/dovecot/package.nix
+++ /dev/null
@@ -1,209 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  flex,
-  bison,
-  perl,
-  pkg-config,
-  systemd,
-  openssl,
-  bzip2,
-  lz4,
-  zlib,
-  zstd,
-  xz,
-  inotify-tools,
-  pam,
-  libcap,
-  coreutils,
-  clucene-core_2,
-  icu75,
-  libexttextcat,
-  libsodium,
-  libxcrypt,
-  libstemmer,
-  cyrus_sasl,
-  nixosTests,
-  fetchpatch,
-  rpcsvc-proto,
-  libtirpc,
-  withApparmor ? false,
-  libapparmor,
-  withLDAP ? true,
-  openldap,
-  withUnwind ? false,
-  libunwind,
-  # Auth modules
-  withMySQL ? false,
-  libmysqlclient,
-  withPgSQL ? false,
-  libpq,
-  withSQLite ? true,
-  sqlite,
-  withLua ? false,
-  lua5_3,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "dovecot";
-  version = "2.3.21.1";
-
-  nativeBuildInputs = [
-    flex
-    bison
-    perl
-    pkg-config
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isDarwin) [ rpcsvc-proto ];
-
-  buildInputs = [
-    openssl
-    bzip2
-    lz4
-    zlib
-    zstd
-    xz
-    clucene-core_2
-    icu75
-    libexttextcat
-    libsodium
-    libxcrypt
-    libstemmer
-    cyrus_sasl.dev
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux) [
-    systemd
-    pam
-    libcap
-    inotify-tools
-  ]
-  ++ lib.optional (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isDarwin) libtirpc
-  ++ lib.optional withApparmor libapparmor
-  ++ lib.optional withLDAP openldap
-  ++ lib.optional withUnwind libunwind
-  ++ lib.optional withMySQL libmysqlclient
-  ++ lib.optional withPgSQL libpq
-  ++ lib.optional withSQLite sqlite
-  ++ lib.optional withLua lua5_3;
-
-  src = fetchurl {
-    url = "https://dovecot.org/releases/${lib.versions.majorMinor finalAttrs.version}/dovecot-${finalAttrs.version}.tar.gz";
-    hash = "sha256-LZCheMQpdhEIi/farlSSo7w9WrYyjDoDLrQl0sJJCX4=";
-  };
-
-  enableParallelBuilding = true;
-
-  postPatch = ''
-    sed -i -E \
-      -e 's!/bin/sh\b!${stdenv.shell}!g' \
-      -e 's!([^[:alnum:]/_-])/bin/([[:alnum:]]+)\b!\1${coreutils}/bin/\2!g' \
-      -e 's!([^[:alnum:]/_-])(head|sleep|cat)\b!\1${coreutils}/bin/\2!g' \
-      src/lib-program-client/test-program-client-local.c
-
-    patchShebangs src/lib-smtp/test-bin/*.sh
-    sed -i -s -E 's!\bcat\b!${coreutils}/bin/cat!g' src/lib-smtp/test-bin/*.sh
-
-    patchShebangs src/config/settings-get.pl
-
-    # DES-encrypted passwords are not supported by NixPkgs anymore
-    sed '/test_password_scheme("CRYPT"/d' -i src/auth/test-libpassword.c
-  ''
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
-    export systemdsystemunitdir=$out/etc/systemd/system
-  '';
-
-  # We need this for sysconfdir, see remark below.
-  installFlags = [ "DESTDIR=$(out)" ];
-
-  postInstall = ''
-    cp -r $out/$out/* $out
-    rm -rf $out/$(echo "$out" | cut -d "/" -f2)
-  '';
-
-  patches = [
-    # Fix loading extended modules.
-    ./load-extended-modules.patch
-    # fix openssl 3.0 compatibility
-    (fetchpatch {
-      url = "https://salsa.debian.org/debian/dovecot/-/raw/debian/1%252.3.19.1+dfsg1-2/debian/patches/Support-openssl-3.0.patch";
-      hash = "sha256-PbBB1jIY3jIC8Js1NY93zkV0gISGUq7Nc67Ul5tN7sw=";
-    })
-    # Fix build with gcc15
-    (fetchpatch {
-      name = "dovecot-test-data-stack-drop-bogus-assertion.patch";
-      url = "https://github.com/dovecot/core/commit/9f642dd868db6e7401f24e4fb4031b5bdca8aae7.patch";
-      hash = "sha256-dAX80dRqOba9Fkzl11ChYJ6vqcgfkaw/o+TOQKCnnns=";
-    })
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # fix timespec calls
-    ./timespec.patch
-  ];
-
-  configureFlags = [
-    # It will hardcode this for /var/lib/dovecot.
-    # http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=626211
-    "--localstatedir=/var"
-    # We need this so utilities default to reading /etc/dovecot/dovecot.conf file.
-    "--sysconfdir=/etc"
-    "--with-moduledir=${placeholder "out"}/lib/dovecot/modules"
-    "--with-ssl=openssl"
-    "--with-zlib"
-    "--with-bzlib"
-    "--with-lz4"
-    "--with-lucene"
-    "--with-icu"
-    "--with-textcat"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-    "i_cv_epoll_works=${lib.boolToYesNo stdenv.hostPlatform.isLinux}"
-    "i_cv_posix_fallocate_works=${lib.boolToYesNo stdenv.hostPlatform.isDarwin}"
-    "i_cv_inotify_works=${lib.boolToYesNo stdenv.hostPlatform.isLinux}"
-    "i_cv_signed_size_t=no"
-    "i_cv_signed_time_t=yes"
-    "i_cv_c99_vsnprintf=yes"
-    "lib_cv_va_copy=yes"
-    "i_cv_mmap_plays_with_write=yes"
-    "i_cv_gmtime_max_time_t=${toString stdenv.hostPlatform.parsed.cpu.bits}"
-    "i_cv_signed_time_t=yes"
-    "i_cv_fd_passing=yes"
-    "lib_cv_va_copy=yes"
-    "lib_cv___va_copy=yes"
-    "lib_cv_va_val_copy=yes"
-  ]
-  ++ lib.optional stdenv.hostPlatform.isLinux "--with-systemd"
-  ++ lib.optional stdenv.hostPlatform.isDarwin "--enable-static"
-  ++ lib.optional withLDAP "--with-ldap"
-  ++ lib.optional withLua "--with-lua"
-  ++ lib.optional withMySQL "--with-mysql"
-  ++ lib.optional withPgSQL "--with-pgsql"
-  ++ lib.optional withSQLite "--with-sqlite";
-
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  strictDeps = true;
-
-  meta = {
-    homepage = "https://dovecot.org/";
-    description = "Open source IMAP and POP3 email server written with security primarily in mind";
-    license = with lib.licenses; [
-      mit
-      publicDomain
-      lgpl21Only
-      bsd3
-      bsdOriginal
-    ];
-    mainProgram = "dovecot";
-    maintainers = with lib.maintainers; [
-      das_j
-      fpletz
-      helsinki-Jo
-    ];
-    platforms = lib.platforms.unix;
-  };
-  passthru.tests = {
-    opensmtpd-interaction = nixosTests.opensmtpd;
-    inherit (nixosTests) dovecot;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 32ff1d1662c4..1d82bd0084a5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8098,6 +8098,10 @@ with pkgs;
 
   dodgy = with python3Packages; toPythonApplication dodgy;
 
+  dovecot_2_3 = callPackage ../by-name/do/dovecot/2.3.nix { };
+  dovecot_2_4 = callPackage ../by-name/do/dovecot/2.4.nix { };
+  dovecot = dovecot_2_4;
+
   inherit (callPackages ../servers/firebird { })
     firebird_4
     firebird_3
