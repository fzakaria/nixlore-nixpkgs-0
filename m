From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/24] public-inbox: migrate to by-name, add IOSocketSocks
Date: Mon, 27 Apr 2026 13:46:19 +0000
Message-ID: <514031.patch.693566912c98@nixpkgs.nixlore.dev>
In-Reply-To: <514031@nixpkgs.nixlore.dev>
References: <514031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514031/commits/693566912c988b00313ae57fa87153858b9d603e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/public-inbox/package.nix   | 170 ++++++++++++++++++
 pkgs/servers/mail/public-inbox/default.nix | 191 ---------------------
 pkgs/top-level/all-packages.nix            |   2 -
 3 files changed, 170 insertions(+), 193 deletions(-)
 create mode 100644 pkgs/by-name/pu/public-inbox/package.nix
 delete mode 100644 pkgs/servers/mail/public-inbox/default.nix

diff --git a/pkgs/by-name/pu/public-inbox/package.nix b/pkgs/by-name/pu/public-inbox/package.nix
new file mode 100644
index 000000000000..281027789332
--- /dev/null
+++ b/pkgs/by-name/pu/public-inbox/package.nix
@@ -0,0 +1,170 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  makeWrapper,
+  nixosTests,
+  perlPackages,
+  coreutils,
+  curl,
+  git,
+  gnumake,
+  highlight,
+  libgit2,
+  libxcrypt,
+  man,
+  openssl,
+  pkg-config,
+  sqlite,
+  xapian,
+  # FIXME: to be packaged
+  #, NetNetrc
+  # FIXME: to be packaged
+  #, NetNNTP
+}:
+
+let
+
+  skippedTests = [
+    # fatal: Could not make /tmp/pi-search-9188-DGZM/a.git/branches/ writable by group
+    "search"
+    # perl5.32.0-public-inbox> t/eml.t ...................... 1/? Cannot parse parameter '=?ISO-8859-1?Q?=20charset=3D=1BOF?=' at t/eml.t line 270.
+    # perl5.32.0-public-inbox> #   Failed test 'got wide character by assuming utf-8'
+    # perl5.32.0-public-inbox> #   at t/eml.t line 272.
+    # perl5.32.0-public-inbox> Wide character in print at /nix/store/38vxlxrvg3yji3jms44qn94lxdysbj5j-perl-5.32.0/lib/perl5/5.32.0/Test2/Formatter/TAP.pm line 125.
+    "eml"
+    # Failed test 'Makefile OK'
+    # at t/hl_mod.t line 19.
+    #        got: 'makefile'
+    #   expected: 'make'
+    "hl_mod"
+    # Hangs on "inbox unlocked on initial fetch, waiting for IDLE".
+    # Fixed in HEAD: 7234e671 ("t/imapd: workaround a Perl 5.36.0 readline regression")
+    "imapd"
+    # Failed test 'clone + index v1 synced ->created_at'
+    # at t/lei-mirror.t line 175.
+    #        got: '1638378723'
+    #   expected: undef
+    # Failed test 'clone + index v1 synced ->created_at'
+    # at t/lei-mirror.t line 178.
+    #        got: '1638378723'
+    #   expected: undef
+    # May be due to the use of $ENV{HOME}.
+    "lei-mirror"
+    # Failed test 'child error (pure-Perl)'
+    # at t/spawn.t line 33.
+    #        got: '0'
+    #   expected: anything else
+    # waiting for child to reap grandchild...
+    "spawn"
+    # Failed to connect to 127.0.0.1
+    "v2mirror"
+  ];
+
+  testConditions = lib.concatMapStringsSep " " (n: "! -name ${lib.escapeShellArg n}.t") skippedTests;
+
+in
+
+perlPackages.buildPerlPackage rec {
+  pname = "public-inbox";
+  version = "2.1.0";
+
+  src = fetchurl {
+    url = "https://public-inbox.org/public-inbox.git/snapshot/public-inbox-${version}.tar.gz";
+    sha256 = "sha256-A9qHiOYuJOUjDqu46gpyBule43FsgQEH0F7maZUjbes=";
+  };
+
+  outputs = [
+    "out"
+    "devdoc"
+    "sa_config"
+  ];
+
+  postConfigure = ''
+    substituteInPlace Makefile --replace 'TEST_FILES = t/*.t' \
+        'TEST_FILES = $(shell find t -name *.t ${testConditions})'
+    substituteInPlace lib/PublicInbox/TestCommon.pm t/clone-coderepo.t \
+      --replace-fail /bin/cp ${coreutils}/bin/cp
+  '';
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [
+    perlPackages.AnyURIEscape
+    perlPackages.DBDSQLite
+    perlPackages.DBI
+    perlPackages.EmailAddressXS
+    highlight
+    perlPackages.IOSocketSSL
+    perlPackages.IOSocketSocks
+    perlPackages.IPCRun
+    perlPackages.Inline
+    perlPackages.InlineC
+    perlPackages.MailIMAPClient
+    #NetNetrc
+    #NetNNTP
+    perlPackages.ParseRecDescent
+    perlPackages.Plack
+    perlPackages.PlackMiddlewareReverseProxy
+    perlPackages.Xapian
+    perlPackages.TimeDate
+    perlPackages.URI
+    libgit2 # For Gcf2
+    man
+  ];
+
+  doCheck = !stdenv.hostPlatform.isDarwin;
+  nativeCheckInputs = [
+    curl
+    git
+    openssl
+    pkg-config
+    sqlite
+    xapian
+    perlPackages.EmailMIME
+    perlPackages.PlackTestExternalServer
+    perlPackages.XMLTreePP
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    perlPackages.LinuxInotify2
+  ];
+  preCheck = ''
+    perl certs/create-certs.perl
+    export TEST_LEI_ERR_LOUD=1
+    export HOME="$NIX_BUILD_TOP"/home
+    mkdir -p "$HOME"/.cache/public-inbox/inline-c
+  '';
+
+  installTargets = [ "install" ];
+  postInstall = ''
+    for prog in $out/bin/*; do
+        wrapProgram $prog \
+            --set NIX_CFLAGS_COMPILE_${stdenv.cc.suffixSalt} -I${lib.getDev libxcrypt}/include \
+            --prefix PATH : ${
+              lib.makeBinPath [
+                git
+                xapian
+                # for InlineC
+                gnumake
+                stdenv.cc
+              ]
+            }
+    done
+
+    mv sa_config $sa_config
+  '';
+
+  passthru.tests = {
+    nixos-public-inbox = nixosTests.public-inbox;
+  };
+
+  meta = {
+    homepage = "https://public-inbox.org/";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [
+      julm
+      qyliss
+    ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/servers/mail/public-inbox/default.nix b/pkgs/servers/mail/public-inbox/default.nix
deleted file mode 100644
index d412fc8074c1..000000000000
--- a/pkgs/servers/mail/public-inbox/default.nix
+++ /dev/null
@@ -1,191 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  makeWrapper,
-  nixosTests,
-  buildPerlPackage,
-  coreutils,
-  curl,
-  git,
-  gnumake,
-  highlight,
-  libgit2,
-  libxcrypt,
-  man,
-  openssl,
-  pkg-config,
-  sqlite,
-  xapian,
-  AnyURIEscape,
-  DBDSQLite,
-  DBI,
-  EmailAddressXS,
-  EmailMIME,
-  IOSocketSSL,
-  # FIXME: to be packaged
-  #, IOSocketSocks
-  IPCRun,
-  Inline,
-  InlineC,
-  LinuxInotify2,
-  MailIMAPClient,
-  # FIXME: to be packaged
-  #, NetNetrc
-  # FIXME: to be packaged
-  #, NetNNTP
-  ParseRecDescent,
-  Plack,
-  PlackMiddlewareReverseProxy,
-  PlackTestExternalServer,
-  Xapian,
-  TimeDate,
-  URI,
-  XMLTreePP,
-}:
-
-let
-
-  skippedTests = [
-    # fatal: Could not make /tmp/pi-search-9188-DGZM/a.git/branches/ writable by group
-    "search"
-    # perl5.32.0-public-inbox> t/eml.t ...................... 1/? Cannot parse parameter '=?ISO-8859-1?Q?=20charset=3D=1BOF?=' at t/eml.t line 270.
-    # perl5.32.0-public-inbox> #   Failed test 'got wide character by assuming utf-8'
-    # perl5.32.0-public-inbox> #   at t/eml.t line 272.
-    # perl5.32.0-public-inbox> Wide character in print at /nix/store/38vxlxrvg3yji3jms44qn94lxdysbj5j-perl-5.32.0/lib/perl5/5.32.0/Test2/Formatter/TAP.pm line 125.
-    "eml"
-    # Failed test 'Makefile OK'
-    # at t/hl_mod.t line 19.
-    #        got: 'makefile'
-    #   expected: 'make'
-    "hl_mod"
-    # Hangs on "inbox unlocked on initial fetch, waiting for IDLE".
-    # Fixed in HEAD: 7234e671 ("t/imapd: workaround a Perl 5.36.0 readline regression")
-    "imapd"
-    # Failed test 'clone + index v1 synced ->created_at'
-    # at t/lei-mirror.t line 175.
-    #        got: '1638378723'
-    #   expected: undef
-    # Failed test 'clone + index v1 synced ->created_at'
-    # at t/lei-mirror.t line 178.
-    #        got: '1638378723'
-    #   expected: undef
-    # May be due to the use of $ENV{HOME}.
-    "lei-mirror"
-    # Failed test 'child error (pure-Perl)'
-    # at t/spawn.t line 33.
-    #        got: '0'
-    #   expected: anything else
-    # waiting for child to reap grandchild...
-    "spawn"
-    # Failed to connect to 127.0.0.1
-    "v2mirror"
-  ];
-
-  testConditions = lib.concatMapStringsSep " " (n: "! -name ${lib.escapeShellArg n}.t") skippedTests;
-
-in
-
-buildPerlPackage rec {
-  pname = "public-inbox";
-  version = "2.1.0";
-
-  src = fetchurl {
-    url = "https://public-inbox.org/public-inbox.git/snapshot/public-inbox-${version}.tar.gz";
-    sha256 = "sha256-A9qHiOYuJOUjDqu46gpyBule43FsgQEH0F7maZUjbes=";
-  };
-
-  outputs = [
-    "out"
-    "devdoc"
-    "sa_config"
-  ];
-
-  postConfigure = ''
-    substituteInPlace Makefile --replace 'TEST_FILES = t/*.t' \
-        'TEST_FILES = $(shell find t -name *.t ${testConditions})'
-    substituteInPlace lib/PublicInbox/TestCommon.pm t/clone-coderepo.t \
-      --replace-fail /bin/cp ${coreutils}/bin/cp
-  '';
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  buildInputs = [
-    AnyURIEscape
-    DBDSQLite
-    DBI
-    EmailAddressXS
-    highlight
-    IOSocketSSL
-    #IOSocketSocks
-    IPCRun
-    Inline
-    InlineC
-    MailIMAPClient
-    #NetNetrc
-    #NetNNTP
-    ParseRecDescent
-    Plack
-    PlackMiddlewareReverseProxy
-    Xapian
-    TimeDate
-    URI
-    libgit2 # For Gcf2
-    man
-  ];
-
-  doCheck = !stdenv.hostPlatform.isDarwin;
-  nativeCheckInputs = [
-    curl
-    git
-    openssl
-    pkg-config
-    sqlite
-    xapian
-    EmailMIME
-    PlackTestExternalServer
-    XMLTreePP
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    LinuxInotify2
-  ];
-  preCheck = ''
-    perl certs/create-certs.perl
-    export TEST_LEI_ERR_LOUD=1
-    export HOME="$NIX_BUILD_TOP"/home
-    mkdir -p "$HOME"/.cache/public-inbox/inline-c
-  '';
-
-  installTargets = [ "install" ];
-  postInstall = ''
-    for prog in $out/bin/*; do
-        wrapProgram $prog \
-            --set NIX_CFLAGS_COMPILE_${stdenv.cc.suffixSalt} -I${lib.getDev libxcrypt}/include \
-            --prefix PATH : ${
-              lib.makeBinPath [
-                git
-                xapian
-                # for InlineC
-                gnumake
-                stdenv.cc
-              ]
-            }
-    done
-
-    mv sa_config $sa_config
-  '';
-
-  passthru.tests = {
-    nixos-public-inbox = nixosTests.public-inbox;
-  };
-
-  meta = {
-    homepage = "https://public-inbox.org/";
-    license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [
-      julm
-      qyliss
-    ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c7033cd074ba..cec2b7d13016 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7941,8 +7941,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  public-inbox = perlPackages.callPackage ../servers/mail/public-inbox { };
-
   pypiserver = with python3Packages; toPythonApplication pypiserver;
 
   samba4 = callPackage ../servers/samba/4.x.nix { };
