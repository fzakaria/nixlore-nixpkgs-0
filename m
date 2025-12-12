From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: move to by-name
Date: Fri, 12 Dec 2025 06:00:10 +0000
Message-ID: <470072.patch.6881ea13ec4d@nixpkgs.nixlore.dev>
In-Reply-To: <470072@nixpkgs.nixlore.dev>
References: <470072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470072/commits/6881ea13ec4d3da38f3fed20a97b9e2ddf88ddb2
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git/default.nix        | 570 -----------------
 .../version-management/git/docbook2texi.patch |  38 --
 .../git/git-send-email-honor-PATH.patch       |  36 --
 .../version-management/git/git-sh-i18n.patch  |  23 -
 .../git/installCheck-path.patch               |  13 -
 .../version-management/git/ssh-path.patch     |  26 -
 .../version-management/git/update.sh          |  19 -
 pkgs/by-name/gi/git/docbook2texi.patch        |  38 ++
 .../gi/git/git-send-email-honor-PATH.patch    |  36 ++
 pkgs/by-name/gi/git/git-sh-i18n.patch         |  23 +
 pkgs/by-name/gi/git/installCheck-path.patch   |  13 +
 pkgs/by-name/gi/git/package.nix               | 581 ++++++++++++++++++
 pkgs/by-name/gi/git/ssh-path.patch            |  26 +
 pkgs/by-name/gi/git/update.sh                 |  19 +
 pkgs/top-level/all-packages.nix               |  16 -
 15 files changed, 736 insertions(+), 741 deletions(-)
 delete mode 100644 pkgs/applications/version-management/git/default.nix
 delete mode 100644 pkgs/applications/version-management/git/docbook2texi.patch
 delete mode 100644 pkgs/applications/version-management/git/git-send-email-honor-PATH.patch
 delete mode 100644 pkgs/applications/version-management/git/git-sh-i18n.patch
 delete mode 100644 pkgs/applications/version-management/git/installCheck-path.patch
 delete mode 100644 pkgs/applications/version-management/git/ssh-path.patch
 delete mode 100755 pkgs/applications/version-management/git/update.sh
 create mode 100644 pkgs/by-name/gi/git/docbook2texi.patch
 create mode 100644 pkgs/by-name/gi/git/git-send-email-honor-PATH.patch
 create mode 100644 pkgs/by-name/gi/git/git-sh-i18n.patch
 create mode 100644 pkgs/by-name/gi/git/installCheck-path.patch
 create mode 100644 pkgs/by-name/gi/git/package.nix
 create mode 100644 pkgs/by-name/gi/git/ssh-path.patch
 create mode 100755 pkgs/by-name/gi/git/update.sh

diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
deleted file mode 100644
index df59adec8f1e..000000000000
--- a/pkgs/applications/version-management/git/default.nix
+++ /dev/null
@@ -1,570 +0,0 @@
-{
-  fetchurl,
-  lib,
-  stdenv,
-  buildPackages,
-  curl,
-  openssl,
-  zlib-ng,
-  expat,
-  perlPackages,
-  python3,
-  gettext,
-  gnugrep,
-  gnused,
-  gawk,
-  coreutils, # needed at runtime by git-filter-branch etc
-  openssh,
-  pcre2,
-  bash,
-  asciidoc,
-  texinfo,
-  xmlto,
-  docbook2x,
-  docbook_xsl,
-  docbook_xml_dtd_45,
-  libxslt,
-  tcl,
-  tk,
-  makeWrapper,
-  libiconv,
-  libiconvReal,
-  svnSupport ? false,
-  subversionClient,
-  perlLibs,
-  smtpPerlLibs,
-  perlSupport ? stdenv.buildPlatform == stdenv.hostPlatform,
-  nlsSupport ? true,
-  osxkeychainSupport ? stdenv.hostPlatform.isDarwin,
-  guiSupport ? false,
-  # Disable the manual since libxslt doesn't seem to parse the files correctly.
-  withManual ? !stdenv.hostPlatform.useLLVM,
-  pythonSupport ? true,
-  withpcre2 ? true,
-  sendEmailSupport ? perlSupport,
-  nixosTests,
-  withLibsecret ? false,
-  pkg-config,
-  glib,
-  libsecret,
-  gzip, # needed at runtime by gitweb.cgi
-  withSsh ? false,
-  sysctl,
-  deterministic-host-uname, # trick Makefile into targeting the host platform when cross-compiling
-  doInstallCheck ? !stdenv.hostPlatform.isDarwin, # extremely slow on darwin
-  tests,
-}:
-
-assert osxkeychainSupport -> stdenv.hostPlatform.isDarwin;
-assert sendEmailSupport -> perlSupport;
-assert svnSupport -> perlSupport;
-
-let
-  version = "2.51.2";
-  svn = subversionClient.override { perlBindings = perlSupport; };
-  gitwebPerlLibs = with perlPackages; [
-    CGI
-    HTMLParser
-    CGIFast
-    FCGI
-    FCGIProcManager
-    HTMLTagCloud
-  ];
-in
-
-stdenv.mkDerivation (finalAttrs: {
-  pname =
-    "git"
-    + lib.optionalString svnSupport "-with-svn"
-    + lib.optionalString (
-      !svnSupport && !guiSupport && !sendEmailSupport && !withManual && !pythonSupport && !withpcre2
-    ) "-minimal";
-  inherit version;
-
-  src = fetchurl {
-    url =
-      if lib.strings.hasInfix "-rc" version then
-        "https://www.kernel.org/pub/software/scm/git/testing/git-${
-          builtins.replaceStrings [ "-" ] [ "." ] version
-        }.tar.xz"
-      else
-        "https://www.kernel.org/pub/software/scm/git/git-${version}.tar.xz";
-    hash = "sha256-Iz1xQ6LVjmB1Xu6bdvVZ7HPqKzwpf1tQMWKs6VlmtOM=";
-  };
-
-  outputs = [ "out" ] ++ lib.optional withManual "doc";
-  separateDebugInfo = true;
-  __structuredAttrs = true;
-
-  enableParallelBuilding = true;
-  enableParallelInstalling = true;
-
-  patches = [
-    # This patch does two things: (1) use the right name for `docbook2texi',
-    # and (2) make sure `gitman.info' isn't produced since it's broken
-    # (duplicate node names).
-    ./docbook2texi.patch
-    # Fix references to gettext.sh at runtime: hard-code it to
-    # ${pkgs.gettext}/bin/gettext.sh instead of assuming gettext.sh is in $PATH
-    ./git-sh-i18n.patch
-    # Do not search for sendmail in /usr, only in $PATH
-    ./git-send-email-honor-PATH.patch
-  ]
-  ++ lib.optionals withSsh [
-    # Hard-code the ssh executable to ${pkgs.openssh}/bin/ssh instead of
-    # searching in $PATH
-    ./ssh-path.patch
-  ];
-
-  postPatch = ''
-    # Fix references to gettext introduced by ./git-sh-i18n.patch
-    substituteInPlace git-sh-i18n.sh \
-        --subst-var-by gettext ${gettext}
-    substituteInPlace contrib/credential/libsecret/Makefile \
-        --replace-fail 'pkg-config' "$PKG_CONFIG"
-  ''
-  + lib.optionalString doInstallCheck ''
-    # ensure we are using the correct shell when executing the test scripts
-    patchShebangs t/*.sh
-  ''
-  + lib.optionalString withSsh ''
-    for x in connect.c git-gui/lib/remote_add.tcl ; do
-      substituteInPlace "$x" \
-        --subst-var-by ssh "${openssh}/bin/ssh"
-    done
-  '';
-
-  nativeBuildInputs = [
-    deterministic-host-uname
-    gettext
-    perlPackages.perl
-    makeWrapper
-    pkg-config
-  ]
-  ++ lib.optionals withManual [
-    asciidoc
-    texinfo
-    xmlto
-    docbook2x
-    docbook_xsl
-    docbook_xml_dtd_45
-    libxslt
-  ];
-  buildInputs = [
-    curl
-    openssl
-    zlib-ng
-    expat
-    (if stdenv.hostPlatform.isFreeBSD then libiconvReal else libiconv)
-    bash
-  ]
-  ++ lib.optionals perlSupport [ perlPackages.perl ]
-  ++ lib.optionals guiSupport [
-    tcl
-    tk
-  ]
-  ++ lib.optionals withpcre2 [ pcre2 ]
-  ++ lib.optionals withLibsecret [
-    glib
-    libsecret
-  ];
-
-  # required to support pthread_cancel()
-  env.NIX_LDFLAGS =
-    lib.optionalString (stdenv.cc.isGNU && stdenv.hostPlatform.libc == "glibc") "-lgcc_s"
-    + lib.optionalString (stdenv.hostPlatform.isFreeBSD) "-lthr";
-
-  configureFlags = [
-    "ac_cv_prog_CURL_CONFIG=${lib.getDev curl}/bin/curl-config"
-  ]
-  ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
-    "ac_cv_fread_reads_directories=yes"
-    "ac_cv_snprintf_returns_bogus=no"
-    "ac_cv_iconv_omits_bom=no"
-  ];
-
-  preBuild = ''
-    makeFlagsArray+=( perllibdir=$out/$(perl -MConfig -wle 'print substr $Config{installsitelib}, 1 + length $Config{siteprefixexp}') )
-  '';
-
-  makeFlags = [
-    "prefix=\${out}"
-    "ZLIB_NG=1"
-  ]
-  # Git does not allow setting a shell separately for building and run-time.
-  # Therefore lets leave it at the default /bin/sh when cross-compiling
-  ++ lib.optional (stdenv.buildPlatform == stdenv.hostPlatform) "SHELL_PATH=${stdenv.shell}"
-  ++ (if perlSupport then [ "PERL_PATH=${perlPackages.perl}/bin/perl" ] else [ "NO_PERL=1" ])
-  ++ (if pythonSupport then [ "PYTHON_PATH=${python3}/bin/python" ] else [ "NO_PYTHON=1" ])
-  ++ lib.optionals stdenv.hostPlatform.isSunOS [
-    "INSTALL=install"
-    "NO_INET_NTOP="
-    "NO_INET_PTON="
-  ]
-  ++ (if stdenv.hostPlatform.isDarwin then [ "NO_APPLE_COMMON_CRYPTO=1" ] else [ "sysconfdir=/etc" ])
-  ++ lib.optionals stdenv.hostPlatform.isMusl [
-    "NO_SYS_POLL_H=1"
-    "NO_GETTEXT=YesPlease"
-  ]
-  ++ lib.optional withpcre2 "USE_LIBPCRE2=1"
-  ++ lib.optional (!nlsSupport) "NO_GETTEXT=1"
-  # git-gui refuses to start with the version of tk distributed with
-  # macOS Catalina. We can prevent git from building the .app bundle
-  # by specifying an invalid tk framework. The postInstall step will
-  # then ensure that git-gui uses tcl/tk from nixpkgs, which is an
-  # acceptable version.
-  #
-  # See https://github.com/Homebrew/homebrew-core/commit/dfa3ccf1e7d3901e371b5140b935839ba9d8b706
-  ++ lib.optional stdenv.hostPlatform.isDarwin "TKFRAMEWORK=/nonexistent";
-
-  disallowedReferences = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
-    stdenv.shellPackage
-  ];
-
-  postBuild = ''
-    # Set up the flags array for make in the same way as for the main build
-    # phase from stdenv.
-    local flagsArray=(
-        ''${enableParallelBuilding:+-j''${NIX_BUILD_CORES}}
-        SHELL="$SHELL"
-    )
-    concatTo flagsArray makeFlags makeFlagsArray buildFlags buildFlagsArray
-    echoCmd 'build flags' "''${flagsArray[@]}"
-  ''
-  + lib.optionalString withManual ''
-    # Need to build the main Git documentation before building the
-    # contrib/subtree documentation, as the latter depends on the
-    # asciidoc.conf file created by the former.
-    make -C Documentation PERL_PATH=${lib.getExe buildPackages.perlPackages.perl} "''${flagsArray[@]}"
-  ''
-  + ''
-    make -C contrib/subtree "''${flagsArray[@]}" all ${lib.optionalString withManual "doc"}
-  ''
-  + lib.optionalString perlSupport ''
-    make -C contrib/diff-highlight "''${flagsArray[@]}"
-  ''
-  + lib.optionalString osxkeychainSupport ''
-    make -C contrib/credential/osxkeychain "''${flagsArray[@]}"
-  ''
-  + lib.optionalString withLibsecret ''
-    make -C contrib/credential/libsecret "''${flagsArray[@]}"
-  ''
-  + ''
-    unset flagsArray
-  '';
-
-  ## Install
-
-  # WARNING: Do not `rm` or `mv` files from the source tree; use `cp` instead.
-  #          We need many of these files during the installCheckPhase.
-
-  installFlags = [ "NO_INSTALL_HARDLINKS=1" ];
-
-  preInstall =
-    lib.optionalString osxkeychainSupport ''
-      mkdir -p $out/libexec/git-core
-      ln -s $out/share/git/contrib/credential/osxkeychain/git-credential-osxkeychain $out/libexec/git-core/
-
-      # ideally unneeded, but added for backwards compatibility
-      mkdir -p $out/bin
-      ln -s $out/libexec/git-core/git-credential-osxkeychain $out/bin/
-
-      rm -f $PWD/contrib/credential/osxkeychain/git-credential-osxkeychain.o
-    ''
-    + lib.optionalString withLibsecret ''
-      mkdir -p $out/libexec/git-core
-      ln -s $out/share/git/contrib/credential/libsecret/git-credential-libsecret $out/libexec/git-core/
-
-      # ideally unneeded, but added for backwards compatibility
-      mkdir -p $out/bin
-      ln -s $out/libexec/git-core/git-credential-libsecret $out/bin/
-
-      rm -f $PWD/contrib/credential/libsecret/git-credential-libsecret.o
-    '';
-
-  postInstall = ''
-    # Set up the flags array for make in the same way as for the main install
-    # phase from stdenv.
-    local flagsArray=(
-        ''${enableParallelInstalling:+-j''${NIX_BUILD_CORES}}
-        SHELL="$SHELL"
-    )
-    concatTo flagsArray makeFlags makeFlagsArray installFlags installFlagsArray
-    echoCmd 'install flags' "''${flagsArray[@]}"
-
-    # Install git-subtree.
-    make -C contrib/subtree "''${flagsArray[@]}" install ${lib.optionalString withManual "install-doc"}
-    rm -rf contrib/subtree
-
-    # Install contrib stuff.
-    mkdir -p $out/share/git
-    cp -a contrib $out/share/git/
-    mkdir -p $out/share/bash-completion/completions
-    ln -s $out/share/git/contrib/completion/git-prompt.sh $out/share/bash-completion/completions/
-
-    # grep is a runtime dependency, need to patch so that it's found
-    substituteInPlace $out/libexec/git-core/git-sh-setup \
-        --replace ' grep' ' ${gnugrep}/bin/grep' \
-        --replace ' egrep' ' ${gnugrep}/bin/egrep'
-
-    # Fix references to the perl, sed, awk and various coreutil binaries used by
-    # shell scripts that git calls (e.g. filter-branch)
-    SCRIPT="$(cat <<'EOS'
-      BEGIN{
-        @a=(
-          '${gnugrep}/bin/grep', '${gnused}/bin/sed', '${gawk}/bin/awk',
-          '${coreutils}/bin/cut', '${coreutils}/bin/basename', '${coreutils}/bin/dirname',
-          '${coreutils}/bin/wc', '${coreutils}/bin/tr'
-          ${lib.optionalString perlSupport ", '${perlPackages.perl}/bin/perl'"}
-        );
-      }
-      foreach $c (@a) {
-        $n=(split("/", $c))[-1];
-        s|(?<=[^#][^/.-])\b''${n}(?=\s)|''${c}|g
-      }
-    EOS
-    )"
-    perl -0777 -i -pe "$SCRIPT" \
-      $out/libexec/git-core/git-{sh-setup,filter-branch,merge-octopus,mergetool,quiltimport,request-pull,submodule,subtree,web--browse}
-
-
-    # Also put git-http-backend into $PATH, so that we can use smart
-    # HTTP(s) transports for pushing
-    ln -s $out/libexec/git-core/git-http-backend $out/bin/git-http-backend
-    ln -s $out/share/git/contrib/git-jump/git-jump $out/bin/git-jump
-  ''
-  + lib.optionalString perlSupport ''
-    # wrap perl commands
-    makeWrapper "$out/share/git/contrib/credential/netrc/git-credential-netrc.perl" $out/libexec/git-core/git-credential-netrc \
-                --set PERL5LIB   "$out/${perlPackages.perl.libPrefix}:${perlPackages.makePerlPath perlLibs}"
-    # ideally unneeded, but added for backwards compatibility
-    ln -s $out/libexec/git-core/git-credential-netrc $out/bin/
-
-    wrapProgram $out/libexec/git-core/git-cvsimport \
-                --set GITPERLLIB "$out/${perlPackages.perl.libPrefix}:${perlPackages.makePerlPath perlLibs}"
-    wrapProgram $out/libexec/git-core/git-archimport \
-                --set GITPERLLIB "$out/${perlPackages.perl.libPrefix}:${perlPackages.makePerlPath perlLibs}"
-    wrapProgram $out/libexec/git-core/git-instaweb \
-                --set GITPERLLIB "$out/${perlPackages.perl.libPrefix}:${perlPackages.makePerlPath perlLibs}"
-    wrapProgram $out/libexec/git-core/git-cvsexportcommit \
-                --set GITPERLLIB "$out/${perlPackages.perl.libPrefix}:${perlPackages.makePerlPath perlLibs}"
-
-    # gzip (and optionally bzip2, xz, zip) are runtime dependencies for
-    # gitweb.cgi, need to patch so that it's found
-    sed -i -e "s|'compressor' => \['gzip'|'compressor' => ['${gzip}/bin/gzip'|" \
-        $out/share/gitweb/gitweb.cgi
-    # Give access to CGI.pm and friends (was removed from perl core in 5.22)
-    for p in ${lib.concatStringsSep " " gitwebPerlLibs}; do
-        sed -i -e "/use CGI /i use lib \"$p/${perlPackages.perl.libPrefix}\";" \
-            "$out/share/gitweb/gitweb.cgi"
-    done
-  ''
-
-  + (
-    if svnSupport then
-      ''
-        # wrap git-svn
-        wrapProgram $out/libexec/git-core/git-svn \
-          --set GITPERLLIB "$out/${perlPackages.perl.libPrefix}:${
-            perlPackages.makePerlPath (perlLibs ++ [ svn.out ])
-          }" \
-          --prefix PATH : "${svn.out}/bin"
-      ''
-    else
-      ''
-        rm $out/libexec/git-core/git-svn
-      ''
-  )
-
-  + (
-    if sendEmailSupport then
-      ''
-        # wrap git-send-email
-        wrapProgram $out/libexec/git-core/git-send-email \
-                     --set GITPERLLIB "$out/${perlPackages.perl.libPrefix}:${perlPackages.makePerlPath smtpPerlLibs}"
-      ''
-    else
-      ''
-        rm $out/libexec/git-core/git-send-email
-      ''
-  )
-
-  + lib.optionalString withManual ''
-    # Install man pages
-    make "''${flagsArray[@]}" install install-html \
-      -C Documentation
-  ''
-
-  + (
-    if guiSupport then
-      ''
-        # Wrap Tcl/Tk programs
-        for prog in bin/gitk libexec/git-core/{git-gui,git-citool,git-gui--askpass}; do
-          sed -i -e "s|exec 'wish'|exec '${tk}/bin/wish'|g" \
-                 -e "s|exec wish|exec '${tk}/bin/wish'|g" \
-                 "$out/$prog"
-        done
-        ln -s $out/share/git/contrib/completion/git-completion.bash $out/share/bash-completion/completions/gitk
-      ''
-    else
-      ''
-        for prog in bin/gitk libexec/git-core/git-gui; do
-          rm "$out/$prog"
-        done
-      ''
-  )
-  + lib.optionalString osxkeychainSupport ''
-    # enable git-credential-osxkeychain on darwin if desired (default)
-    mkdir -p $out/etc
-    cat > $out/etc/gitconfig << EOF
-    [credential]
-      helper = osxkeychain
-    EOF
-  ''
-  + ''
-    unset flagsArray
-  '';
-
-  ## InstallCheck
-
-  doCheck = false;
-  inherit doInstallCheck;
-
-  installCheckTarget = "test";
-
-  # see also installCheckFlagsArray
-  installCheckFlags = [
-    "DEFAULT_TEST_TARGET=prove"
-    "PERL_PATH=${buildPackages.perl}/bin/perl"
-  ];
-
-  nativeInstallCheckInputs = lib.optional (
-    stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isFreeBSD
-  ) sysctl;
-
-  preInstallCheck = ''
-    # Some tests break with high concurrency
-    # https://github.com/NixOS/nixpkgs/pull/403237
-    if ((NIX_BUILD_CORES > 32)); then
-      NIX_BUILD_CORES=32
-    fi
-
-    installCheckFlagsArray+=(
-      GIT_PROVE_OPTS="--jobs $NIX_BUILD_CORES --failures --state=failed,save"
-      GIT_TEST_INSTALLED=$out/bin
-      ${lib.optionalString (!svnSupport) "NO_SVN_TESTS=y"}
-    )
-
-    function disable_test {
-      local test=$1 pattern=$2
-      if [ $# -eq 1 ]; then
-        mv t/{,skip-}$test.sh || true
-      else
-        sed -i t/$test.sh \
-          -e "/^\s*test_expect_.*$pattern/,/^\s*' *\$/{s/^/: #/}"
-      fi
-    }
-
-    # Shared permissions are forbidden in sandbox builds:
-    substituteInPlace t/test-lib.sh \
-      --replace "test_set_prereq POSIXPERM" ""
-    # TODO: Investigate while these still fail (without POSIXPERM):
-    # Tested to fail: 2.46.0
-    disable_test t0001-init 'shared overrides system'
-    # Tested to fail: 2.46.0
-    disable_test t0001-init 'init honors global core.sharedRepository'
-    # Tested to fail: 2.46.0
-    disable_test t1301-shared-repo
-    # /build/git-2.44.0/contrib/completion/git-completion.bash: line 452: compgen: command not found
-    disable_test t9902-completion
-  ''
-  + lib.optionalString (!sendEmailSupport) ''
-    # Disable sendmail tests
-    disable_test t9001-send-email
-  ''
-  + ''
-    # Flaky tests:
-    disable_test t0027-auto-crlf
-    disable_test t1451-fsck-buffer
-    disable_test t5319-multi-pack-index
-    disable_test t6421-merge-partial-clone
-    disable_test t7504-commit-msg-hook
-    disable_test t5515-fetch-merge-logic
-    disable_test t4104-apply-boundary
-    disable_test t7002-mv-sparse-checkout
-    disable_test t4122-apply-symlink-inside
-    disable_test t7513-interpret-trailers
-    disable_test t2200-add-update
-
-    # Fails reproducibly on ZFS on Linux with formD normalization
-    disable_test t0021-conversion
-    disable_test t3910-mac-os-precompose
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # XXX: Some tests added in 2.24.0 fail.
-    # Please try to re-enable on the next release.
-    disable_test t7816-grep-binary-pattern
-    # fail (as of 2.33.0)
-    #===(   18623;1208  8/?  224/?  2/? )= =fatal: Not a valid object name refs/tags/signed-empty
-    disable_test t6300-for-each-ref
-    # not ok 1 - populate workdir (with 2.33.1 on x86_64-darwin)
-    disable_test t5003-archive-zip
-  ''
-  + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
-    disable_test t7527-builtin-fsmonitor
-  ''
-  +
-    lib.optionalString (stdenv.hostPlatform.isStatic && stdenv.hostPlatform.system == "x86_64-linux")
-      ''
-        # https://github.com/NixOS/nixpkgs/pull/394957
-        # > t2082-parallel-checkout-attributes.sh            (Wstat: 256 (exited 1) Tests: 5 Failed: 1)
-        disable_test t2082-parallel-checkout-attributes
-      ''
-  + lib.optionalString stdenv.hostPlatform.isMusl ''
-    # Test fails (as of 2.17.0, musl 1.1.19)
-    disable_test t3900-i18n-commit
-    # Fails largely due to assumptions about BOM
-    # Tested to fail: 2.18.0
-    disable_test t0028-working-tree-encoding
-  '';
-
-  stripDebugList = [
-    "lib"
-    "libexec"
-    "bin"
-    "share/git/contrib/credential"
-  ];
-
-  passthru = {
-    shellPath = "/bin/git-shell";
-    tests = {
-      withInstallCheck = finalAttrs.finalPackage.overrideAttrs (_: {
-        doInstallCheck = true;
-      });
-      buildbot-integration = nixosTests.buildbot;
-    }
-    // tests.fetchgit;
-    updateScript = ./update.sh;
-  };
-
-  meta = {
-    homepage = "https://git-scm.com/";
-    description = "Distributed version control system";
-    license = lib.licenses.gpl2;
-    changelog = "https://github.com/git/git/blob/v${version}/Documentation/RelNotes/${version}.txt";
-
-    longDescription = ''
-      Git, a popular distributed version control system designed to
-      handle very large projects with speed and efficiency.
-    '';
-
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [
-      wmertens
-      kashw2
-      me-and
-      philiptaron
-    ];
-    mainProgram = "git";
-  };
-})
diff --git a/pkgs/applications/version-management/git/docbook2texi.patch b/pkgs/applications/version-management/git/docbook2texi.patch
deleted file mode 100644
index f8f8ab86a9ce..000000000000
--- a/pkgs/applications/version-management/git/docbook2texi.patch
+++ /dev/null
@@ -1,38 +0,0 @@
-This patch does two things: (1) use the right name for `docbook2texi',
-and (2) make sure `gitman.info' isn't produced since it's broken (duplicate
-node names).
-
-diff --git a/Documentation/Makefile b/Documentation/Makefile
-index 26a2342bea..ceccd67ebb 100644
---- a/Documentation/Makefile
-+++ b/Documentation/Makefile
-@@ -132,7 +132,7 @@ HTML_REPO = ../../git-htmldocs
- 
- MAKEINFO = makeinfo
- INSTALL_INFO = install-info
--DOCBOOK2X_TEXI = docbook2x-texi
-+DOCBOOK2X_TEXI = docbook2texi
- DBLATEX = dblatex
- ASCIIDOC_DBLATEX_DIR = /etc/asciidoc/dblatex
- DBLATEX_COMMON = -p $(ASCIIDOC_DBLATEX_DIR)/asciidoc-dblatex.xsl -s $(ASCIIDOC_DBLATEX_DIR)/asciidoc-dblatex.sty
-@@ -250,7 +250,7 @@ man1: $(DOC_MAN1)
- man5: $(DOC_MAN5)
- man7: $(DOC_MAN7)
- 
--info: git.info gitman.info
-+info: git.info
- 
- pdf: user-manual.pdf
- 
-@@ -266,10 +266,9 @@ install-man: man
- 
- install-info: info
- 	$(INSTALL) -d -m 755 $(DESTDIR)$(infodir)
--	$(INSTALL) -m 644 git.info gitman.info $(DESTDIR)$(infodir)
-+	$(INSTALL) -m 644 git.info $(DESTDIR)$(infodir)
- 	if test -r $(DESTDIR)$(infodir)/dir; then \
- 	  $(INSTALL_INFO) --info-dir=$(DESTDIR)$(infodir) git.info ;\
--	  $(INSTALL_INFO) --info-dir=$(DESTDIR)$(infodir) gitman.info ;\
- 	else \
- 	  echo "No directory found in $(DESTDIR)$(infodir)" >&2 ; \
- 	fi
diff --git a/pkgs/applications/version-management/git/git-send-email-honor-PATH.patch b/pkgs/applications/version-management/git/git-send-email-honor-PATH.patch
deleted file mode 100644
index 40369921240b..000000000000
--- a/pkgs/applications/version-management/git/git-send-email-honor-PATH.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-diff --git a/Documentation/git-send-email.adoc b/Documentation/git-send-email.adoc
-index 5d13a856a7..5c9978c1e4 100644
---- a/Documentation/git-send-email.adoc
-+++ b/Documentation/git-send-email.adoc
-@@ -190,7 +190,7 @@ Sending
- 	The command will be executed in the shell if necessary.  Default
- 	is the value of `sendemail.sendmailCmd`.  If unspecified, and if
- 	`--smtp-server` is also unspecified, `git send-email` will search
--	for `sendmail` in `/usr/sbin`, `/usr/lib` and `$PATH`.
-+	for `sendmail` in `$PATH`.
- 
- --smtp-encryption=<encryption>::
- 	Specify in what way encrypting begins for the SMTP connection.
-@@ -247,7 +247,7 @@ a password is obtained using linkgit:git-credential[1].
- 	If set, specifies the outgoing SMTP server to use (e.g.
- 	`smtp.example.com` or a raw IP address).  If unspecified, and if
- 	`--sendmail-cmd` is also unspecified, the default is to search
--	for `sendmail` in `/usr/sbin`, `/usr/lib` and `$PATH` if such a
-+	for `sendmail` in `$PATH` if such a
- 	program is available, falling back to `localhost` otherwise.
- +
- For backward compatibility, this option can also specify a full pathname
-diff --git a/git-send-email.perl b/git-send-email.perl
-index 798d59b84f..69c9cc2a7d 100755
---- a/git-send-email.perl
-+++ b/git-send-email.perl
-@@ -1091,8 +1091,7 @@ sub expand_one_alias {
- }
- 
- if (!defined $sendmail_cmd && !defined $smtp_server) {
--	my @sendmail_paths = qw( /usr/sbin/sendmail /usr/lib/sendmail );
--	push @sendmail_paths, map {"$_/sendmail"} split /:/, $ENV{PATH};
-+	my @sendmail_paths = map {"$_/sendmail"} split /:/, $ENV{PATH};
- 	foreach (@sendmail_paths) {
- 		if (-x $_) {
- 			$sendmail_cmd = $_;
diff --git a/pkgs/applications/version-management/git/git-sh-i18n.patch b/pkgs/applications/version-management/git/git-sh-i18n.patch
deleted file mode 100644
index 721f2aa099c4..000000000000
--- a/pkgs/applications/version-management/git/git-sh-i18n.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-diff --git a/git-sh-i18n.sh b/git-sh-i18n.sh
-index e1d917fd27..e90f8e1414 100644
---- a/git-sh-i18n.sh
-+++ b/git-sh-i18n.sh
-@@ -26,7 +26,7 @@ then
- elif test -n "$GIT_INTERNAL_GETTEXT_TEST_FALLBACKS"
- then
- 	: no probing necessary
--elif type gettext.sh >/dev/null 2>&1
-+elif type @gettext@/bin/gettext.sh >/dev/null 2>&1
- then
- 	# GNU libintl's gettext.sh
- 	GIT_INTERNAL_GETTEXT_SH_SCHEME=gnu
-@@ -43,7 +43,8 @@ export GIT_INTERNAL_GETTEXT_SH_SCHEME
- case "$GIT_INTERNAL_GETTEXT_SH_SCHEME" in
- gnu)
- 	# Use libintl's gettext.sh, or fall back to English if we can't.
--	. gettext.sh
-+	. @gettext@/bin/gettext.sh
-+	export PATH=@gettext@/bin:$PATH
- 	;;
- gettext_without_eval_gettext)
- 	# Solaris has a gettext(1) but no eval_gettext(1)
diff --git a/pkgs/applications/version-management/git/installCheck-path.patch b/pkgs/applications/version-management/git/installCheck-path.patch
deleted file mode 100644
index 4b73d11744ba..000000000000
--- a/pkgs/applications/version-management/git/installCheck-path.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/t/test-lib.sh b/t/test-lib.sh
-index 8665b0a9b6..8bb892b1af 100644
---- a/t/test-lib.sh
-+++ b/t/test-lib.sh
-@@ -1227,7 +1227,7 @@ elif test -n "$GIT_TEST_INSTALLED"
- then
- 	GIT_EXEC_PATH=$($GIT_TEST_INSTALLED/git --exec-path)  ||
- 	error "Cannot run git from $GIT_TEST_INSTALLED."
--	PATH=$GIT_TEST_INSTALLED:$GIT_BUILD_DIR/t/helper:$PATH
-+	PATH=$GIT_TEST_INSTALLED:$GIT_BUILD_DIR/t/helper:$GIT_BUILD_DIR:$PATH
- 	GIT_EXEC_PATH=${GIT_TEST_EXEC_PATH:-$GIT_EXEC_PATH}
- else # normal case, use ../bin-wrappers only unless $with_dashes:
- 	if test -n "$no_bin_wrappers"
diff --git a/pkgs/applications/version-management/git/ssh-path.patch b/pkgs/applications/version-management/git/ssh-path.patch
deleted file mode 100644
index 71cdc694ac31..000000000000
--- a/pkgs/applications/version-management/git/ssh-path.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/connect.c b/connect.c
-index 4813f005ab..b3f12f3268 100644
---- a/connect.c
-+++ b/connect.c
-@@ -1183,7 +1183,7 @@ static void fill_ssh_args(struct child_process *conn, const char *ssh_host,
- 
- 		ssh = getenv("GIT_SSH");
- 		if (!ssh)
--			ssh = "ssh";
-+			ssh = "@ssh@";
- 		variant = determine_ssh_variant(ssh, 0);
- 	}
- 
-diff --git a/git-gui/lib/remote_add.tcl b/git-gui/lib/remote_add.tcl
-index 480a6b30d0..7817204241 100644
---- a/git-gui/lib/remote_add.tcl
-+++ b/git-gui/lib/remote_add.tcl
-@@ -139,7 +139,7 @@ method _add {} {
- 		# Parse the location
- 		if { [regexp {(?:git\+)?ssh://([^/]+)(/.+)} $location xx host path]
- 		     || [regexp {([^:][^:]+):(.+)} $location xx host path]} {
--			set ssh ssh
-+			set ssh @ssh@
- 			if {[info exists env(GIT_SSH)]} {
- 				set ssh $env(GIT_SSH)
- 			}
diff --git a/pkgs/applications/version-management/git/update.sh b/pkgs/applications/version-management/git/update.sh
deleted file mode 100755
index 7aa1e90d53b3..000000000000
--- a/pkgs/applications/version-management/git/update.sh
+++ /dev/null
@@ -1,19 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl common-updater-scripts jq git
-
-set -eu -o pipefail
-
-oldVersion="$(nix-instantiate --eval -E "with import ./. {}; lib.getVersion git" | tr -d '"')"
-latestTag="$(git ls-remote --tags --sort="v:refname" https://github.com/git/git.git | grep -v '{}' | grep -v '\-rc' | tail -1 | sed 's|^.*/v\(.*\)|\1|')"
-targetVersion="${1:-$latestTag}"
-
-if [ ! "${oldVersion}" = "${targetVersion}" ]; then
-  update-source-version git "${targetVersion}"
-  nixpkgs="$(git rev-parse --show-toplevel)"
-  default_nix="$nixpkgs/pkgs/applications/version-management/git/default.nix"
-  nix-build -A git
-  git add "${default_nix}"
-  git commit -m "git: ${oldVersion} -> ${targetVersion}"
-else
-  echo "git is already up-to-date"
-fi
diff --git a/pkgs/by-name/gi/git/docbook2texi.patch b/pkgs/by-name/gi/git/docbook2texi.patch
new file mode 100644
index 000000000000..f8f8ab86a9ce
--- /dev/null
+++ b/pkgs/by-name/gi/git/docbook2texi.patch
@@ -0,0 +1,38 @@
+This patch does two things: (1) use the right name for `docbook2texi',
+and (2) make sure `gitman.info' isn't produced since it's broken (duplicate
+node names).
+
+diff --git a/Documentation/Makefile b/Documentation/Makefile
+index 26a2342bea..ceccd67ebb 100644
+--- a/Documentation/Makefile
++++ b/Documentation/Makefile
+@@ -132,7 +132,7 @@ HTML_REPO = ../../git-htmldocs
+ 
+ MAKEINFO = makeinfo
+ INSTALL_INFO = install-info
+-DOCBOOK2X_TEXI = docbook2x-texi
++DOCBOOK2X_TEXI = docbook2texi
+ DBLATEX = dblatex
+ ASCIIDOC_DBLATEX_DIR = /etc/asciidoc/dblatex
+ DBLATEX_COMMON = -p $(ASCIIDOC_DBLATEX_DIR)/asciidoc-dblatex.xsl -s $(ASCIIDOC_DBLATEX_DIR)/asciidoc-dblatex.sty
+@@ -250,7 +250,7 @@ man1: $(DOC_MAN1)
+ man5: $(DOC_MAN5)
+ man7: $(DOC_MAN7)
+ 
+-info: git.info gitman.info
++info: git.info
+ 
+ pdf: user-manual.pdf
+ 
+@@ -266,10 +266,9 @@ install-man: man
+ 
+ install-info: info
+ 	$(INSTALL) -d -m 755 $(DESTDIR)$(infodir)
+-	$(INSTALL) -m 644 git.info gitman.info $(DESTDIR)$(infodir)
++	$(INSTALL) -m 644 git.info $(DESTDIR)$(infodir)
+ 	if test -r $(DESTDIR)$(infodir)/dir; then \
+ 	  $(INSTALL_INFO) --info-dir=$(DESTDIR)$(infodir) git.info ;\
+-	  $(INSTALL_INFO) --info-dir=$(DESTDIR)$(infodir) gitman.info ;\
+ 	else \
+ 	  echo "No directory found in $(DESTDIR)$(infodir)" >&2 ; \
+ 	fi
diff --git a/pkgs/by-name/gi/git/git-send-email-honor-PATH.patch b/pkgs/by-name/gi/git/git-send-email-honor-PATH.patch
new file mode 100644
index 000000000000..40369921240b
--- /dev/null
+++ b/pkgs/by-name/gi/git/git-send-email-honor-PATH.patch
@@ -0,0 +1,36 @@
+diff --git a/Documentation/git-send-email.adoc b/Documentation/git-send-email.adoc
+index 5d13a856a7..5c9978c1e4 100644
+--- a/Documentation/git-send-email.adoc
++++ b/Documentation/git-send-email.adoc
+@@ -190,7 +190,7 @@ Sending
+ 	The command will be executed in the shell if necessary.  Default
+ 	is the value of `sendemail.sendmailCmd`.  If unspecified, and if
+ 	`--smtp-server` is also unspecified, `git send-email` will search
+-	for `sendmail` in `/usr/sbin`, `/usr/lib` and `$PATH`.
++	for `sendmail` in `$PATH`.
+ 
+ --smtp-encryption=<encryption>::
+ 	Specify in what way encrypting begins for the SMTP connection.
+@@ -247,7 +247,7 @@ a password is obtained using linkgit:git-credential[1].
+ 	If set, specifies the outgoing SMTP server to use (e.g.
+ 	`smtp.example.com` or a raw IP address).  If unspecified, and if
+ 	`--sendmail-cmd` is also unspecified, the default is to search
+-	for `sendmail` in `/usr/sbin`, `/usr/lib` and `$PATH` if such a
++	for `sendmail` in `$PATH` if such a
+ 	program is available, falling back to `localhost` otherwise.
+ +
+ For backward compatibility, this option can also specify a full pathname
+diff --git a/git-send-email.perl b/git-send-email.perl
+index 798d59b84f..69c9cc2a7d 100755
+--- a/git-send-email.perl
++++ b/git-send-email.perl
+@@ -1091,8 +1091,7 @@ sub expand_one_alias {
+ }
+ 
+ if (!defined $sendmail_cmd && !defined $smtp_server) {
+-	my @sendmail_paths = qw( /usr/sbin/sendmail /usr/lib/sendmail );
+-	push @sendmail_paths, map {"$_/sendmail"} split /:/, $ENV{PATH};
++	my @sendmail_paths = map {"$_/sendmail"} split /:/, $ENV{PATH};
+ 	foreach (@sendmail_paths) {
+ 		if (-x $_) {
+ 			$sendmail_cmd = $_;
diff --git a/pkgs/by-name/gi/git/git-sh-i18n.patch b/pkgs/by-name/gi/git/git-sh-i18n.patch
new file mode 100644
index 000000000000..721f2aa099c4
--- /dev/null
+++ b/pkgs/by-name/gi/git/git-sh-i18n.patch
@@ -0,0 +1,23 @@
+diff --git a/git-sh-i18n.sh b/git-sh-i18n.sh
+index e1d917fd27..e90f8e1414 100644
+--- a/git-sh-i18n.sh
++++ b/git-sh-i18n.sh
+@@ -26,7 +26,7 @@ then
+ elif test -n "$GIT_INTERNAL_GETTEXT_TEST_FALLBACKS"
+ then
+ 	: no probing necessary
+-elif type gettext.sh >/dev/null 2>&1
++elif type @gettext@/bin/gettext.sh >/dev/null 2>&1
+ then
+ 	# GNU libintl's gettext.sh
+ 	GIT_INTERNAL_GETTEXT_SH_SCHEME=gnu
+@@ -43,7 +43,8 @@ export GIT_INTERNAL_GETTEXT_SH_SCHEME
+ case "$GIT_INTERNAL_GETTEXT_SH_SCHEME" in
+ gnu)
+ 	# Use libintl's gettext.sh, or fall back to English if we can't.
+-	. gettext.sh
++	. @gettext@/bin/gettext.sh
++	export PATH=@gettext@/bin:$PATH
+ 	;;
+ gettext_without_eval_gettext)
+ 	# Solaris has a gettext(1) but no eval_gettext(1)
diff --git a/pkgs/by-name/gi/git/installCheck-path.patch b/pkgs/by-name/gi/git/installCheck-path.patch
new file mode 100644
index 000000000000..4b73d11744ba
--- /dev/null
+++ b/pkgs/by-name/gi/git/installCheck-path.patch
@@ -0,0 +1,13 @@
+diff --git a/t/test-lib.sh b/t/test-lib.sh
+index 8665b0a9b6..8bb892b1af 100644
+--- a/t/test-lib.sh
++++ b/t/test-lib.sh
+@@ -1227,7 +1227,7 @@ elif test -n "$GIT_TEST_INSTALLED"
+ then
+ 	GIT_EXEC_PATH=$($GIT_TEST_INSTALLED/git --exec-path)  ||
+ 	error "Cannot run git from $GIT_TEST_INSTALLED."
+-	PATH=$GIT_TEST_INSTALLED:$GIT_BUILD_DIR/t/helper:$PATH
++	PATH=$GIT_TEST_INSTALLED:$GIT_BUILD_DIR/t/helper:$GIT_BUILD_DIR:$PATH
+ 	GIT_EXEC_PATH=${GIT_TEST_EXEC_PATH:-$GIT_EXEC_PATH}
+ else # normal case, use ../bin-wrappers only unless $with_dashes:
+ 	if test -n "$no_bin_wrappers"
diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
new file mode 100644
index 000000000000..2835e6270b10
--- /dev/null
+++ b/pkgs/by-name/gi/git/package.nix
@@ -0,0 +1,581 @@
+{
+  fetchurl,
+  lib,
+  stdenv,
+  buildPackages,
+  curl,
+  openssl,
+  zlib-ng,
+  expat,
+  perlPackages,
+  python3,
+  gettext,
+  gnugrep,
+  gnused,
+  gawk,
+  coreutils, # needed at runtime by git-filter-branch etc
+  openssh,
+  pcre2,
+  bash,
+  asciidoc,
+  texinfo,
+  xmlto,
+  docbook2x,
+  docbook_xsl,
+  docbook_xml_dtd_45,
+  libxslt,
+  tcl,
+  tk,
+  makeWrapper,
+  libiconv,
+  libiconvReal,
+  svnSupport ? false,
+  subversionClient,
+  perlSupport ? stdenv.buildPlatform == stdenv.hostPlatform,
+  nlsSupport ? true,
+  osxkeychainSupport ? stdenv.hostPlatform.isDarwin,
+  guiSupport ? false,
+  # Disable the manual since libxslt doesn't seem to parse the files correctly.
+  withManual ? !stdenv.hostPlatform.useLLVM,
+  pythonSupport ? true,
+  withpcre2 ? true,
+  sendEmailSupport ? perlSupport,
+  nixosTests,
+  withLibsecret ? false,
+  pkg-config,
+  glib,
+  libsecret,
+  gzip, # needed at runtime by gitweb.cgi
+  withSsh ? false,
+  sysctl,
+  deterministic-host-uname, # trick Makefile into targeting the host platform when cross-compiling
+  doInstallCheck ? !stdenv.hostPlatform.isDarwin, # extremely slow on darwin
+  tests,
+}:
+
+assert osxkeychainSupport -> stdenv.hostPlatform.isDarwin;
+assert sendEmailSupport -> perlSupport;
+assert svnSupport -> perlSupport;
+
+let
+  version = "2.51.2";
+  svn = subversionClient.override { perlBindings = perlSupport; };
+  gitwebPerlLibs = with perlPackages; [
+    CGI
+    HTMLParser
+    CGIFast
+    FCGI
+    FCGIProcManager
+    HTMLTagCloud
+  ];
+  perlLibs = with perlPackages; [
+    LWP
+    URI
+    TermReadKey
+  ];
+  smtpPerlLibs = with perlPackages; [
+    libnet
+    NetSMTPSSL
+    IOSocketSSL
+    NetSSLeay
+    AuthenSASL
+    DigestHMAC
+  ];
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname =
+    "git"
+    + lib.optionalString svnSupport "-with-svn"
+    + lib.optionalString (
+      !svnSupport && !guiSupport && !sendEmailSupport && !withManual && !pythonSupport && !withpcre2
+    ) "-minimal";
+  inherit version;
+
+  src = fetchurl {
+    url =
+      if lib.strings.hasInfix "-rc" version then
+        "https://www.kernel.org/pub/software/scm/git/testing/git-${
+          builtins.replaceStrings [ "-" ] [ "." ] version
+        }.tar.xz"
+      else
+        "https://www.kernel.org/pub/software/scm/git/git-${version}.tar.xz";
+    hash = "sha256-Iz1xQ6LVjmB1Xu6bdvVZ7HPqKzwpf1tQMWKs6VlmtOM=";
+  };
+
+  outputs = [ "out" ] ++ lib.optional withManual "doc";
+  separateDebugInfo = true;
+  __structuredAttrs = true;
+
+  enableParallelBuilding = true;
+  enableParallelInstalling = true;
+
+  patches = [
+    # This patch does two things: (1) use the right name for `docbook2texi',
+    # and (2) make sure `gitman.info' isn't produced since it's broken
+    # (duplicate node names).
+    ./docbook2texi.patch
+    # Fix references to gettext.sh at runtime: hard-code it to
+    # ${pkgs.gettext}/bin/gettext.sh instead of assuming gettext.sh is in $PATH
+    ./git-sh-i18n.patch
+    # Do not search for sendmail in /usr, only in $PATH
+    ./git-send-email-honor-PATH.patch
+  ]
+  ++ lib.optionals withSsh [
+    # Hard-code the ssh executable to ${pkgs.openssh}/bin/ssh instead of
+    # searching in $PATH
+    ./ssh-path.patch
+  ];
+
+  postPatch = ''
+    # Fix references to gettext introduced by ./git-sh-i18n.patch
+    substituteInPlace git-sh-i18n.sh \
+        --subst-var-by gettext ${gettext}
+    substituteInPlace contrib/credential/libsecret/Makefile \
+        --replace-fail 'pkg-config' "$PKG_CONFIG"
+  ''
+  + lib.optionalString doInstallCheck ''
+    # ensure we are using the correct shell when executing the test scripts
+    patchShebangs t/*.sh
+  ''
+  + lib.optionalString withSsh ''
+    for x in connect.c git-gui/lib/remote_add.tcl ; do
+      substituteInPlace "$x" \
+        --subst-var-by ssh "${openssh}/bin/ssh"
+    done
+  '';
+
+  nativeBuildInputs = [
+    deterministic-host-uname
+    gettext
+    perlPackages.perl
+    makeWrapper
+    pkg-config
+  ]
+  ++ lib.optionals withManual [
+    asciidoc
+    texinfo
+    xmlto
+    docbook2x
+    docbook_xsl
+    docbook_xml_dtd_45
+    libxslt
+  ];
+  buildInputs = [
+    curl
+    openssl
+    zlib-ng
+    expat
+    (if stdenv.hostPlatform.isFreeBSD then libiconvReal else libiconv)
+    bash
+  ]
+  ++ lib.optionals perlSupport [ perlPackages.perl ]
+  ++ lib.optionals guiSupport [
+    tcl
+    tk
+  ]
+  ++ lib.optionals withpcre2 [ pcre2 ]
+  ++ lib.optionals withLibsecret [
+    glib
+    libsecret
+  ];
+
+  # required to support pthread_cancel()
+  env.NIX_LDFLAGS =
+    lib.optionalString (stdenv.cc.isGNU && stdenv.hostPlatform.libc == "glibc") "-lgcc_s"
+    + lib.optionalString (stdenv.hostPlatform.isFreeBSD) "-lthr";
+
+  configureFlags = [
+    "ac_cv_prog_CURL_CONFIG=${lib.getDev curl}/bin/curl-config"
+  ]
+  ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+    "ac_cv_fread_reads_directories=yes"
+    "ac_cv_snprintf_returns_bogus=no"
+    "ac_cv_iconv_omits_bom=no"
+  ];
+
+  preBuild = ''
+    makeFlagsArray+=( perllibdir=$out/$(perl -MConfig -wle 'print substr $Config{installsitelib}, 1 + length $Config{siteprefixexp}') )
+  '';
+
+  makeFlags = [
+    "prefix=\${out}"
+    "ZLIB_NG=1"
+  ]
+  # Git does not allow setting a shell separately for building and run-time.
+  # Therefore lets leave it at the default /bin/sh when cross-compiling
+  ++ lib.optional (stdenv.buildPlatform == stdenv.hostPlatform) "SHELL_PATH=${stdenv.shell}"
+  ++ (if perlSupport then [ "PERL_PATH=${perlPackages.perl}/bin/perl" ] else [ "NO_PERL=1" ])
+  ++ (if pythonSupport then [ "PYTHON_PATH=${python3}/bin/python" ] else [ "NO_PYTHON=1" ])
+  ++ lib.optionals stdenv.hostPlatform.isSunOS [
+    "INSTALL=install"
+    "NO_INET_NTOP="
+    "NO_INET_PTON="
+  ]
+  ++ (if stdenv.hostPlatform.isDarwin then [ "NO_APPLE_COMMON_CRYPTO=1" ] else [ "sysconfdir=/etc" ])
+  ++ lib.optionals stdenv.hostPlatform.isMusl [
+    "NO_SYS_POLL_H=1"
+    "NO_GETTEXT=YesPlease"
+  ]
+  ++ lib.optional withpcre2 "USE_LIBPCRE2=1"
+  ++ lib.optional (!nlsSupport) "NO_GETTEXT=1"
+  # git-gui refuses to start with the version of tk distributed with
+  # macOS Catalina. We can prevent git from building the .app bundle
+  # by specifying an invalid tk framework. The postInstall step will
+  # then ensure that git-gui uses tcl/tk from nixpkgs, which is an
+  # acceptable version.
+  #
+  # See https://github.com/Homebrew/homebrew-core/commit/dfa3ccf1e7d3901e371b5140b935839ba9d8b706
+  ++ lib.optional stdenv.hostPlatform.isDarwin "TKFRAMEWORK=/nonexistent";
+
+  disallowedReferences = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+    stdenv.shellPackage
+  ];
+
+  postBuild = ''
+    # Set up the flags array for make in the same way as for the main build
+    # phase from stdenv.
+    local flagsArray=(
+        ''${enableParallelBuilding:+-j''${NIX_BUILD_CORES}}
+        SHELL="$SHELL"
+    )
+    concatTo flagsArray makeFlags makeFlagsArray buildFlags buildFlagsArray
+    echoCmd 'build flags' "''${flagsArray[@]}"
+  ''
+  + lib.optionalString withManual ''
+    # Need to build the main Git documentation before building the
+    # contrib/subtree documentation, as the latter depends on the
+    # asciidoc.conf file created by the former.
+    make -C Documentation PERL_PATH=${lib.getExe buildPackages.perlPackages.perl} "''${flagsArray[@]}"
+  ''
+  + ''
+    make -C contrib/subtree "''${flagsArray[@]}" all ${lib.optionalString withManual "doc"}
+  ''
+  + lib.optionalString perlSupport ''
+    make -C contrib/diff-highlight "''${flagsArray[@]}"
+  ''
+  + lib.optionalString osxkeychainSupport ''
+    make -C contrib/credential/osxkeychain "''${flagsArray[@]}"
+  ''
+  + lib.optionalString withLibsecret ''
+    make -C contrib/credential/libsecret "''${flagsArray[@]}"
+  ''
+  + ''
+    unset flagsArray
+  '';
+
+  ## Install
+
+  # WARNING: Do not `rm` or `mv` files from the source tree; use `cp` instead.
+  #          We need many of these files during the installCheckPhase.
+
+  installFlags = [ "NO_INSTALL_HARDLINKS=1" ];
+
+  preInstall =
+    lib.optionalString osxkeychainSupport ''
+      mkdir -p $out/libexec/git-core
+      ln -s $out/share/git/contrib/credential/osxkeychain/git-credential-osxkeychain $out/libexec/git-core/
+
+      # ideally unneeded, but added for backwards compatibility
+      mkdir -p $out/bin
+      ln -s $out/libexec/git-core/git-credential-osxkeychain $out/bin/
+
+      rm -f $PWD/contrib/credential/osxkeychain/git-credential-osxkeychain.o
+    ''
+    + lib.optionalString withLibsecret ''
+      mkdir -p $out/libexec/git-core
+      ln -s $out/share/git/contrib/credential/libsecret/git-credential-libsecret $out/libexec/git-core/
+
+      # ideally unneeded, but added for backwards compatibility
+      mkdir -p $out/bin
+      ln -s $out/libexec/git-core/git-credential-libsecret $out/bin/
+
+      rm -f $PWD/contrib/credential/libsecret/git-credential-libsecret.o
+    '';
+
+  postInstall = ''
+    # Set up the flags array for make in the same way as for the main install
+    # phase from stdenv.
+    local flagsArray=(
+        ''${enableParallelInstalling:+-j''${NIX_BUILD_CORES}}
+        SHELL="$SHELL"
+    )
+    concatTo flagsArray makeFlags makeFlagsArray installFlags installFlagsArray
+    echoCmd 'install flags' "''${flagsArray[@]}"
+
+    # Install git-subtree.
+    make -C contrib/subtree "''${flagsArray[@]}" install ${lib.optionalString withManual "install-doc"}
+    rm -rf contrib/subtree
+
+    # Install contrib stuff.
+    mkdir -p $out/share/git
+    cp -a contrib $out/share/git/
+    mkdir -p $out/share/bash-completion/completions
+    ln -s $out/share/git/contrib/completion/git-prompt.sh $out/share/bash-completion/completions/
+
+    # grep is a runtime dependency, need to patch so that it's found
+    substituteInPlace $out/libexec/git-core/git-sh-setup \
+        --replace ' grep' ' ${gnugrep}/bin/grep' \
+        --replace ' egrep' ' ${gnugrep}/bin/egrep'
+
+    # Fix references to the perl, sed, awk and various coreutil binaries used by
+    # shell scripts that git calls (e.g. filter-branch)
+    SCRIPT="$(cat <<'EOS'
+      BEGIN{
+        @a=(
+          '${gnugrep}/bin/grep', '${gnused}/bin/sed', '${gawk}/bin/awk',
+          '${coreutils}/bin/cut', '${coreutils}/bin/basename', '${coreutils}/bin/dirname',
+          '${coreutils}/bin/wc', '${coreutils}/bin/tr'
+          ${lib.optionalString perlSupport ", '${perlPackages.perl}/bin/perl'"}
+        );
+      }
+      foreach $c (@a) {
+        $n=(split("/", $c))[-1];
+        s|(?<=[^#][^/.-])\b''${n}(?=\s)|''${c}|g
+      }
+    EOS
+    )"
+    perl -0777 -i -pe "$SCRIPT" \
+      $out/libexec/git-core/git-{sh-setup,filter-branch,merge-octopus,mergetool,quiltimport,request-pull,submodule,subtree,web--browse}
+
+
+    # Also put git-http-backend into $PATH, so that we can use smart
+    # HTTP(s) transports for pushing
+    ln -s $out/libexec/git-core/git-http-backend $out/bin/git-http-backend
+    ln -s $out/share/git/contrib/git-jump/git-jump $out/bin/git-jump
+  ''
+  + lib.optionalString perlSupport ''
+    # wrap perl commands
+    makeWrapper "$out/share/git/contrib/credential/netrc/git-credential-netrc.perl" $out/libexec/git-core/git-credential-netrc \
+                --set PERL5LIB   "$out/${perlPackages.perl.libPrefix}:${perlPackages.makePerlPath perlLibs}"
+    # ideally unneeded, but added for backwards compatibility
+    ln -s $out/libexec/git-core/git-credential-netrc $out/bin/
+
+    wrapProgram $out/libexec/git-core/git-cvsimport \
+                --set GITPERLLIB "$out/${perlPackages.perl.libPrefix}:${perlPackages.makePerlPath perlLibs}"
+    wrapProgram $out/libexec/git-core/git-archimport \
+                --set GITPERLLIB "$out/${perlPackages.perl.libPrefix}:${perlPackages.makePerlPath perlLibs}"
+    wrapProgram $out/libexec/git-core/git-instaweb \
+                --set GITPERLLIB "$out/${perlPackages.perl.libPrefix}:${perlPackages.makePerlPath perlLibs}"
+    wrapProgram $out/libexec/git-core/git-cvsexportcommit \
+                --set GITPERLLIB "$out/${perlPackages.perl.libPrefix}:${perlPackages.makePerlPath perlLibs}"
+
+    # gzip (and optionally bzip2, xz, zip) are runtime dependencies for
+    # gitweb.cgi, need to patch so that it's found
+    sed -i -e "s|'compressor' => \['gzip'|'compressor' => ['${gzip}/bin/gzip'|" \
+        $out/share/gitweb/gitweb.cgi
+    # Give access to CGI.pm and friends (was removed from perl core in 5.22)
+    for p in ${lib.concatStringsSep " " gitwebPerlLibs}; do
+        sed -i -e "/use CGI /i use lib \"$p/${perlPackages.perl.libPrefix}\";" \
+            "$out/share/gitweb/gitweb.cgi"
+    done
+  ''
+
+  + (
+    if svnSupport then
+      ''
+        # wrap git-svn
+        wrapProgram $out/libexec/git-core/git-svn \
+          --set GITPERLLIB "$out/${perlPackages.perl.libPrefix}:${
+            perlPackages.makePerlPath (perlLibs ++ [ svn.out ])
+          }" \
+          --prefix PATH : "${svn.out}/bin"
+      ''
+    else
+      ''
+        rm $out/libexec/git-core/git-svn
+      ''
+  )
+
+  + (
+    if sendEmailSupport then
+      ''
+        # wrap git-send-email
+        wrapProgram $out/libexec/git-core/git-send-email \
+                     --set GITPERLLIB "$out/${perlPackages.perl.libPrefix}:${perlPackages.makePerlPath smtpPerlLibs}"
+      ''
+    else
+      ''
+        rm $out/libexec/git-core/git-send-email
+      ''
+  )
+
+  + lib.optionalString withManual ''
+    # Install man pages
+    make "''${flagsArray[@]}" install install-html \
+      -C Documentation
+  ''
+
+  + (
+    if guiSupport then
+      ''
+        # Wrap Tcl/Tk programs
+        for prog in bin/gitk libexec/git-core/{git-gui,git-citool,git-gui--askpass}; do
+          sed -i -e "s|exec 'wish'|exec '${tk}/bin/wish'|g" \
+                 -e "s|exec wish|exec '${tk}/bin/wish'|g" \
+                 "$out/$prog"
+        done
+        ln -s $out/share/git/contrib/completion/git-completion.bash $out/share/bash-completion/completions/gitk
+      ''
+    else
+      ''
+        for prog in bin/gitk libexec/git-core/git-gui; do
+          rm "$out/$prog"
+        done
+      ''
+  )
+  + lib.optionalString osxkeychainSupport ''
+    # enable git-credential-osxkeychain on darwin if desired (default)
+    mkdir -p $out/etc
+    cat > $out/etc/gitconfig << EOF
+    [credential]
+      helper = osxkeychain
+    EOF
+  ''
+  + ''
+    unset flagsArray
+  '';
+
+  ## InstallCheck
+
+  doCheck = false;
+  inherit doInstallCheck;
+
+  installCheckTarget = "test";
+
+  # see also installCheckFlagsArray
+  installCheckFlags = [
+    "DEFAULT_TEST_TARGET=prove"
+    "PERL_PATH=${buildPackages.perl}/bin/perl"
+  ];
+
+  nativeInstallCheckInputs = lib.optional (
+    stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isFreeBSD
+  ) sysctl;
+
+  preInstallCheck = ''
+    # Some tests break with high concurrency
+    # https://github.com/NixOS/nixpkgs/pull/403237
+    if ((NIX_BUILD_CORES > 32)); then
+      NIX_BUILD_CORES=32
+    fi
+
+    installCheckFlagsArray+=(
+      GIT_PROVE_OPTS="--jobs $NIX_BUILD_CORES --failures --state=failed,save"
+      GIT_TEST_INSTALLED=$out/bin
+      ${lib.optionalString (!svnSupport) "NO_SVN_TESTS=y"}
+    )
+
+    function disable_test {
+      local test=$1 pattern=$2
+      if [ $# -eq 1 ]; then
+        mv t/{,skip-}$test.sh || true
+      else
+        sed -i t/$test.sh \
+          -e "/^\s*test_expect_.*$pattern/,/^\s*' *\$/{s/^/: #/}"
+      fi
+    }
+
+    # Shared permissions are forbidden in sandbox builds:
+    substituteInPlace t/test-lib.sh \
+      --replace "test_set_prereq POSIXPERM" ""
+    # TODO: Investigate while these still fail (without POSIXPERM):
+    # Tested to fail: 2.46.0
+    disable_test t0001-init 'shared overrides system'
+    # Tested to fail: 2.46.0
+    disable_test t0001-init 'init honors global core.sharedRepository'
+    # Tested to fail: 2.46.0
+    disable_test t1301-shared-repo
+    # /build/git-2.44.0/contrib/completion/git-completion.bash: line 452: compgen: command not found
+    disable_test t9902-completion
+  ''
+  + lib.optionalString (!sendEmailSupport) ''
+    # Disable sendmail tests
+    disable_test t9001-send-email
+  ''
+  + ''
+    # Flaky tests:
+    disable_test t0027-auto-crlf
+    disable_test t1451-fsck-buffer
+    disable_test t5319-multi-pack-index
+    disable_test t6421-merge-partial-clone
+    disable_test t7504-commit-msg-hook
+    disable_test t5515-fetch-merge-logic
+    disable_test t4104-apply-boundary
+    disable_test t7002-mv-sparse-checkout
+    disable_test t4122-apply-symlink-inside
+    disable_test t7513-interpret-trailers
+    disable_test t2200-add-update
+
+    # Fails reproducibly on ZFS on Linux with formD normalization
+    disable_test t0021-conversion
+    disable_test t3910-mac-os-precompose
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # XXX: Some tests added in 2.24.0 fail.
+    # Please try to re-enable on the next release.
+    disable_test t7816-grep-binary-pattern
+    # fail (as of 2.33.0)
+    #===(   18623;1208  8/?  224/?  2/? )= =fatal: Not a valid object name refs/tags/signed-empty
+    disable_test t6300-for-each-ref
+    # not ok 1 - populate workdir (with 2.33.1 on x86_64-darwin)
+    disable_test t5003-archive-zip
+  ''
+  + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
+    disable_test t7527-builtin-fsmonitor
+  ''
+  +
+    lib.optionalString (stdenv.hostPlatform.isStatic && stdenv.hostPlatform.system == "x86_64-linux")
+      ''
+        # https://github.com/NixOS/nixpkgs/pull/394957
+        # > t2082-parallel-checkout-attributes.sh            (Wstat: 256 (exited 1) Tests: 5 Failed: 1)
+        disable_test t2082-parallel-checkout-attributes
+      ''
+  + lib.optionalString stdenv.hostPlatform.isMusl ''
+    # Test fails (as of 2.17.0, musl 1.1.19)
+    disable_test t3900-i18n-commit
+    # Fails largely due to assumptions about BOM
+    # Tested to fail: 2.18.0
+    disable_test t0028-working-tree-encoding
+  '';
+
+  stripDebugList = [
+    "lib"
+    "libexec"
+    "bin"
+    "share/git/contrib/credential"
+  ];
+
+  passthru = {
+    shellPath = "/bin/git-shell";
+    tests = {
+      withInstallCheck = finalAttrs.finalPackage.overrideAttrs (_: {
+        doInstallCheck = true;
+      });
+      buildbot-integration = nixosTests.buildbot;
+    }
+    // tests.fetchgit;
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    homepage = "https://git-scm.com/";
+    description = "Distributed version control system";
+    license = lib.licenses.gpl2;
+    changelog = "https://github.com/git/git/blob/v${version}/Documentation/RelNotes/${version}.txt";
+
+    longDescription = ''
+      Git, a popular distributed version control system designed to
+      handle very large projects with speed and efficiency.
+    '';
+
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      wmertens
+      kashw2
+      me-and
+      philiptaron
+    ];
+    mainProgram = "git";
+  };
+})
diff --git a/pkgs/by-name/gi/git/ssh-path.patch b/pkgs/by-name/gi/git/ssh-path.patch
new file mode 100644
index 000000000000..71cdc694ac31
--- /dev/null
+++ b/pkgs/by-name/gi/git/ssh-path.patch
@@ -0,0 +1,26 @@
+diff --git a/connect.c b/connect.c
+index 4813f005ab..b3f12f3268 100644
+--- a/connect.c
++++ b/connect.c
+@@ -1183,7 +1183,7 @@ static void fill_ssh_args(struct child_process *conn, const char *ssh_host,
+ 
+ 		ssh = getenv("GIT_SSH");
+ 		if (!ssh)
+-			ssh = "ssh";
++			ssh = "@ssh@";
+ 		variant = determine_ssh_variant(ssh, 0);
+ 	}
+ 
+diff --git a/git-gui/lib/remote_add.tcl b/git-gui/lib/remote_add.tcl
+index 480a6b30d0..7817204241 100644
+--- a/git-gui/lib/remote_add.tcl
++++ b/git-gui/lib/remote_add.tcl
+@@ -139,7 +139,7 @@ method _add {} {
+ 		# Parse the location
+ 		if { [regexp {(?:git\+)?ssh://([^/]+)(/.+)} $location xx host path]
+ 		     || [regexp {([^:][^:]+):(.+)} $location xx host path]} {
+-			set ssh ssh
++			set ssh @ssh@
+ 			if {[info exists env(GIT_SSH)]} {
+ 				set ssh $env(GIT_SSH)
+ 			}
diff --git a/pkgs/by-name/gi/git/update.sh b/pkgs/by-name/gi/git/update.sh
new file mode 100755
index 000000000000..7aa1e90d53b3
--- /dev/null
+++ b/pkgs/by-name/gi/git/update.sh
@@ -0,0 +1,19 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl common-updater-scripts jq git
+
+set -eu -o pipefail
+
+oldVersion="$(nix-instantiate --eval -E "with import ./. {}; lib.getVersion git" | tr -d '"')"
+latestTag="$(git ls-remote --tags --sort="v:refname" https://github.com/git/git.git | grep -v '{}' | grep -v '\-rc' | tail -1 | sed 's|^.*/v\(.*\)|\1|')"
+targetVersion="${1:-$latestTag}"
+
+if [ ! "${oldVersion}" = "${targetVersion}" ]; then
+  update-source-version git "${targetVersion}"
+  nixpkgs="$(git rev-parse --show-toplevel)"
+  default_nix="$nixpkgs/pkgs/applications/version-management/git/default.nix"
+  nix-build -A git
+  git add "${default_nix}"
+  git commit -m "git: ${oldVersion} -> ${targetVersion}"
+else
+  echo "git is already up-to-date"
+fi
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 538c13d721f1..a3e188f3815b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1150,22 +1150,6 @@ with pkgs;
 
   ### APPLICATIONS/VERSION-MANAGEMENT
 
-  git = callPackage ../applications/version-management/git {
-    perlLibs = [
-      perlPackages.LWP
-      perlPackages.URI
-      perlPackages.TermReadKey
-    ];
-    smtpPerlLibs = [
-      perlPackages.libnet
-      perlPackages.NetSMTPSSL
-      perlPackages.IOSocketSSL
-      perlPackages.NetSSLeay
-      perlPackages.AuthenSASL
-      perlPackages.DigestHMAC
-    ];
-  };
-
   # The full-featured Git.
   gitFull = git.override {
     svnSupport = stdenv.buildPlatform == stdenv.hostPlatform;
