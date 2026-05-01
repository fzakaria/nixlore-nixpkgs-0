From: "Diego" <diego@strebel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnupg_25_experimental: init at 2.5.24
Date: Fri, 01 May 2026 20:20:03 +0000
Message-ID: <515601.patch.ec6a1ac48b67@nixpkgs.nixlore.dev>
In-Reply-To: <515601@nixpkgs.nixlore.dev>
References: <515601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515601/commits/ec6a1ac48b678e22f9c4e4c7177c17affcfade08
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/gnupg.nix              |  10 +-
 nixos/tests/all-tests.nix                     |   5 +
 ...uce-openpgp-as-distinct-from-rfc4880.patch | 158 +++++++++++
 .../fix-libusb-include-path.patch             |  12 +
 .../gn/gnupg_25_experimental/package.nix      | 262 ++++++++++++++++++
 .../gn/gnupg_25_experimental/static.patch     | 215 ++++++++++++++
 6 files changed, 660 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnupg_25_experimental/0023-gpg-Reintroduce-openpgp-as-distinct-from-rfc4880.patch
 create mode 100644 pkgs/by-name/gn/gnupg_25_experimental/fix-libusb-include-path.patch
 create mode 100644 pkgs/by-name/gn/gnupg_25_experimental/package.nix
 create mode 100644 pkgs/by-name/gn/gnupg_25_experimental/static.patch

diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
index f78713ed8428..59928e528413 100644
--- a/nixos/modules/programs/gnupg.nix
+++ b/nixos/modules/programs/gnupg.nix
@@ -17,6 +17,12 @@ let
 
   cfg = config.programs.gnupg;
 
+  supervisedFlag =
+    if lib.versionAtLeast cfg.package.version "2.5.3" then
+      "--deprecated-supervised"
+    else
+      "--supervised";
+
   agentSettingsFormat = pkgs.formats.keyValue {
     mkKeyValue = lib.generators.mkKeyValueDefault { } " ";
   };
@@ -119,7 +125,7 @@ in
         Requires = [ "sockets.target" ];
       };
       serviceConfig = {
-        ExecStart = "${cfg.package}/bin/gpg-agent --supervised";
+        ExecStart = "${cfg.package}/bin/gpg-agent ${supervisedFlag}";
         ExecReload = "${cfg.package}/bin/gpgconf --reload gpg-agent";
       };
     };
@@ -190,7 +196,7 @@ in
         Requires = "dirmngr.socket";
       };
       serviceConfig = {
-        ExecStart = "${cfg.package}/bin/dirmngr --supervised";
+        ExecStart = "${cfg.package}/bin/dirmngr ${supervisedFlag}";
         ExecReload = "${cfg.package}/bin/gpgconf --reload dirmngr";
       };
     };
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1a5790fe9cd5..93c56079dda8 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -772,6 +772,11 @@ in
   gnome-flashback = runTest ./gnome-flashback.nix;
   gns3-server = runTest ./gns3-server.nix;
   gnupg = runTest ./gnupg.nix;
+  gnupg_25_experimental = runTest {
+    imports = [ ./gnupg.nix ];
+    name = lib.mkForce "gnupg_25_experimental";
+    nodes.machine.programs.gnupg.package = pkgs.gnupg_25_experimental;
+  };
   go-camo = runTest ./go-camo.nix;
   go-csp-collector = runTest ./go-csp-collector.nix;
   go-httpbin = runTest ./go-httpbin.nix;
