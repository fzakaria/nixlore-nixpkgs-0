From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sssd: migrate to by-name
Date: Tue, 03 Mar 2026 16:15:03 +0000
Message-ID: <496259.patch.568c11e3a108@nixpkgs.nixlore.dev>
In-Reply-To: <496259@nixpkgs.nixlore.dev>
References: <496259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496259/commits/568c11e3a1086be8d377f1ead8b20661a483468e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ss/sssd/fix-kerberos-version.patch        |  14 +
 pkgs/by-name/ss/sssd/package.nix              | 251 ++++++++++++++++++
 pkgs/os-specific/linux/sssd/default.nix       | 249 -----------------
 .../linux/sssd/fix-kerberos-version.patch     |  14 -
 pkgs/top-level/all-packages.nix               |   5 -
 5 files changed, 265 insertions(+), 268 deletions(-)
 create mode 100644 pkgs/by-name/ss/sssd/fix-kerberos-version.patch
 create mode 100644 pkgs/by-name/ss/sssd/package.nix
 delete mode 100644 pkgs/os-specific/linux/sssd/default.nix
 delete mode 100644 pkgs/os-specific/linux/sssd/fix-kerberos-version.patch

diff --git a/pkgs/by-name/ss/sssd/fix-kerberos-version.patch b/pkgs/by-name/ss/sssd/fix-kerberos-version.patch
new file mode 100644
index 000000000000..3634f96a0f4a
--- /dev/null
+++ b/pkgs/by-name/ss/sssd/fix-kerberos-version.patch
@@ -0,0 +1,14 @@
+diff --git a/src/external/pac_responder.m4 b/src/external/pac_responder.m4
+index 9072718..3501b6b 100644
+--- a/src/external/pac_responder.m4
++++ b/src/external/pac_responder.m4
+@@ -23,7 +23,8 @@ then
+         Kerberos\ 5\ release\ 1.18* | \
+         Kerberos\ 5\ release\ 1.19* | \
+         Kerberos\ 5\ release\ 1.20* | \
+-        Kerberos\ 5\ release\ 1.21*)
++        Kerberos\ 5\ release\ 1.21* | \
++        Kerberos\ 5\ release\ 1.22*)
+             krb5_version_ok=yes
+             AC_MSG_RESULT([yes])
+             ;;
diff --git a/pkgs/by-name/ss/sssd/package.nix b/pkgs/by-name/ss/sssd/package.nix
new file mode 100644
index 000000000000..8a4acc859ec4
--- /dev/null
+++ b/pkgs/by-name/ss/sssd/package.nix
@@ -0,0 +1,251 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  makeWrapper,
+  glibc,
+  adcli,
+  augeas,
+  dnsutils,
+  c-ares,
+  curl,
+  cyrus_sasl,
+  ding-libs,
+  libnl,
+  libunistring,
+  nss,
+  samba,
+  nfs-utils,
+  doxygen,
+  python3,
+  pam,
+  popt,
+  talloc,
+  tdb,
+  tevent,
+  pkg-config,
+  ldb,
+  openldap,
+  pcre2,
+  libkrb5,
+  libcap,
+  cifs-utils,
+  glib,
+  keyutils,
+  dbus,
+  fakeroot,
+  libxslt,
+  libxml2,
+  libuuid,
+  systemd,
+  nspr,
+  check,
+  cmocka,
+  uid_wrapper,
+  p11-kit,
+  nss_wrapper,
+  ncurses,
+  perlPackages,
+  jansson,
+  jose,
+  docbook_xsl,
+  docbook_xml_dtd_45,
+  testers,
+  versionCheckHook,
+  nix-update-script,
+  nixosTests,
+  withSudo ? false,
+}:
+
+let
+  docbookFiles = "${docbook_xsl}/share/xml/docbook-xsl/catalog.xml:${docbook_xml_dtd_45}/xml/dtd/docbook/catalog.xml";
+  # NOTE: freeipa and sssd need to be built with the same version of python
+  inherit (perlPackages) Po4a;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sssd";
+  version = "2.12.0";
+
+  src = fetchFromGitHub {
+    owner = "SSSD";
+    repo = "sssd";
+    tag = finalAttrs.version;
+    hash = "sha256-9F+D7qZKwnP1U0zJbvzy0f7dQSKkfgJrewDJ4p+Svgk=";
+  };
+
+  patches = [
+    # Keep in mind to check /src/external/pac_responder.m4 for Kerberos compatibility before update Kerberos !!!
+    # Fix Kerberos Support version for PAC responder
+    #./fix-kerberos-version.patch
+  ];
+
+  postPatch = ''
+    patchShebangs ./sbus_generate.sh.in
+  '';
+
+  outputs = [
+    "out"
+    "dev"
+    "man"
+  ];
+  separateDebugInfo = true;
+
+  # Something is looking for <libxml/foo.h> instead of <libxml2/libxml/foo.h>
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-DRENEWAL_PROG_PATH=\"${adcli}/bin/adcli\""
+    "-I${libxml2.dev}/include/libxml2"
+  ];
+
+  preConfigure = ''
+    export SGML_CATALOG_FILES="${docbookFiles}"
+    export PATH=$PATH:${openldap}/libexec
+
+    configureFlagsArray=(
+      --prefix=$out
+      --sysconfdir=/etc
+      --localstatedir=/var
+      --enable-pammoddir=$out/lib/security
+      --with-os=fedora
+      --with-pid-path=/run
+      --with-python3-bindings
+      --with-syslog=journald
+      --with-initscript=systemd
+      --without-selinux
+      --without-semanage
+      --with-xml-catalog-path=''${SGML_CATALOG_FILES%%:*}
+      --with-ldb-lib-dir=$out/modules/ldb
+      --with-nscd=${glibc.bin}/sbin/nscd
+      --with-sssd-user=root
+      --with-ldb-modules-path="${placeholder "out"}/modules/ldb:${ldb}/modules/ldb"
+    )
+  ''
+  + lib.optionalString withSudo ''
+    configureFlagsArray+=("--with-sudo")
+  '';
+
+  enableParallelBuilding = true;
+  # Disable parallel install due to missing depends:
+  #   libtool:   error: error: relink '_py3sss.la' with the above command before installing i
+  enableParallelInstalling = false;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    makeWrapper
+    pkg-config
+    doxygen
+  ];
+
+  buildInputs = [
+    augeas
+    dnsutils
+    c-ares
+    curl
+    cyrus_sasl
+    ding-libs
+    libcap
+    libnl
+    libunistring
+    nss
+    samba
+    nfs-utils
+    p11-kit
+    (python3.withPackages (
+      p: with p; [
+        setuptools
+        distutils
+        python-ldap
+      ]
+    ))
+    popt
+    talloc
+    tdb
+    tevent
+    ldb
+    pam
+    openldap
+    pcre2
+    libkrb5
+    cifs-utils
+    glib
+    keyutils
+    dbus
+    fakeroot
+    libxslt
+    libxml2
+    libuuid
+    systemd
+    nspr
+    check
+    cmocka
+    uid_wrapper
+    nss_wrapper
+    ncurses
+    Po4a
+    jansson
+    jose
+  ];
+
+  makeFlags = [
+    "SGML_CATALOG_FILES=${docbookFiles}"
+  ];
+
+  installFlags = [
+    "sysconfdir=$(out)/etc"
+    "localstatedir=$(out)/var"
+    "pidpath=$(out)/run"
+    "sss_statedir=$(out)/var/lib/sss"
+    "logpath=$(out)/var/log/sssd"
+    "pubconfpath=$(out)/var/lib/sss/pubconf"
+    "dbpath=$(out)/var/lib/sss/db"
+    "mcpath=$(out)/var/lib/sss/mc"
+    "pipepath=$(out)/var/lib/sss/pipes"
+    "gpocachepath=$(out)/var/lib/sss/gpo_cache"
+    "secdbpath=$(out)/var/lib/sss/secrets"
+    "initdir=$(out)/rc.d/init"
+  ];
+
+  postInstall = ''
+    rm -rf "$out"/run
+    rm -rf "$out"/rc.d
+    rm -f "$out"/modules/ldb/memberof.la
+    find "$out" -depth -type d -exec rmdir --ignore-fail-on-non-empty {} \;
+  '';
+
+  postFixup = ''
+    for f in $out/bin/sss{ctl,_cache,_debuglevel,_override,_seed}; do
+      wrapProgram $f --prefix LDB_MODULES_PATH : $out/modules/ldb
+    done
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru = {
+    tests = {
+      inherit (nixosTests) sssd-ldap sssd-legacy-config;
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "System Security Services Daemon";
+    homepage = "https://sssd.io/";
+    changelog = "https://sssd.io/release-notes/sssd-${finalAttrs.version}.html";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      illustris
+      liberodark
+    ];
+    pkgConfigModules = [
+      "ipa_hbac"
+      "sss_certmap"
+      "sss_idmap"
+      "sss_nss_idmap"
+    ];
+  };
+})
diff --git a/pkgs/os-specific/linux/sssd/default.nix b/pkgs/os-specific/linux/sssd/default.nix
deleted file mode 100644
index fa7ddbd97817..000000000000
--- a/pkgs/os-specific/linux/sssd/default.nix
+++ /dev/null
@@ -1,249 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  makeWrapper,
-  glibc,
-  adcli,
-  augeas,
-  dnsutils,
-  c-ares,
-  curl,
-  cyrus_sasl,
-  ding-libs,
-  libnl,
-  libunistring,
-  nss,
-  samba,
-  nfs-utils,
-  doxygen,
-  python3,
-  pam,
-  popt,
-  talloc,
-  tdb,
-  tevent,
-  pkg-config,
-  ldb,
-  openldap,
-  pcre2,
-  libkrb5,
-  libcap,
-  cifs-utils,
-  glib,
-  keyutils,
-  dbus,
-  fakeroot,
-  libxslt,
-  libxml2,
-  libuuid,
-  systemd,
-  nspr,
-  check,
-  cmocka,
-  uid_wrapper,
-  p11-kit,
-  nss_wrapper,
-  ncurses,
-  Po4a,
-  jansson,
-  jose,
-  docbook_xsl,
-  docbook_xml_dtd_45,
-  testers,
-  versionCheckHook,
-  nix-update-script,
-  nixosTests,
-  withSudo ? false,
-}:
-
-let
-  docbookFiles = "${docbook_xsl}/share/xml/docbook-xsl/catalog.xml:${docbook_xml_dtd_45}/xml/dtd/docbook/catalog.xml";
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "sssd";
-  version = "2.12.0";
-
-  src = fetchFromGitHub {
-    owner = "SSSD";
-    repo = "sssd";
-    tag = finalAttrs.version;
-    hash = "sha256-9F+D7qZKwnP1U0zJbvzy0f7dQSKkfgJrewDJ4p+Svgk=";
-  };
-
-  patches = [
-    # Keep in mind to check /src/external/pac_responder.m4 for Kerberos compatibility before update Kerberos !!!
-    # Fix Kerberos Support version for PAC responder
-    #./fix-kerberos-version.patch
-  ];
-
-  postPatch = ''
-    patchShebangs ./sbus_generate.sh.in
-  '';
-
-  outputs = [
-    "out"
-    "dev"
-    "man"
-  ];
-  separateDebugInfo = true;
-
-  # Something is looking for <libxml/foo.h> instead of <libxml2/libxml/foo.h>
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-DRENEWAL_PROG_PATH=\"${adcli}/bin/adcli\""
-    "-I${libxml2.dev}/include/libxml2"
-  ];
-
-  preConfigure = ''
-    export SGML_CATALOG_FILES="${docbookFiles}"
-    export PATH=$PATH:${openldap}/libexec
-
-    configureFlagsArray=(
-      --prefix=$out
-      --sysconfdir=/etc
-      --localstatedir=/var
-      --enable-pammoddir=$out/lib/security
-      --with-os=fedora
-      --with-pid-path=/run
-      --with-python3-bindings
-      --with-syslog=journald
-      --with-initscript=systemd
-      --without-selinux
-      --without-semanage
-      --with-xml-catalog-path=''${SGML_CATALOG_FILES%%:*}
-      --with-ldb-lib-dir=$out/modules/ldb
-      --with-nscd=${glibc.bin}/sbin/nscd
-      --with-sssd-user=root
-      --with-ldb-modules-path="${placeholder "out"}/modules/ldb:${ldb}/modules/ldb"
-    )
-  ''
-  + lib.optionalString withSudo ''
-    configureFlagsArray+=("--with-sudo")
-  '';
-
-  enableParallelBuilding = true;
-  # Disable parallel install due to missing depends:
-  #   libtool:   error: error: relink '_py3sss.la' with the above command before installing i
-  enableParallelInstalling = false;
-
-  nativeBuildInputs = [
-    autoreconfHook
-    makeWrapper
-    pkg-config
-    doxygen
-  ];
-
-  buildInputs = [
-    augeas
-    dnsutils
-    c-ares
-    curl
-    cyrus_sasl
-    ding-libs
-    libcap
-    libnl
-    libunistring
-    nss
-    samba
-    nfs-utils
-    p11-kit
-    (python3.withPackages (
-      p: with p; [
-        setuptools
-        distutils
-        python-ldap
-      ]
-    ))
-    popt
-    talloc
-    tdb
-    tevent
-    ldb
-    pam
-    openldap
-    pcre2
-    libkrb5
-    cifs-utils
-    glib
-    keyutils
-    dbus
-    fakeroot
-    libxslt
-    libxml2
-    libuuid
-    systemd
-    nspr
-    check
-    cmocka
-    uid_wrapper
-    nss_wrapper
-    ncurses
-    Po4a
-    jansson
-    jose
-  ];
-
-  makeFlags = [
-    "SGML_CATALOG_FILES=${docbookFiles}"
-  ];
-
-  installFlags = [
-    "sysconfdir=$(out)/etc"
-    "localstatedir=$(out)/var"
-    "pidpath=$(out)/run"
-    "sss_statedir=$(out)/var/lib/sss"
-    "logpath=$(out)/var/log/sssd"
-    "pubconfpath=$(out)/var/lib/sss/pubconf"
-    "dbpath=$(out)/var/lib/sss/db"
-    "mcpath=$(out)/var/lib/sss/mc"
-    "pipepath=$(out)/var/lib/sss/pipes"
-    "gpocachepath=$(out)/var/lib/sss/gpo_cache"
-    "secdbpath=$(out)/var/lib/sss/secrets"
-    "initdir=$(out)/rc.d/init"
-  ];
-
-  postInstall = ''
-    rm -rf "$out"/run
-    rm -rf "$out"/rc.d
-    rm -f "$out"/modules/ldb/memberof.la
-    find "$out" -depth -type d -exec rmdir --ignore-fail-on-non-empty {} \;
-  '';
-
-  postFixup = ''
-    for f in $out/bin/sss{ctl,_cache,_debuglevel,_override,_seed}; do
-      wrapProgram $f --prefix LDB_MODULES_PATH : $out/modules/ldb
-    done
-  '';
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  doInstallCheck = true;
-
-  passthru = {
-    tests = {
-      inherit (nixosTests) sssd-ldap sssd-legacy-config;
-      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    };
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "System Security Services Daemon";
-    homepage = "https://sssd.io/";
-    changelog = "https://sssd.io/release-notes/sssd-${finalAttrs.version}.html";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      illustris
-      liberodark
-    ];
-    pkgConfigModules = [
-      "ipa_hbac"
-      "sss_certmap"
-      "sss_idmap"
-      "sss_nss_idmap"
-    ];
-  };
-})
diff --git a/pkgs/os-specific/linux/sssd/fix-kerberos-version.patch b/pkgs/os-specific/linux/sssd/fix-kerberos-version.patch
deleted file mode 100644
index 3634f96a0f4a..000000000000
--- a/pkgs/os-specific/linux/sssd/fix-kerberos-version.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/src/external/pac_responder.m4 b/src/external/pac_responder.m4
-index 9072718..3501b6b 100644
---- a/src/external/pac_responder.m4
-+++ b/src/external/pac_responder.m4
-@@ -23,7 +23,8 @@ then
-         Kerberos\ 5\ release\ 1.18* | \
-         Kerberos\ 5\ release\ 1.19* | \
-         Kerberos\ 5\ release\ 1.20* | \
--        Kerberos\ 5\ release\ 1.21*)
-+        Kerberos\ 5\ release\ 1.21* | \
-+        Kerberos\ 5\ release\ 1.22*)
-             krb5_version_ok=yes
-             AC_MSG_RESULT([yes])
-             ;;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b7dd32a0c162..8e1cbd4ffd8f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3568,11 +3568,6 @@ with pkgs;
     libsForQt5.callPackage ../tools/networking/globalprotect-openconnect
       { };
 
-  sssd = callPackage ../os-specific/linux/sssd {
-    # NOTE: freeipa and sssd need to be built with the same version of python
-    inherit (perlPackages) Po4a;
-  };
-
   buildWasmBindgenCli = callPackage ../build-support/wasm-bindgen-cli { };
 
   woodpecker-agent = callPackage ../development/tools/continuous-integration/woodpecker/agent.nix { };