diff --git a/pkgs/by-name/gn/gnupg_25_experimental/0023-gpg-Reintroduce-openpgp-as-distinct-from-rfc4880.patch b/pkgs/by-name/gn/gnupg_25_experimental/0023-gpg-Reintroduce-openpgp-as-distinct-from-rfc4880.patch
new file mode 100644
index 000000000000..5026d2e36cbd
--- /dev/null
+++ b/pkgs/by-name/gn/gnupg_25_experimental/0023-gpg-Reintroduce-openpgp-as-distinct-from-rfc4880.patch
@@ -0,0 +1,158 @@
+From f149ead6f32662d75039570b2b80e94991e62fdd Mon Sep 17 00:00:00 2001
+From: Daniel Kahn Gillmor <dkg@fifthhorseman.net>
+Date: Tue, 4 Feb 2025 01:11:08 -0500
+Subject: gpg: Reintroduce --openpgp as distinct from --rfc4880
+
+* common/compliance.{c,h}: add CO_OPENPGP
+* options.h: #define OPENPGP by analogy with RFC4880
+* g10/gpg.c (set_compliance_option): define oOpenPGP separately from
+oRFC4880; re-point oDE_VS to use oRFC4880 to avoid changing oDE_VS.
+* g10/misc.c (compliance_failure): Describe standards modes
+* doc/gpg.texi: (Compliance options): distinguish between --rfc4880
+and --openpgp
+--
+
+This change adopts baseline MTI digest algorithms for modern OpenPGP
+when --compliance=openpgp is supplied.
+
+Signed-off-by: Daniel Kahn Gillmor <dkg@fifthhorseman.net>
+---
+ common/compliance.c |  6 +++++-
+ common/compliance.h |  2 +-
+ doc/gpg.texi        | 15 ++++++---------
+ g10/gpg.c           |  6 ++++++
+ g10/misc.c          |  8 ++++++--
+ g10/options.h       |  1 +
+ 6 files changed, 25 insertions(+), 13 deletions(-)
+
+diff --git a/common/compliance.c b/common/compliance.c
+index 43a7892e5..b80cfcf1e 100644
+--- a/common/compliance.c
++++ b/common/compliance.c
+@@ -85,6 +85,7 @@ static int *
+ get_compliance_cache (enum gnupg_compliance_mode compliance, int for_rng)
+ {
+   static int r_gnupg   = -1, s_gnupg   = -1;
++  static int r_openpgp = -1, s_openpgp = -1;
+   static int r_rfc4880 = -1, s_rfc4880 = -1;
+   static int r_rfc2440 = -1, s_rfc2440 = -1;
+   static int r_pgp7    = -1, s_pgp7    = -1;
+@@ -96,6 +97,7 @@ get_compliance_cache (enum gnupg_compliance_mode compliance, int for_rng)
+   switch (compliance)
+     {
+     case CO_GNUPG:   ptr = for_rng? &r_gnupg   : &s_gnupg  ; break;
++    case CO_OPENPGP: ptr = for_rng? &r_openpgp : &s_openpgp; break;
+     case CO_RFC4880: ptr = for_rng? &r_rfc4880 : &s_rfc4880; break;
+     case CO_RFC2440: ptr = for_rng? &r_rfc2440 : &s_rfc2440; break;
+     case CO_PGP7:    ptr = for_rng? &r_pgp7    : &s_pgp7   ; break;
+@@ -742,6 +744,7 @@ gnupg_status_compliance_flag (enum gnupg_compliance_mode compliance)
+     {
+     case CO_GNUPG:
+       return "8";
++    case CO_OPENPGP:
+     case CO_RFC4880:
+     case CO_RFC2440:
+     case CO_PGP7:
+@@ -871,7 +874,8 @@ gnupg_compliance_option_string (enum gnupg_compliance_mode compliance)
+   switch (compliance)
+     {
+     case CO_GNUPG:   return "--compliance=gnupg";
+-    case CO_RFC4880: return "--compliance=openpgp";
++    case CO_OPENPGP: return "--compliance=openpgp";
++    case CO_RFC4880: return "--compliance=rfc4880";
+     case CO_RFC2440: return "--compliance=rfc2440";
+     case CO_PGP7:    return "--compliance=pgp7";
+     case CO_PGP8:    return "--compliance=pgp8";
+diff --git a/common/compliance.h b/common/compliance.h
+index 994869fc7..0b3d76ac8 100644
+--- a/common/compliance.h
++++ b/common/compliance.h
+@@ -38,7 +38,7 @@ void gnupg_initialize_compliance (int gnupg_module_name);
+ 
+ enum gnupg_compliance_mode
+   {
+-    CO_GNUPG, CO_RFC4880, CO_RFC2440,
++    CO_GNUPG, CO_OPENPGP, CO_RFC4880, CO_RFC2440,
+     CO_PGP7, CO_PGP8, CO_DE_VS, CO_FIPS
+   };
+ 
+diff --git a/doc/gpg.texi b/doc/gpg.texi
+index acca0c82a..018ec8659 100644
+--- a/doc/gpg.texi
++++ b/doc/gpg.texi
+@@ -3150,18 +3150,15 @@ gpg.conf file.
+ 
+ @item --openpgp
+ @opindex openpgp
+-Reset all packet, cipher and digest options to strict OpenPGP
+-behavior.  This option implies @option{--allow-old-cipher-algos}.  Use
+-this option to reset all previous options like @option{--s2k-*},
+-@option{--cipher-algo}, @option{--digest-algo} and
+-@option{--compress-algo} to OpenPGP compliant values. All PGP
+-workarounds are disabled.
++Set all packet, cipher and digest options to OpenPGP compatible
++(RFC-9580) behavior.  Note that not all of RFC-9580 is implemented by
++GnuPG.
+ 
+ @item --rfc4880
+ @opindex rfc4880
+-Reset all packet, cipher and digest options to strict RFC-4880
+-behavior.  This option implies @option{--allow-old-cipher-algos}.
+-Note that this is currently the same thing as @option{--openpgp}.
++Set all packet, cipher and digest options to strict RFC-4880 behavior.
++RFC-4880 is the legacy version of the OpenPGP standard.  This option
++implies @option{--allow-old-cipher-algos}.
+ 
+ @item --rfc4880bis
+ @opindex rfc4880bis
+diff --git a/g10/gpg.c b/g10/gpg.c
+index d9db8e457..ac638dd9f 100644
+--- a/g10/gpg.c
++++ b/g10/gpg.c
+@@ -2319,6 +2319,12 @@ set_compliance_option (enum cmd_and_opt_values option)
+       break;
+ 
+     case oOpenPGP:
++      /* use MTIs from RFC 9580 at least: */
++      set_compliance_option (oGnuPG);
++      opt.compliance = CO_OPENPGP;
++      opt.flags.dsa2 = 1;
++      opt.allow_freeform_uid = 1;
++      break;
+     case oRFC4880:
+       /* This is effectively the same as RFC2440, but with
+          "--enable-dsa2 --no-rfc2440-text --escape-from-lines
+diff --git a/g10/misc.c b/g10/misc.c
+index 468b1a4a5..f1348ff15 100644
+--- a/g10/misc.c
++++ b/g10/misc.c
+@@ -1425,12 +1425,16 @@ compliance_failure(void)
+       ver="GnuPG";
+       break;
+ 
+-    case CO_RFC4880:
++    case CO_OPENPGP:
+       ver="OpenPGP";
+       break;
+ 
++    case CO_RFC4880:
++      ver="OpenPGP (older, RFC 4880)";
++      break;
++
+     case CO_RFC2440:
+-      ver="OpenPGP (older)";
++      ver="OpenPGP (oldest, RFC 2440)";
+       break;
+ 
+     case CO_PGP7:
+diff --git a/g10/options.h b/g10/options.h
+--- a/g10/options.h
++++ b/g10/options.h
+@@ -418,6 +418,7 @@
+ /* Compliance test macros.  */
+ #define GNUPG   (opt.compliance==CO_GNUPG || opt.compliance==CO_DE_VS \
+                  || opt.compliance==CO_FIPS)
++#define OPENPGP (opt.compliance==CO_OPENPGP)
+ #define RFC2440 (opt.compliance==CO_RFC2440)
+ #define RFC4880 (opt.compliance==CO_RFC4880)
+ #define PGP7    (opt.compliance==CO_PGP7)
diff --git a/pkgs/by-name/gn/gnupg_25_experimental/fix-libusb-include-path.patch b/pkgs/by-name/gn/gnupg_25_experimental/fix-libusb-include-path.patch
new file mode 100644
index 000000000000..f20249b1cad1
--- /dev/null
+++ b/pkgs/by-name/gn/gnupg_25_experimental/fix-libusb-include-path.patch
@@ -0,0 +1,12 @@
+--- a/configure
++++ b/configure
+@@ -9281,8 +9281,7 @@ fi
+    { $as_echo "$as_me:${as_lineno-$LINENO}: checking libusb include dir" >&5
+ $as_echo_n "checking libusb include dir... " >&6; }
+    usb_incdir_found="no"
+-   for _incdir in "" "/usr/include/libusb-1.0" \
+-       "/usr/local/include/libusb-1.0" "/usr/pkg/include/libusb-1.0"; do
++   for _incdir in "$($PKG_CONFIG --variable=includedir libusb-1.0)/libusb-1.0"; do
+      _libusb_save_cppflags=$CPPFLAGS
+      if test -n "${_incdir}"; then
+        CPPFLAGS="-I${_incdir} ${CPPFLAGS}"
diff --git a/pkgs/by-name/gn/gnupg_25_experimental/package.nix b/pkgs/by-name/gn/gnupg_25_experimental/package.nix
new file mode 100644
index 000000000000..5a6749ad76c2
--- /dev/null
+++ b/pkgs/by-name/gn/gnupg_25_experimental/package.nix
@@ -0,0 +1,262 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchFromGitLab,
+  buildPackages,
+  pkg-config,
+  texinfo,
+  gettext,
+  libassuan,
+  libgcrypt,
+  libgpg-error,
+  libiconv,
+  libksba,
+  npth,
+  adns,
+  bzip2,
+  gnutls,
+  libusb1,
+  openldap,
+  readline,
+  sqlite,
+  zlib,
+  openssh,
+  enableMinimal ? false,
+  withPcsc ? !enableMinimal,
+  pcsclite,
+  guiSupport ? stdenv.hostPlatform.isDarwin,
+  pinentry-gnome3,
+  pinentry_mac,
+  withTpm2Tss ? !stdenv.hostPlatform.isDarwin && !enableMinimal,
+  tpm2-tss,
+  nixosTests,
+}:
+
+assert guiSupport -> !enableMinimal;
+
+let
+  pinentry = if stdenv.hostPlatform.isDarwin then pinentry_mac else pinentry-gnome3;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gnupg";
+  version = "2.5.24";
+
+  src = fetchurl {
+    url = "mirror://gnupg/gnupg/gnupg-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-vxSdAaK5/MDkWJuK6Gl9PVxVfqSO2Vo/pV3TsRh+YDk=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+  nativeBuildInputs = [
+    # XXX: do not add autoreconfHook without very careful testing!
+    # Problems that were identified during the last attempt:
+    #  • Prints a warning about being a development version not
+    #    suitable for production use.
+    #  • Smartcards do not work, at least without pcscd.
+
+    pkg-config
+    texinfo
+    libgpg-error
+    libgcrypt
+  ];
+  buildInputs = [
+    gettext
+    libassuan
+    libgcrypt
+    libgpg-error
+    libiconv
+    libksba
+    npth
+  ]
+  ++ lib.optionals (!enableMinimal) [
+    adns
+    bzip2
+    gnutls
+    libusb1
+    openldap
+    readline
+    sqlite
+    zlib
+  ]
+  ++ lib.optionals withTpm2Tss [ tpm2-tss ];
+
+  # FreePG (https://freepg.org) is a set of commonly-used patches for GnuPG that
+  # have not been merged upstream. It is used by Arch Linux, Debian, Fedora and
+  # NixOS, and is maintained by Andrew Gallagher.
+  #
+  # The main purpose of including these patches in Nixpkgs is to maintain
+  # compatibility with OpenPGP.
+  #
+  freepgPatches = fetchFromGitLab {
+    owner = "freepg";
+    repo = "gnupg";
+    # using rev until source-2.5.24-freepg exists
+    rev = "6099406aeebbb1447a3232bf57a742debcbab3cb";
+    hash = "sha256-a1ABzDOtWImPZrtl4/XDDmshMT4dj4n9U46jlwTlJ5Q=";
+  };
+
+  patches = [
+    # Without this, scdaemon isn't linked to libusb, causing smartcards to not work correctly
+    ./fix-libusb-include-path.patch
+    # Use pkg-config to find tss2-esys to fix static building
+    # Submitted upstream: https://dev.gnupg.org/D606
+    # The diff is larger than upstream because configure.ac was modified,
+    # requiring configure to be regenerated. For reasons we don't totally
+    # understand, regenerating configure has all sorts of other undesirable
+    # side effects. So to unbreak things, instead of regenerating configure,
+    # we can include just the configure changes relevant to the static patch
+    # in the patch file.
+    ./static.patch
+  ]
+  ++ lib.map (v: "${finalAttrs.freepgPatches}/master-freepg/" + v) [
+    "0002-gpg-accept-subkeys-with-a-good-revocation-but-no-sel.patch"
+    "0003-gpg-allow-import-of-previously-known-keys-even-witho.patch"
+    "0004-tests-add-test-cases-for-import-without-uid.patch"
+    "0005-gpg-drop-import-clean-from-default-keyserver-import-.patch"
+    "0008-avoid-systemd-deprecation-warning.patch"
+    "0009-Add-systemd-support-for-keyboxd.patch"
+    "0010-Ship-sample-systemd-unit-files.patch"
+    "0011-el-gamal-default-to-3072-bits.patch"
+    "0012-gpg-default-digest-algorithm-SHA512.patch"
+    "0013-gpg-Prefer-SHA-512-and-SHA-384-in-personal-digest.patch"
+    "0018-Avoid-simple-memory-dumps-via-ptrace.patch"
+    "0019-Disallow-compressed-signatures-and-certificates.patch"
+    "0020-ssh-agent-emulation-under-systemd-inject-SSH_AUTH_SO.patch"
+    "0022-gpg-emit-RSA-pubkey-algorithm-when-in-compatibility-.patch"
+  ]
+  # Local copy of 0023 with g10/options.h hunk adjusted for GnuPG 2.5.24
+  ++ [
+    ./0023-gpg-Reintroduce-openpgp-as-distinct-from-rfc4880.patch
+  ]
+  ++ lib.map (v: "${finalAttrs.freepgPatches}/master-freepg/" + v) [
+    "0024-gpg-Emit-LibrePGP-material-only-in-compliance-gnupg.patch"
+    "0025-gpg-gpgconf-list-report-actual-compliance-mode.patch"
+    "0026-gpg-Default-to-compliance-openpgp.patch"
+    "0027-gpg-Fix-newlines-in-Cleartext-Signature-Framework-CS.patch"
+    "0028-Revert-Remove-the-default-keyserver.patch"
+    "0029-Add-keyboxd-systemd-support.patch"
+    "0033-Support-large-RSA-keygen-in-non-batch-mode.patch"
+    "0034-gpg-Verify-Text-mode-Signatures-over-binary-Literal-.patch"
+    "0037-fix-up-version-reporting.patch"
+    "0040-Add-missing-test-files-to-EXTRA_DIST.patch"
+    "0041-skip-trust-packets-during-import-restore.patch"
+    "0042-compat-ignore-truncated-line.patch"
+    "0043-fail-on-unprintable-armor-headers.patch"
+  ];
+  postPatch =
+    # Switch the default key server to keys.openpgp.org
+    # The original motivation in 2019 was to switch away from the then-default SKS network: https://github.com/NixOS/nixpkgs/pull/63952
+    # In 2021 upstream also switched away, but to keyserver.ubuntu.com: https://dev.gnupg.org/rG47c4e3e00a7ef55f954c14b3c237496e54a853c1,
+    # while NixOS kept the keys.openpgp.org default: https://github.com/NixOS/nixpkgs/pull/159604
+    # TODO: Should this patch be removed so that the now-uncompromised default is used once again?
+    # A significant difference between the two seems to be that keys.openpgp.org is verifying keys, while keyserver.ubuntu.com isn't: https://unix.stackexchange.com/a/694528
+    # The keys.openpgp.org also has a great FAQ: https://keys.openpgp.org/about/faq
+    #
+    # FreePG patch 0028 restores a default keyserver (upstream removed it in
+    # 2.5.3), but only patches configure.ac. Since we don't regenerate
+    # configure, it has to be adjusted separately.
+    ''
+      substituteInPlace configure \
+        --replace-fail '"hkps://none"' '"hkps://keys.openpgp.org"'
+      substituteInPlace configure.ac \
+        --replace-fail "hkps://keyserver.ubuntu.com"  "hkps://keys.openpgp.org"
+      substituteInPlace doc/dirmngr.texi \
+        --replace-fail "https://keyserver.ubuntu.com" "https://keys.openpgp.org"
+    ''
+    + lib.optionalString (stdenv.hostPlatform.isLinux && withPcsc) ''
+      sed -i 's,"libpcsclite\.so[^"]*","${lib.getLib pcsclite}/lib/libpcsclite.so",g' scd/scdaemon.c
+    '';
+
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-implicit-function-declaration";
+
+  configureFlags = [
+    "--sysconfdir=/etc"
+    # Needed for large RSA key support (patch 0033)
+    "--enable-large-secmem"
+    "--with-libgpg-error-prefix=${libgpg-error.dev}"
+    "--with-libgcrypt-prefix=${libgcrypt.dev}"
+    "--with-libassuan-prefix=${libassuan.dev}"
+    "--with-ksba-prefix=${libksba.dev}"
+    "GPGRT_CONFIG=${lib.getDev libgpg-error}/bin/gpgrt-config"
+  ]
+  ++ lib.optional guiSupport "--with-pinentry-pgm=${pinentry}/${
+    pinentry.binaryPath or "bin/pinentry"
+  }"
+  ++ lib.optional withTpm2Tss "--with-tss=intel"
+  ++ lib.optional stdenv.hostPlatform.isDarwin "--disable-ccid-driver";
+
+  outputs = [
+    "out"
+    "info"
+    "man"
+    "doc"
+  ];
+
+  postInstall =
+    if enableMinimal then
+      ''
+        rm -r $out/{libexec,sbin,share}
+        for f in $(find $out/bin -type f -not -name gpg)
+        do
+          rm $f
+        done
+      ''
+    else
+      ''
+        # add gpg2 symlink to make sure git does not break when signing commits
+        ln -s $out/bin/gpg $out/bin/gpg2
+
+        # Make libexec tools available in PATH
+        for f in $out/libexec/*; do
+          if [[ "$(basename $f)" == "gpg-wks-client" ]]; then continue; fi
+          ln -s $f $out/bin/$(basename $f)
+        done
+      '';
+
+  enableParallelBuilding = true;
+
+  nativeCheckInputs = [
+    # A test would be skipped without SSH
+    openssh
+  ];
+  doCheck = !enableMinimal;
+
+  passthru.tests = nixosTests.gnupg_25_experimental;
+
+  meta = {
+    homepage = "https://gnupg.org";
+    changelog = "https://git.gnupg.org/cgi-bin/gitweb.cgi?p=gnupg.git;a=blob;f=NEWS;hb=refs/tags/gnupg-${finalAttrs.version}";
+    description = "Experimental release of the GNU Privacy Guard, a GPL OpenPGP implementation.";
+    license = lib.licenses.gpl3Plus;
+    longDescription = ''
+      The GNU Privacy Guard (GnuPG) is a free implementation of the
+      OpenPGP standard. It allows you to encrypt and sign your data
+      and communication, and provides a versatile key management
+      system as well as access modules for public key directories.
+      GnuPG is a command-line tool with features for easy integration
+      with other applications. A wealth of frontend applications and
+      libraries are available. GnuPG also provides support for S/MIME.
+
+      Note: GnuPG 2.5.x includes post-quantum cryptography (PQC)
+      functionality. Interoperability of its PQC algorithms and
+      associated key and message formats with other OpenPGP
+      implementations is not guaranteed. Do not assume that PQC
+      keys or messages created with GnuPG can be exchanged with
+      other implementations. Verify interoperability with your
+      intended communication partners before relying on these features.
+    '';
+    maintainers = with lib.maintainers; [
+      fpletz
+      sgo
+      dstremur
+    ];
+    teams = [ lib.teams.security-review ];
+    platforms = lib.platforms.all;
+    mainProgram = "gpg";
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "gnupg" finalAttrs.version;
+  };
+})
diff --git a/pkgs/by-name/gn/gnupg_25_experimental/static.patch b/pkgs/by-name/gn/gnupg_25_experimental/static.patch
new file mode 100644
index 000000000000..7aa3cd4e874e
--- /dev/null
+++ b/pkgs/by-name/gn/gnupg_25_experimental/static.patch
@@ -0,0 +1,215 @@
+From 5eec11089067947bd850e069651cfa9bf4c48d07 Mon Sep 17 00:00:00 2001
+From: Alyssa Ross <hi@alyssa.is>
+Date: Sun, 9 Feb 2025 08:51:32 +0100
+Subject: [PATCH] build: use pkg-config to find tss2-esys
+
+Otherwise, tss2-esys's dependencies (other tss2 libraries, OpenSSL)
+won't be linked when tss2-esys is a static library.
+---
+Link: https://dev.gnupg.org/D606
+
+ configure    | 132 ++++++++++++++++++++++++++++-----------------------
+ configure.ac |   5 +-
+ 2 files changed, 75 insertions(+), 62 deletions(-)
+
+diff --git a/configure b/configure
+index f5d8bef90..e7f4fb175 100755
+--- a/configure
++++ b/configure
+@@ -696,12 +696,12 @@ TEST_LIBTSS_FALSE
+ TEST_LIBTSS_TRUE
+ HAVE_LIBTSS_FALSE
+ HAVE_LIBTSS_TRUE
+-LIBTSS_CFLAGS
+-LIBTSS_LIBS
+ SWTPM
+ TSSSTARTUP
+ TPMSERVER
+ TSS_INCLUDE
++LIBTSS_LIBS
++LIBTSS_CFLAGS
+ W32SOCKLIBS
+ NETLIBS
+ CROSS_COMPILING_FALSE
+@@ -1030,7 +1030,9 @@ PKG_CONFIG_LIBDIR
+ SQLITE3_CFLAGS
+ SQLITE3_LIBS
+ LIBGNUTLS_CFLAGS
+-LIBGNUTLS_LIBS'
++LIBGNUTLS_LIBS
++LIBTSS_CFLAGS
++LIBTSS_LIBS'
+ 
+ 
+ # Initialize some variables set by options.
+@@ -1805,6 +1807,9 @@ Some influential environment variables:
+               C compiler flags for LIBGNUTLS, overriding pkg-config
+   LIBGNUTLS_LIBS
+               linker flags for LIBGNUTLS, overriding pkg-config
++  LIBTSS_CFLAGS
++              C compiler flags for LIBTSS, overriding pkg-config
++  LIBTSS_LIBS linker flags for LIBTSS, overriding pkg-config
+ 
+ Use these variables to override the choices made by `configure' or to help
+ it to find libraries and programs with nonstandard names/locations.
+@@ -15579,62 +15579,71 @@ else
+ fi
+ 
+   elif test "$with_tss" = intel; then
+-    { $as_echo "$as_me:${as_lineno-$LINENO}: checking for library containing Esys_Initialize" >&5
+-$as_echo_n "checking for library containing Esys_Initialize... " >&6; }
+-if ${ac_cv_search_Esys_Initialize+:} false; then :
+-  $as_echo_n "(cached) " >&6
+-else
+-  ac_func_search_save_LIBS=$LIBS
+-cat confdefs.h - <<_ACEOF >conftest.$ac_ext
+-/* end confdefs.h.  */
+-
+-/* Override any GCC internal prototype to avoid an error.
+-   Use char because int might match the return type of a GCC
+-   builtin and then its argument prototype would still apply.  */
+-#ifdef __cplusplus
+-extern "C"
+-#endif
+-char Esys_Initialize ();
+-int
+-main ()
+-{
+-return Esys_Initialize ();
+-  ;
+-  return 0;
+-}
+-_ACEOF
+-for ac_lib in '' tss2-esys; do
+-  if test -z "$ac_lib"; then
+-    ac_res="none required"
+-  else
+-    ac_res=-l$ac_lib
+-    LIBS="-l$ac_lib  $ac_func_search_save_LIBS"
+-  fi
+-  if ac_fn_c_try_link "$LINENO"; then :
+-  ac_cv_search_Esys_Initialize=$ac_res
+-fi
+-rm -f core conftest.err conftest.$ac_objext \
+-    conftest$ac_exeext
+-  if ${ac_cv_search_Esys_Initialize+:} false; then :
+-  break
+-fi
+-done
+-if ${ac_cv_search_Esys_Initialize+:} false; then :
+-
+-else
+-  ac_cv_search_Esys_Initialize=no
+-fi
+-rm conftest.$ac_ext
+-LIBS=$ac_func_search_save_LIBS
+-fi
+-{ $as_echo "$as_me:${as_lineno-$LINENO}: result: $ac_cv_search_Esys_Initialize" >&5
+-$as_echo "$ac_cv_search_Esys_Initialize" >&6; }
+-ac_res=$ac_cv_search_Esys_Initialize
+-if test "$ac_res" != no; then :
+-  test "$ac_res" = "none required" || LIBS="$ac_res $LIBS"
+-  have_libtss=Intel
+-else
+-  as_fn_error $? "Intel TPM Software Stack requested but not found" "$LINENO" 5
++  pkg_failed=no
++{ printf "%s\n" "$as_me:${as_lineno-$LINENO}: checking for LIBTSS" >&5
++printf %s "checking for LIBTSS... " >&6; }
++if test -n "$LIBTSS_CFLAGS"; then
++    pkg_cv_LIBTSS_CFLAGS="$LIBTSS_CFLAGS"
++ elif test -n "$PKG_CONFIG"; then
++    if test -n "$PKG_CONFIG" && \
++    { { printf "%s\n" "$as_me:${as_lineno-$LINENO}: \$PKG_CONFIG --exists --print-errors \"tss2-esys tss2-mu tss2-rc tss2-tctildr\""; } >&5
++  ($PKG_CONFIG --exists --print-errors "tss2-esys tss2-mu tss2-rc tss2-tctildr") 2>&5
++  ac_status=$?
++  printf "%s\n" "$as_me:${as_lineno-$LINENO}: \$? = $ac_status" >&5
++  test $ac_status = 0; }; then
++  pkg_cv_LIBTSS_CFLAGS=`$PKG_CONFIG --cflags "tss2-esys tss2-mu tss2-rc tss2-tctildr" 2>/dev/null`
++		      test "x$?" != "x0" && pkg_failed=yes
++else
++  pkg_failed=yes
++fi
++ else
++    pkg_failed=untried
++fi
++if test -n "$LIBTSS_LIBS"; then
++    pkg_cv_LIBTSS_LIBS="$LIBTSS_LIBS"
++ elif test -n "$PKG_CONFIG"; then
++    if test -n "$PKG_CONFIG" && \
++    { { printf "%s\n" "$as_me:${as_lineno-$LINENO}: \$PKG_CONFIG --exists --print-errors \"tss2-esys tss2-mu tss2-rc tss2-tctildr\""; } >&5
++  ($PKG_CONFIG --exists --print-errors "tss2-esys tss2-mu tss2-rc tss2-tctildr") 2>&5
++  ac_status=$?
++  printf "%s\n" "$as_me:${as_lineno-$LINENO}: \$? = $ac_status" >&5
++  test $ac_status = 0; }; then
++  pkg_cv_LIBTSS_LIBS=`$PKG_CONFIG --libs "tss2-esys tss2-mu tss2-rc tss2-tctildr" 2>/dev/null`
++		      test "x$?" != "x0" && pkg_failed=yes
++else
++  pkg_failed=yes
++fi
++ else
++    pkg_failed=untried
++fi
++if test $pkg_failed = yes; then
++        { printf "%s\n" "$as_me:${as_lineno-$LINENO}: result: no" >&5
++printf "%s\n" "no" >&6; }
++
++if $PKG_CONFIG --atleast-pkgconfig-version 0.20; then
++        _pkg_short_errors_supported=yes
++else
++        _pkg_short_errors_supported=no
++fi
++        if test $_pkg_short_errors_supported = yes; then
++	        LIBTSS_PKG_ERRORS=`$PKG_CONFIG --short-errors --print-errors --cflags --libs "tss2-esys tss2-mu tss2-rc tss2-tctildr" 2>&1`
++        else
++	        LIBTSS_PKG_ERRORS=`$PKG_CONFIG --print-errors --cflags --libs "tss2-esys tss2-mu tss2-rc tss2-tctildr" 2>&1`
++        fi
++	# Put the nasty error message in config.log where it belongs
++	echo "$LIBTSS_PKG_ERRORS" >&5
++
++	as_fn_error $? "Intel TPM Software Stack requested but not found" "$LINENO" 5
++elif test $pkg_failed = untried; then
++        { printf "%s\n" "$as_me:${as_lineno-$LINENO}: result: no" >&5
++printf "%s\n" "no" >&6; }
++	as_fn_error $? "Intel TPM Software Stack requested but not found" "$LINENO" 5
++else
++	LIBTSS_CFLAGS=$pkg_cv_LIBTSS_CFLAGS
++	LIBTSS_LIBS=$pkg_cv_LIBTSS_LIBS
++        { printf "%s\n" "$as_me:${as_lineno-$LINENO}: result: yes" >&5
++printf "%s\n" "yes" >&6; }
++	have_libtss=Intel
+ fi
+ 
+   else
+@@ -16768,7 +16783,6 @@ printf "%s\n" "$as_me: WARNING: Need Esys_TR_GetTpmHandle API (usually requires
+ 
+ fi
+ 
+-    LIBTSS_LIBS="$LIBS -ltss2-mu -ltss2-rc -ltss2-tctildr"
+ 
+ printf "%s\n" "#define HAVE_INTEL_TSS 1" >>confdefs.h
+ 
+diff --git a/configure.ac b/configure.ac
+index 94bc80583..e88d0f650 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -1574,8 +1574,8 @@ if test "$build_tpm2d" = "yes"; then
+     AC_SEARCH_LIBS([TSS_Create],[tss ibmtss],have_libtss=IBM,
+                    [AC_MSG_ERROR([IBM TPM Software Stack requested but not found])])
+   elif test "$with_tss" = intel; then
+-    AC_SEARCH_LIBS([Esys_Initialize],[tss2-esys],have_libtss=Intel,
+-                   [AC_MSG_ERROR([Intel TPM Software Stack requested but not found])])
++    PKG_CHECK_MODULES([LIBTSS], [tss2-esys tss2-mu tss2-rc tss2-tctildr],have_libtss=Intel,
++                      [AC_MSG_ERROR([Intel TPM Software Stack requested but not found])])
+   else
+     AC_MSG_ERROR([Invalid TPM Software Stack requested: $with_tss])
+   fi
+@@ -1605,7 +1605,6 @@ if test "$build_tpm2d" = "yes"; then
+ 	AC_MSG_WARN([Need Esys_TR_GetTpmHandle API (usually requires Intel TSS 2.4.0 or later, disabling TPM support)])
+ 	have_libtss=no
+     ])
+-    LIBTSS_LIBS="$LIBS -ltss2-mu -ltss2-rc -ltss2-tctildr"
+     AC_DEFINE(HAVE_INTEL_TSS, 1, [Defined if we have the Intel TSS])
+   fi
+   LIBS="$_save_libs"
+-- 
+2.51.0
