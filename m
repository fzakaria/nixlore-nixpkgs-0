From: "JyJyJcr" <JyJyJcr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linux-pam
Date: Sat, 04 Apr 2026 00:23:31 +0000
Message-ID: <506446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506446
X-GitHub-Login: JyJyJcr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

Create `flake.nix`:

```
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";
  };
  outputs = { self, nixpkgs }:
    let
      system = "aarch64-linux"; # change for your arch
      pkgs = import nixpkgs { inherit system; };
    in {
      packages.${system}.linux-pam = pkgs.linux-pam.overrideAttrs (old: {
        # Force rebuild by adding dummy env var
        NIX_DUMMY_FORCE_REBUILD = "1";

        # Commenting out the below one line seems to resolve the problem (see additional context below)
        # mesonFlags = old.mesonFlags ++ [(pkgs.lib.mesonOption "xml-catalog" "/dummy")];
      });
    };
}
```

Then run `nix build .#linux-pam --no-sandbox`.
Maybe the command exits successfully, but in such case, it only generate `result` but not `result-man`.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
structuredAttrs is enabled
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/zhd9pj32qc8ayji7fk52jixmir385jqj-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1 --libdir=/nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib --libexecdir=/nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/libexec --bindir=/nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/bin --sbindir=/nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/sbin --includedir=/nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/include --mandir=/nix/store/7svygk7przyi89ffrhhkg1ixcr064q9l-linux-pam-1.7.1-man/share/man --infodir=/nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/info --localedir=/nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale -Dauto_features=auto -Dwrap_mode=nodownload --buildtype=plain -Dlogind=enabled -Daudit=enabled -Dpam_lastlog=enabled -Dpam_unix=enabled -Dsysconfdir=etc -Delogind=disabled -Deconf=disabled -Dselinux=disabled -Dnis=disabled -Dxtests=false -Dexamples=false
The Meson build system
Version: 1.9.1
Source dir: /tmp/nix-build-linux-pam-1.7.1.drv-0/source
Build dir: /tmp/nix-build-linux-pam-1.7.1.drv-0/source/build
Build type: native build
Project name: Linux-PAM
Project version: 1.7.1
C compiler for the host machine: gcc (gcc 14.3.0 "gcc (GCC) 14.3.0")
C linker for the host machine: gcc ld.bfd 2.44
Host machine cpu family: aarch64
Host machine cpu: aarch64
Checking for size of "long" : 8 
Compiler for C supports arguments -Wbad-function-cast: YES 
Compiler for C supports arguments -Wcast-align: YES 
Compiler for C supports arguments -Wcast-align=strict: YES 
Compiler for C supports arguments -Wcast-qual: YES 
Compiler for C supports arguments -Wdeprecated: YES 
Compiler for C supports arguments -Wformat=2: YES 
Compiler for C supports arguments -Winit-self: YES 
Compiler for C supports arguments -Wmain: YES 
Compiler for C supports arguments -Wmissing-declarations: YES 
Compiler for C supports arguments -Wmissing-format-attribute: YES 
Compiler for C supports arguments -Wmissing-prototypes: YES 
Compiler for C supports arguments -Wnull-dereference: YES 
Compiler for C supports arguments -Wpointer-arith: YES 
Compiler for C supports arguments -Wreturn-type: YES 
Compiler for C supports arguments -Wshadow: YES 
Compiler for C supports arguments -Wstrict-prototypes: YES 
Compiler for C supports arguments -Wundef: YES 
Compiler for C supports arguments -Wuninitialized: YES 
Compiler for C supports arguments -Wunused: YES 
Compiler for C supports arguments -Wwrite-strings: YES 
Compiler for C supports arguments -Wzero-as-null-pointer-constant: NO 
Compiler for C supports link arguments -Wl,--fatal-warnings: YES 
Compiler for C supports link arguments -Wl,-O1: YES 
Compiler for C supports link arguments -Wl,-z,relro: YES 
Compiler for C supports link arguments -Wl,-z,now: YES 
Has header "crypt.h" : YES 
Has header "paths.h" : YES 
Has header "sys/random.h" : YES 
Checking for function "close_range" : YES 
Checking for function "explicit_bzero" : YES 
Checking for function "getdomainname" : YES 
Checking for function "getgrgid_r" : YES 
Checking for function "getgrnam_r" : YES 
Checking for function "getgrouplist" : YES 
Checking for function "getmntent_r" : YES 
Checking for function "getpwnam" : YES 
Checking for function "getpwnam_r" : YES 
Checking for function "getpwuid_r" : YES 
Checking for function "getrandom" : YES 
Checking for function "getspnam_r" : YES 
Checking for function "getutent_r" : YES 
Checking for function "innetgr" : YES 
Checking for function "memset_explicit" : NO 
Checking for function "quotactl" : YES 
Checking for function "ruserok" : YES 
Checking for function "ruserok_af" : YES 
Checking for function "unshare" : YES 
Fetching value of define "__NR_keyctl" : 219 
Fetching value of define "_PATH_MAILDIR" : "/var/mail" 
Run-time dependency dl found: YES
Run-time dependency intl found: YES
Checking for function "bindtextdomain" with dependency intl: YES 
Checking for function "dngettext" with dependency intl: YES 
Found pkg-config: YES (/nix/store/yv34a3lmrjvnm4bzizn97j112q19pk8z-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency audit found: YES 4.1.3
Checking for size of "struct audit_tty_status" : 8 
Checking whether type "struct audit_tty_status" has member "log_passwd" : YES 
Run-time dependency libcrypt found: YES 4.5.2
Checking for function "crypt_r" with dependency libcrypt: YES 
Dependency libeconf skipped: feature econf disabled
Dependency libselinux skipped: feature selinux disabled
Run-time dependency libsystemd found: YES 258
Run-time dependency systemd found: YES 258
Library db found: YES
Checking if "dbm_open in libdb" links: YES 
Library util found: YES
Checking for function "logwtmp" with dependency -lutil: YES 
Checking for function "lckpwdf" : YES 
Program xsltproc found: YES (/nix/store/5bhajirw2wsan2ar3gcg82nckkwz2d2f-libxslt-1.1.45-bin/bin/xsltproc)
Program xmllint found: YES (/nix/store/gsk8sp77jx67p9iq4yk3q2q1vvbh2wc5-libxml2-2.15.1-bin/bin/xmllint)
Program w3m found: YES (/nix/store/mnmdj1kyqalrhsrbmyd4k8jf2m9whk82-w3m-0.5.5/bin/w3m)
Program fop found: NO
Program xmlcatalog found: YES (/nix/store/gsk8sp77jx67p9iq4yk3q2q1vvbh2wc5-libxml2-2.15.1-bin/bin/xmlcatalog)
Program flex found: YES (/nix/store/wsya7cnqgsnn83sh68kw35vi3rqcasgl-flex-2.6.4/bin/flex)
Program bison found: NO
Program byacc found: NO
Program gettext found: YES (/nix/store/j0swfvvk145ppiyfcv0mr8hndpm385dh-gettext-0.25.1/bin/gettext)
Program msgfmt found: YES (/nix/store/j0swfvvk145ppiyfcv0mr8hndpm385dh-gettext-0.25.1/bin/msgfmt)
Program msginit found: YES (/nix/store/j0swfvvk145ppiyfcv0mr8hndpm385dh-gettext-0.25.1/bin/msginit)
Program msgmerge found: YES (/nix/store/j0swfvvk145ppiyfcv0mr8hndpm385dh-gettext-0.25.1/bin/msgmerge)
Program xgettext found: YES (/nix/store/j0swfvvk145ppiyfcv0mr8hndpm385dh-gettext-0.25.1/bin/xgettext)
Configuring config.h using configuration
Configuring pam_namespace_helper using configuration
Configuring pam_namespace.service using configuration
Build targets in project: 176

Linux-PAM 1.7.1

  User defined options
    audit        : enabled
    auto_features: auto
    bindir       : /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/bin
    buildtype    : plain
    econf        : disabled
    elogind      : disabled
    examples     : false
    includedir   : /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/include
    infodir      : /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/info
    libdir       : /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib
    libexecdir   : /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/libexec
    localedir    : /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale
    logind       : enabled
    mandir       : /nix/store/7svygk7przyi89ffrhhkg1ixcr064q9l-linux-pam-1.7.1-man/share/man
    nis          : disabled
    pam_lastlog  : enabled
    pam_unix     : enabled
    prefix       : /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1
    sbindir      : /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/sbin
    selinux      : disabled
    sysconfdir   : etc
    wrap_mode    : nodownload
    xtests       : false

Found ninja-1.13.1 at /nix/store/pz84fxiqmj1g1iwnx9i7zjw5nwjf349p-ninja-1.13.1/bin/ninja
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j4
[1/329] Compiling C object libpam_internal/libpam_internal.a.p/pam_debug.c.o
[2/329] Compiling C object libpam_internal/libpam_internal.a.p/pam_econf.c.o
[3/329] Compiling C object libpam/libpam.so.0.85.1.p/pam_account.c.o
[4/329] Compiling C object libpam/libpam.so.0.85.1.p/pam_auth.c.o
[5/329] Compiling C object libpam_internal/libpam_internal.a.p/pam_line.c.o
[6/329] Linking static target libpam_internal/libpam_internal.a
[7/329] Compiling C object libpam/libpam.so.0.85.1.p/pam_data.c.o
[8/329] Compiling C object libpam/libpam.so.0.85.1.p/pam_audit.c.o
[9/329] Compiling C object libpam/libpam.so.0.85.1.p/pam_delay.c.o
[10/329] Compiling C object libpam/libpam.so.0.85.1.p/pam_dynamic.c.o
[11/329] Compiling C object libpam/libpam.so.0.85.1.p/pam_end.c.o
[12/329] Compiling C object libpam/libpam.so.0.85.1.p/pam_dispatch.c.o
[13/329] Compiling C object libpam/libpam.so.0.85.1.p/pam_env.c.o
[14/329] Compiling C object libpam/libpam.so.0.85.1.p/pam_get_authtok.c.o
[15/329] Compiling C object libpam/libpam.so.0.85.1.p/pam_modutil_check_user.c.o
[16/329] Compiling C object libpam/libpam.so.0.85.1.p/pam_item.c.o
[17/329] Compiling C object libpam/libpam.so.0.85.1.p/pam_misc.c.o
[18/329] Compiling C object libpam/libpam.so.0.85.1.p/pam_modutil_cleanup.c.o
[19/329] Compiling C object libpam/libpam.so.0.85.1.p/pam_modutil_getgrgid.c.o
[20/329] Compiling C object libpam/libpam.so.0.85.1.p/pam_modutil_getlogin.c.o
[21/329] Compiling C object libpam/libpam.so.0.85.1.p/pam_handlers.c.o
[22/329] Compiling C object libpam/libpam.so.0.85.1.p/pam_modutil_getgrnam.c.o
[23/329] Compiling C object libpam/libpam.so.0.85.1.p/pam_modutil_getpwnam.c.o
[24/329] Compiling C object libpam/libpam.so.0.85.1.p/pam_modutil_getspnam.c.o
[25/329] Compiling C object libpam/libpam.so.0.85.1.p/pam_modutil_getpwuid.c.o
[26/329] Compiling C object libpam/libpam.so.0.85.1.p/pam_modutil_ingroup.c.o
[27/329] Compiling C object libpam/libpam.so.0.85.1.p/pam_modutil_ioloop.c.o
[28/329] Compiling C object libpam/libpam.so.0.85.1.p/pam_modutil_sanitize.c.o
[29/329] Compiling C object libpam/libpam.so.0.85.1.p/pam_modutil_searchkey.c.o
[30/329] Compiling C object libpam/libpam.so.0.85.1.p/pam_modutil_priv.c.o
[31/329] Compiling C object libpam/libpam.so.0.85.1.p/pam_prelude.c.o
[32/329] Compiling C object libpam/libpam.so.0.85.1.p/pam_password.c.o
[33/329] Compiling C object libpam/libpam.so.0.85.1.p/pam_session.c.o
[34/329] Compiling C object libpam/libpam.so.0.85.1.p/pam_strerror.c.o
[35/329] Compiling C object libpam/libpam.so.0.85.1.p/pam_start.c.o
[36/329] Compiling C object libpam/libpam.so.0.85.1.p/pam_syslog.c.o
[37/329] Compiling C object libpam/libpam.so.0.85.1.p/pam_vprompt.c.o
[38/329] Compiling C object libpamc/libpamc.so.0.82.1.p/pamc_client.c.o
[39/329] Linking target libpam/libpam.so.0.85.1
[40/329] Compiling C object libpamc/libpamc.so.0.82.1.p/pamc_converse.c.o
[41/329] Compiling C object libpam_misc/libpam_misc.so.0.82.1.p/help_env.c.o
[42/329] Generating symbol file libpam/libpam.so.0.85.1.p/libpam.so.0.85.1.symbols
[43/329] Compiling C object libpamc/libpamc.so.0.82.1.p/pamc_load.c.o
[44/329] Compiling C object tests/tst-dlopen.p/tst-dlopen.c.o
[45/329] Compiling C object tests/tst-pam_start.p/tst-pam_start.c.o
[46/329] Compiling C object tests/tst-pam_end.p/tst-pam_end.c.o
[47/329] Compiling C object tests/tst-pam_fail_delay.p/tst-pam_fail_delay.c.o
[48/329] Compiling C object tests/tst-pam_open_session.p/tst-pam_open_session.c.o
[49/329] Compiling C object tests/tst-pam_acct_mgmt.p/tst-pam_acct_mgmt.c.o
[50/329] Compiling C object libpam_misc/libpam_misc.so.0.82.1.p/misc_conv.c.o
[51/329] Compiling C object tests/tst-pam_close_session.p/tst-pam_close_session.c.o
[52/329] Compiling C object tests/tst-pam_authenticate.p/tst-pam_authenticate.c.o
[53/329] Compiling C object tests/tst-pam_chauthtok.p/tst-pam_chauthtok.c.o
[54/329] Compiling C object tests/tst-pam_setcred.p/tst-pam_setcred.c.o
[55/329] Compiling C object tests/tst-pam_get_authtok.p/tst-pam_get_authtok.c.o
[56/329] Compiling C object tests/tst-pam_get_item.p/tst-pam_get_item.c.o
[57/329] Compiling C object tests/tst-pam_getenvlist.p/tst-pam_getenvlist.c.o
[58/329] Compiling C object tests/tst-pam_set_item.p/tst-pam_set_item.c.o
[59/329] Compiling C object tests/tst-pam_get_user.p/tst-pam_get_user.c.o
[60/329] Compiling C object tests/tst-pam_get_data.p/tst-pam_get_data.c.o
[61/329] Compiling C object tests/tst-pam_start_confdir.p/tst-pam_start_confdir.c.o
[62/329] Compiling C object modules/pam_canonicalize_user/pam_canonicalize_user.so.p/pam_canonicalize_user.c.o
[63/329] Compiling C object tests/tst-pam_mkargv.p/tst-pam_mkargv.c.o
[64/329] Compiling C object tests/tst-pam_set_data.p/tst-pam_set_data.c.o
[65/329] Compiling C object modules/pam_debug/pam_debug.so.p/pam_debug.c.o
[66/329] Compiling C object modules/pam_debug/tst-pam_debug-retval.p/tst-pam_debug-retval.c.o
[67/329] Compiling C object modules/pam_deny/pam_deny.so.p/pam_deny.c.o
[68/329] Compiling C object modules/pam_deny/tst-pam_deny-retval.p/tst-pam_deny-retval.c.o
[69/329] Compiling C object modules/pam_canonicalize_user/tst-pam_canonicalize_user-retval.p/tst-pam_canonicalize_user-retval.c.o
[70/329] Compiling C object modules/pam_echo/pam_echo.so.p/pam_echo.c.o
[71/329] Compiling C object modules/pam_access/pam_access.so.p/pam_access.c.o
[72/329] Compiling C object modules/pam_echo/tst-pam_echo-retval.p/tst-pam_echo-retval.c.o
[73/329] Compiling C object modules/pam_faildelay/pam_faildelay.so.p/pam_faildelay.c.o
[74/329] Compiling C object modules/pam_env/tst-pam_env-retval.p/tst-pam_env-retval.c.o
[75/329] Compiling C object modules/pam_env/pam_env.so.p/pam_env.c.o
[76/329] Compiling C object modules/pam_exec/pam_exec.so.p/pam_exec.c.o
[77/329] Compiling C object modules/pam_faildelay/tst-pam_faildelay-retval.p/tst-pam_faildelay-retval.c.o
[78/329] Compiling C object modules/pam_faillock/pam_faillock.so.p/faillock.c.o
[79/329] Compiling C object modules/pam_faillock/pam_faillock.so.p/faillock_config.c.o
[80/329] Compiling C object modules/pam_faillock/pam_faillock.so.p/pam_faillock.c.o
[81/329] Compiling C object modules/pam_faillock/faillock.p/main.c.o
[82/329] Compiling C object modules/pam_faillock/faillock.p/faillock.c.o
[83/329] Compiling C object modules/pam_faillock/faillock.p/faillock_config.c.o
[84/329] Compiling C object modules/pam_filter/upperLOWER/upperLOWER.p/upperLOWER.c.o
[85/329] Compiling C object modules/pam_faillock/tst-pam_faillock-retval.p/tst-pam_faillock-retval.c.o
[86/329] Compiling C object modules/pam_ftp/pam_ftp.so.p/pam_ftp.c.o
[87/329] Compiling C object modules/pam_filter/pam_filter.so.p/pam_filter.c.o
[88/329] Compiling C object modules/pam_issue/pam_issue.so.p/pam_issue.c.o
[89/329] Compiling C object modules/pam_keyinit/pam_keyinit.so.p/pam_keyinit.c.o
[90/329] Compiling C object modules/pam_group/pam_group.so.p/pam_group.c.o
[91/329] Compiling C object modules/pam_listfile/pam_listfile.so.p/pam_listfile.c.o
[92/329] Compiling C object modules/pam_lastlog/pam_lastlog.so.p/pam_lastlog.c.o
[93/329] Compiling C object modules/pam_localuser/pam_localuser.so.p/pam_localuser.c.o
[94/329] Compiling C object modules/pam_loginuid/pam_loginuid.so.p/pam_loginuid.c.o
[95/329] Compiling C object modules/pam_localuser/tst-pam_localuser-retval.p/tst-pam_localuser-retval.c.o
[96/329] Compiling C object modules/pam_limits/pam_limits.so.p/pam_limits.c.o
[97/329] Compiling C object modules/pam_mkhomedir/pam_mkhomedir.so.p/pam_mkhomedir.c.o
[98/329] Compiling C object modules/pam_mail/pam_mail.so.p/pam_mail.c.o
[99/329] Compiling C object modules/pam_mkhomedir/mkhomedir_helper.p/mkhomedir_helper.c.o
[100/329] Compiling C object modules/pam_mkhomedir/tst-pam_mkhomedir-retval.p/tst-pam_mkhomedir-retval.c.o
[101/329] Compiling C object modules/pam_motd/pam_motd.so.p/pam_motd.c.o
[102/329] Compiling C object modules/pam_namespace/pam_namespace.so.p/md5.c.o
[103/329] Compiling C object modules/pam_listfile/tst-pam_listfile-retval.p/tst-pam_listfile-retval.c.o
[104/329] Compiling C object modules/pam_namespace/pam_namespace.so.p/argv_parse.c.o
[105/329] Compiling C object modules/pam_permit/pam_permit.so.p/pam_permit.c.o
[106/329] Compiling C object modules/pam_nologin/pam_nologin.so.p/pam_nologin.c.o
[107/329] Compiling C object modules/pam_permit/tst-pam_permit-retval.p/tst-pam_permit-retval.c.o
[108/329] Compiling C object modules/pam_pwhistory/pam_pwhistory.so.p/pam_pwhistory.c.o
[109/329] Compiling C object modules/pam_nologin/tst-pam_nologin-retval.p/tst-pam_nologin-retval.c.o
[110/329] Compiling C object modules/pam_pwhistory/pam_pwhistory.so.p/pwhistory_config.c.o
[111/329] Compiling C object modules/pam_pwhistory/pwhistory_helper.p/pwhistory_helper.c.o
[112/329] Compiling C object modules/pam_pwhistory/pam_pwhistory.so.p/opasswd.c.o
[113/329] Compiling C object modules/pam_namespace/pam_namespace.so.p/pam_namespace.c.o
[114/329] Compiling C object modules/pam_pwhistory/tst-pam_pwhistory-retval.p/tst-pam_pwhistory-retval.c.o
[115/329] Compiling C object modules/pam_pwhistory/pwhistory_helper.p/opasswd.c.o
[116/329] Compiling C object modules/pam_rhosts/pam_rhosts.so.p/pam_rhosts.c.o
[117/329] Compiling C object modules/pam_rootok/pam_rootok.so.p/pam_rootok.c.o
[118/329] Compiling C object modules/pam_rootok/tst-pam_rootok-retval.p/tst-pam_rootok-retval.c.o
[119/329] Compiling C object modules/pam_securetty/pam_securetty.so.p/pam_securetty.c.o
[120/329] Compiling C object modules/pam_shells/pam_shells.so.p/pam_shells.c.o
[121/329] Compiling C object modules/pam_setquota/pam_setquota.so.p/pam_setquota.c.o
[122/329] Compiling C object modules/pam_succeed_if/tst-pam_succeed_if-retval.p/tst-pam_succeed_if-retval.c.o
[123/329] Compiling C object modules/pam_stress/pam_stress.so.p/pam_stress.c.o
[124/329] Compiling C object modules/pam_succeed_if/pam_succeed_if.so.p/pam_succeed_if.c.o
[125/329] Compiling C object modules/pam_time/tst-pam_time-retval.p/tst-pam_time-retval.c.o
[126/329] Compiling C object modules/pam_time/pam_time.so.p/pam_time.c.o
[127/329] Compiling C object modules/pam_timestamp/pam_timestamp.so.p/hmacsha1.c.o
[128/329] Compiling C object modules/pam_timestamp/pam_timestamp.so.p/sha1.c.o
[129/329] Compiling C object modules/pam_timestamp/pam_timestamp.so.p/pam_timestamp.c.o
[130/329] Compiling C object modules/pam_timestamp/hmacfile.p/hmacfile.c.o
[131/329] Compiling C object modules/pam_timestamp/pam_timestamp_check.p/pam_timestamp_check.c.o
[132/329] Compiling C object modules/pam_timestamp/hmacfile.p/hmacsha1.c.o
[133/329] Compiling C object modules/pam_timestamp/hmacfile.p/sha1.c.o
[134/329] Compiling C object modules/pam_umask/pam_umask.so.p/pam_umask.c.o
[135/329] Compiling C object modules/pam_tty_audit/pam_tty_audit.so.p/pam_tty_audit.c.o
[136/329] Compiling C object modules/pam_unix/pam_unix.so.p/bigcrypt.c.o
[137/329] Compiling C object modules/pam_unix/pam_unix.so.p/pam_unix_acct.c.o
[138/329] Compiling C object modules/pam_unix/pam_unix.so.p/pam_unix_auth.c.o
[139/329] Compiling C object modules/pam_unix/pam_unix.so.p/pam_unix_sess.c.o
[140/329] Compiling C object modules/pam_unix/pam_unix.so.p/pam_unix_passwd.c.o
[141/329] Compiling C object modules/pam_unix/pam_unix.so.p/md5_good.c.o
[142/329] Compiling C object modules/pam_unix/pam_unix.so.p/passverify.c.o
[143/329] Compiling C object modules/pam_unix/pam_unix.so.p/support.c.o
[144/329] Compiling C object modules/pam_unix/pam_unix.so.p/md5_broken.c.o
[145/329] Compiling C object modules/pam_unix/unix_chkpwd.p/audit.c.o
[146/329] Compiling C object modules/pam_unix/unix_chkpwd.p/unix_chkpwd.c.o
[147/329] Compiling C object modules/pam_unix/unix_chkpwd.p/bigcrypt.c.o
[148/329] Compiling C object modules/pam_unix/bigcrypt.p/bigcrypt.c.o
[149/329] Compiling C object modules/pam_unix/bigcrypt.p/bigcrypt_main.c.o
[150/329] Compiling C object modules/pam_unix/unix_chkpwd.p/md5_good.c.o
[151/329] Compiling C object modules/pam_unix/unix_chkpwd.p/md5_broken.c.o
[152/329] Compiling C object modules/pam_warn/pam_warn.so.p/pam_warn.c.o
[153/329] Compiling C object modules/pam_usertype/pam_usertype.so.p/pam_usertype.c.o
[154/329] Compiling C object modules/pam_unix/unix_chkpwd.p/passverify.c.o
[155/329] Compiling C object modules/pam_userdb/pam_userdb.so.p/pam_userdb.c.o
[156/329] Building translation po/af/LC_MESSAGES/Linux-PAM-af.mo
[157/329] Building translation po/am/LC_MESSAGES/Linux-PAM-am.mo
[158/329] Building translation po/ar/LC_MESSAGES/Linux-PAM-ar.mo
[159/329] Building translation po/as/LC_MESSAGES/Linux-PAM-as.mo
[160/329] Building translation po/be/LC_MESSAGES/Linux-PAM-be.mo
[161/329] Building translation po/bg/LC_MESSAGES/Linux-PAM-bg.mo
[162/329] Compiling C object modules/pam_warn/tst-pam_warn-retval.p/tst-pam_warn-retval.c.o
[163/329] Building translation po/bn_IN/LC_MESSAGES/Linux-PAM-bn_IN.mo
[164/329] Building translation po/bn/LC_MESSAGES/Linux-PAM-bn.mo
[165/329] Building translation po/bs/LC_MESSAGES/Linux-PAM-bs.mo
[166/329] Building translation po/ca/LC_MESSAGES/Linux-PAM-ca.mo
[167/329] Building translation po/cs/LC_MESSAGES/Linux-PAM-cs.mo
[168/329] Building translation po/cy/LC_MESSAGES/Linux-PAM-cy.mo
[169/329] Building translation po/da/LC_MESSAGES/Linux-PAM-da.mo
[170/329] Building translation po/de_CH/LC_MESSAGES/Linux-PAM-de_CH.mo
[171/329] Building translation po/de/LC_MESSAGES/Linux-PAM-de.mo
[172/329] Building translation po/el/LC_MESSAGES/Linux-PAM-el.mo
[173/329] Compiling C object modules/pam_wheel/pam_wheel.so.p/pam_wheel.c.o
[174/329] Building translation po/eo/LC_MESSAGES/Linux-PAM-eo.mo
[175/329] Building translation po/es/LC_MESSAGES/Linux-PAM-es.mo
[176/329] Building translation po/et/LC_MESSAGES/Linux-PAM-et.mo
[177/329] Building translation po/eu/LC_MESSAGES/Linux-PAM-eu.mo
[178/329] Building translation po/fa/LC_MESSAGES/Linux-PAM-fa.mo
[179/329] Building translation po/fi/LC_MESSAGES/Linux-PAM-fi.mo
[180/329] Building translation po/fr/LC_MESSAGES/Linux-PAM-fr.mo
[181/329] Building translation po/ga/LC_MESSAGES/Linux-PAM-ga.mo
[182/329] Building translation po/gl/LC_MESSAGES/Linux-PAM-gl.mo
[183/329] Building translation po/gu/LC_MESSAGES/Linux-PAM-gu.mo
[184/329] Building translation po/he/LC_MESSAGES/Linux-PAM-he.mo
[185/329] Building translation po/hi/LC_MESSAGES/Linux-PAM-hi.mo
[186/329] Building translation po/hr/LC_MESSAGES/Linux-PAM-hr.mo
[187/329] Building translation po/hu/LC_MESSAGES/Linux-PAM-hu.mo
[188/329] Building translation po/ia/LC_MESSAGES/Linux-PAM-ia.mo
[189/329] Building translation po/id/LC_MESSAGES/Linux-PAM-id.mo
[190/329] Building translation po/is/LC_MESSAGES/Linux-PAM-is.mo
[191/329] Building translation po/it/LC_MESSAGES/Linux-PAM-it.mo
[192/329] Building translation po/ja/LC_MESSAGES/Linux-PAM-ja.mo
[193/329] Building translation po/ka/LC_MESSAGES/Linux-PAM-ka.mo
[194/329] Building translation po/kk/LC_MESSAGES/Linux-PAM-kk.mo
[195/329] Building translation po/km/LC_MESSAGES/Linux-PAM-km.mo
[196/329] Building translation po/kn/LC_MESSAGES/Linux-PAM-kn.mo
[197/329] Building translation po/ko/LC_MESSAGES/Linux-PAM-ko.mo
[198/329] Building translation po/kw_GB/LC_MESSAGES/Linux-PAM-kw_GB.mo
[199/329] Building translation po/ky/LC_MESSAGES/Linux-PAM-ky.mo
[200/329] Building translation po/lt/LC_MESSAGES/Linux-PAM-lt.mo
[201/329] Building translation po/lv/LC_MESSAGES/Linux-PAM-lv.mo
[202/329] Building translation po/mk/LC_MESSAGES/Linux-PAM-mk.mo
[203/329] Building translation po/mn/LC_MESSAGES/Linux-PAM-mn.mo
[204/329] Building translation po/ml/LC_MESSAGES/Linux-PAM-ml.mo
[205/329] Building translation po/mr/LC_MESSAGES/Linux-PAM-mr.mo
[206/329] Building translation po/ms/LC_MESSAGES/Linux-PAM-ms.mo
[207/329] Building translation po/my/LC_MESSAGES/Linux-PAM-my.mo
[208/329] Building translation po/nb/LC_MESSAGES/Linux-PAM-nb.mo
[209/329] Building translation po/ne/LC_MESSAGES/Linux-PAM-ne.mo
[210/329] Building translation po/nl/LC_MESSAGES/Linux-PAM-nl.mo
[211/329] Building translation po/nn/LC_MESSAGES/Linux-PAM-nn.mo
[212/329] Building translation po/or/LC_MESSAGES/Linux-PAM-or.mo
[213/329] Building translation po/pa/LC_MESSAGES/Linux-PAM-pa.mo
[214/329] Building translation po/pl/LC_MESSAGES/Linux-PAM-pl.mo
[215/329] Building translation po/pt_BR/LC_MESSAGES/Linux-PAM-pt_BR.mo
[216/329] Building translation po/pt/LC_MESSAGES/Linux-PAM-pt.mo
[217/329] Building translation po/ro/LC_MESSAGES/Linux-PAM-ro.mo
[218/329] Building translation po/ru/LC_MESSAGES/Linux-PAM-ru.mo
[219/329] Building translation po/si/LC_MESSAGES/Linux-PAM-si.mo
[220/329] Building translation po/sk/LC_MESSAGES/Linux-PAM-sk.mo
[221/329] Building translation po/sl/LC_MESSAGES/Linux-PAM-sl.mo
[222/329] Building translation po/sq/LC_MESSAGES/Linux-PAM-sq.mo
[223/329] Building translation po/sr@latin/LC_MESSAGES/Linux-PAM-sr@latin.mo
[224/329] Building translation po/sr/LC_MESSAGES/Linux-PAM-sr.mo
[225/329] Building translation po/sv/LC_MESSAGES/Linux-PAM-sv.mo
[226/329] Building translation po/ta/LC_MESSAGES/Linux-PAM-ta.mo
[227/329] Building translation po/te/LC_MESSAGES/Linux-PAM-te.mo
[228/329] Building translation po/tg/LC_MESSAGES/Linux-PAM-tg.mo
[229/329] Building translation po/th/LC_MESSAGES/Linux-PAM-th.mo
[230/329] Building translation po/tr/LC_MESSAGES/Linux-PAM-tr.mo
[231/329] Building translation po/uk/LC_MESSAGES/Linux-PAM-uk.mo
[232/329] Building translation po/ur/LC_MESSAGES/Linux-PAM-ur.mo
[233/329] Building translation po/vi/LC_MESSAGES/Linux-PAM-vi.mo
[234/329] Building translation po/yo/LC_MESSAGES/Linux-PAM-yo.mo
[235/329] Building translation po/zh_CN/LC_MESSAGES/Linux-PAM-zh_CN.mo
[236/329] Building translation po/zh_HK/LC_MESSAGES/Linux-PAM-zh_HK.mo
[237/329] Building translation po/zh_TW/LC_MESSAGES/Linux-PAM-zh_TW.mo
[238/329] Building translation po/zu/LC_MESSAGES/Linux-PAM-zu.mo
[239/329] Building translation po/az/LC_MESSAGES/Linux-PAM-az.mo
[240/329] Linking target libpamc/libpamc.so.0.82.1
[241/329] Linking target libpam_misc/libpam_misc.so.0.82.1
[242/329] Linking target tests/tst-dlopen
[243/329] Linking target tests/tst-pam_start
[244/329] Linking target tests/tst-pam_end
[245/329] Linking target tests/tst-pam_fail_delay
[246/329] Compiling C object modules/pam_xauth/pam_xauth.so.p/pam_xauth.c.o
[247/329] Linking target tests/tst-pam_open_session
[248/329] Linking target tests/tst-pam_close_session
[249/329] Linking target tests/tst-pam_acct_mgmt
[250/329] Linking target tests/tst-pam_authenticate
[251/329] Linking target tests/tst-pam_chauthtok
[252/329] Linking target tests/tst-pam_setcred
[253/329] Linking target tests/tst-pam_get_authtok
[254/329] Linking target tests/tst-pam_get_item
[255/329] Linking target tests/tst-pam_set_item
[256/329] Linking target tests/tst-pam_get_user
[257/329] Linking target tests/tst-pam_getenvlist
[258/329] Linking target tests/tst-pam_get_data
[259/329] Linking target tests/tst-pam_set_data
[260/329] Linking target tests/tst-pam_start_confdir
[261/329] Linking target tests/tst-pam_mkargv
[262/329] Linking target modules/pam_access/pam_access.so
[263/329] Linking target modules/pam_canonicalize_user/pam_canonicalize_user.so
[264/329] Linking target modules/pam_deny/pam_deny.so
[265/329] Linking target modules/pam_canonicalize_user/tst-pam_canonicalize_user-retval
[266/329] Linking target modules/pam_debug/pam_debug.so
[267/329] Linking target modules/pam_debug/tst-pam_debug-retval
[268/329] Linking target modules/pam_echo/pam_echo.so
[269/329] Linking target modules/pam_deny/tst-pam_deny-retval
[270/329] Linking target modules/pam_env/pam_env.so
[271/329] Linking target modules/pam_echo/tst-pam_echo-retval
[272/329] Linking target modules/pam_faildelay/pam_faildelay.so
[273/329] Linking target modules/pam_env/tst-pam_env-retval
[274/329] Linking target modules/pam_exec/pam_exec.so
[275/329] Linking target modules/pam_faildelay/tst-pam_faildelay-retval
[276/329] Linking target modules/pam_faillock/faillock
[277/329] Linking target modules/pam_faillock/tst-pam_faillock-retval
[278/329] Linking target modules/pam_faillock/pam_faillock.so
[279/329] Linking target modules/pam_filter/pam_filter.so
[280/329] Linking target modules/pam_filter/upperLOWER/upperLOWER
[281/329] Linking target modules/pam_ftp/pam_ftp.so
[282/329] Linking target modules/pam_group/pam_group.so
[283/329] Linking target modules/pam_issue/pam_issue.so
[284/329] Linking target modules/pam_keyinit/pam_keyinit.so
[285/329] Linking target modules/pam_lastlog/pam_lastlog.so
[286/329] Linking target modules/pam_limits/pam_limits.so
[287/329] Linking target modules/pam_listfile/pam_listfile.so
[288/329] Linking target modules/pam_listfile/tst-pam_listfile-retval
[289/329] Linking target modules/pam_localuser/pam_localuser.so
[290/329] Linking target modules/pam_localuser/tst-pam_localuser-retval
[291/329] Linking target modules/pam_loginuid/pam_loginuid.so
[292/329] Linking target modules/pam_mail/pam_mail.so
[293/329] Linking target modules/pam_mkhomedir/pam_mkhomedir.so
[294/329] Linking target modules/pam_motd/pam_motd.so
[295/329] Linking target modules/pam_mkhomedir/mkhomedir_helper
[296/329] Linking target modules/pam_mkhomedir/tst-pam_mkhomedir-retval
[297/329] Linking target modules/pam_namespace/pam_namespace.so
[298/329] Linking target modules/pam_nologin/pam_nologin.so
[299/329] Linking target modules/pam_permit/pam_permit.so
[300/329] Linking target modules/pam_nologin/tst-pam_nologin-retval
[301/329] Linking target modules/pam_permit/tst-pam_permit-retval
[302/329] Linking target modules/pam_pwhistory/pam_pwhistory.so
[303/329] Linking target modules/pam_pwhistory/pwhistory_helper
[304/329] Linking target modules/pam_pwhistory/tst-pam_pwhistory-retval
[305/329] Linking target modules/pam_rhosts/pam_rhosts.so
[306/329] Linking target modules/pam_rootok/pam_rootok.so
[307/329] Linking target modules/pam_securetty/pam_securetty.so
[308/329] Linking target modules/pam_rootok/tst-pam_rootok-retval
[309/329] Linking target modules/pam_setquota/pam_setquota.so
[310/329] Linking target modules/pam_shells/pam_shells.so
[311/329] Linking target modules/pam_stress/pam_stress.so
[312/329] Linking target modules/pam_succeed_if/pam_succeed_if.so
[313/329] Linking target modules/pam_succeed_if/tst-pam_succeed_if-retval
[314/329] Linking target modules/pam_time/pam_time.so
[315/329] Linking target modules/pam_time/tst-pam_time-retval
[316/329] Linking target modules/pam_timestamp/pam_timestamp.so
[317/329] Linking target modules/pam_timestamp/pam_timestamp_check
[318/329] Linking target modules/pam_timestamp/hmacfile
[319/329] Linking target modules/pam_tty_audit/pam_tty_audit.so
[320/329] Linking target modules/pam_unix/pam_unix.so
[321/329] Linking target modules/pam_umask/pam_umask.so
[322/329] Linking target modules/pam_unix/unix_chkpwd
[323/329] Linking target modules/pam_unix/bigcrypt
[324/329] Linking target modules/pam_usertype/pam_usertype.so
[325/329] Linking target modules/pam_userdb/pam_userdb.so
[326/329] Linking target modules/pam_warn/pam_warn.so
[327/329] Linking target modules/pam_warn/tst-pam_warn-retval
[328/329] Linking target modules/pam_wheel/pam_wheel.so
[329/329] Linking target modules/pam_xauth/pam_xauth.so
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
mesonInstallPhase flags: ''
Installing po/af/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/af/LC_MESSAGES
Installing po/am/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/am/LC_MESSAGES
Installing po/ar/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/ar/LC_MESSAGES
Installing po/as/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/as/LC_MESSAGES
Installing po/be/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/be/LC_MESSAGES
Installing po/bg/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/bg/LC_MESSAGES
Installing po/bn_IN/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/bn_IN/LC_MESSAGES
Installing po/bn/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/bn/LC_MESSAGES
Installing po/bs/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/bs/LC_MESSAGES
Installing po/ca/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/ca/LC_MESSAGES
Installing po/cs/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/cs/LC_MESSAGES
Installing po/cy/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/cy/LC_MESSAGES
Installing po/da/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/da/LC_MESSAGES
Installing po/de_CH/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/de_CH/LC_MESSAGES
Installing po/de/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/de/LC_MESSAGES
Installing po/el/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/el/LC_MESSAGES
Installing po/eo/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/eo/LC_MESSAGES
Installing po/es/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/es/LC_MESSAGES
Installing po/et/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/et/LC_MESSAGES
Installing po/eu/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/eu/LC_MESSAGES
Installing po/fa/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/fa/LC_MESSAGES
Installing po/fi/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/fi/LC_MESSAGES
Installing po/fr/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/fr/LC_MESSAGES
Installing po/ga/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/ga/LC_MESSAGES
Installing po/gl/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/gl/LC_MESSAGES
Installing po/gu/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/gu/LC_MESSAGES
Installing po/he/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/he/LC_MESSAGES
Installing po/hi/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/hi/LC_MESSAGES
Installing po/hr/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/hr/LC_MESSAGES
Installing po/hu/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/hu/LC_MESSAGES
Installing po/ia/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/ia/LC_MESSAGES
Installing po/id/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/id/LC_MESSAGES
Installing po/is/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/is/LC_MESSAGES
Installing po/it/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/it/LC_MESSAGES
Installing po/ja/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/ja/LC_MESSAGES
Installing po/ka/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/ka/LC_MESSAGES
Installing po/kk/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/kk/LC_MESSAGES
Installing po/km/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/km/LC_MESSAGES
Installing po/kn/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/kn/LC_MESSAGES
Installing po/ko/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/ko/LC_MESSAGES
Installing po/kw_GB/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/kw_GB/LC_MESSAGES
Installing po/ky/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/ky/LC_MESSAGES
Installing po/lt/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/lt/LC_MESSAGES
Installing po/lv/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/lv/LC_MESSAGES
Installing po/mk/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/mk/LC_MESSAGES
Installing po/ml/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/ml/LC_MESSAGES
Installing po/mn/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/mn/LC_MESSAGES
Installing po/mr/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/mr/LC_MESSAGES
Installing po/ms/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/ms/LC_MESSAGES
Installing po/my/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/my/LC_MESSAGES
Installing po/nb/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/nb/LC_MESSAGES
Installing po/ne/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/ne/LC_MESSAGES
Installing po/nl/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/nl/LC_MESSAGES
Installing po/nn/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/nn/LC_MESSAGES
Installing po/or/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/or/LC_MESSAGES
Installing po/pa/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/pa/LC_MESSAGES
Installing po/pl/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/pl/LC_MESSAGES
Installing po/pt_BR/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/pt_BR/LC_MESSAGES
Installing po/pt/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/pt/LC_MESSAGES
Installing po/ro/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/ro/LC_MESSAGES
Installing po/ru/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/ru/LC_MESSAGES
Installing po/si/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/si/LC_MESSAGES
Installing po/sk/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/sk/LC_MESSAGES
Installing po/sl/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/sl/LC_MESSAGES
Installing po/sq/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/sq/LC_MESSAGES
Installing po/sr@latin/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/sr@latin/LC_MESSAGES
Installing po/sr/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/sr/LC_MESSAGES
Installing po/sv/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/sv/LC_MESSAGES
Installing po/ta/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/ta/LC_MESSAGES
Installing po/te/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/te/LC_MESSAGES
Installing po/tg/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/tg/LC_MESSAGES
Installing po/th/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/th/LC_MESSAGES
Installing po/tr/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/tr/LC_MESSAGES
Installing po/uk/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/uk/LC_MESSAGES
Installing po/ur/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/ur/LC_MESSAGES
Installing po/vi/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/vi/LC_MESSAGES
Installing po/yo/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/yo/LC_MESSAGES
Installing po/zh_CN/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/zh_CN/LC_MESSAGES
Installing po/zh_HK/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/zh_HK/LC_MESSAGES
Installing po/zh_TW/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/zh_TW/LC_MESSAGES
Installing po/zu/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/zu/LC_MESSAGES
Installing po/az/LC_MESSAGES/Linux-PAM.mo to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/locale/az/LC_MESSAGES
Installing libpam/libpam.so.0.85.1 to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib
Installing libpamc/libpamc.so.0.82.1 to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib
Installing libpam_misc/libpam_misc.so.0.82.1 to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib
Installing modules/pam_access/pam_access.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_canonicalize_user/pam_canonicalize_user.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_debug/pam_debug.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_deny/pam_deny.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_echo/pam_echo.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_env/pam_env.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_exec/pam_exec.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_faildelay/pam_faildelay.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_faillock/pam_faillock.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_faillock/faillock to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/sbin
Installing modules/pam_filter/pam_filter.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_filter/upperLOWER/upperLOWER to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_filter
Installing modules/pam_ftp/pam_ftp.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_group/pam_group.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_issue/pam_issue.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_keyinit/pam_keyinit.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_lastlog/pam_lastlog.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_limits/pam_limits.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_listfile/pam_listfile.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_localuser/pam_localuser.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_loginuid/pam_loginuid.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_mail/pam_mail.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_mkhomedir/pam_mkhomedir.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_mkhomedir/mkhomedir_helper to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/sbin
Installing modules/pam_motd/pam_motd.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_namespace/pam_namespace.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_nologin/pam_nologin.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_permit/pam_permit.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_pwhistory/pam_pwhistory.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_pwhistory/pwhistory_helper to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/sbin
Installing modules/pam_rhosts/pam_rhosts.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_rootok/pam_rootok.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_securetty/pam_securetty.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_setquota/pam_setquota.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_shells/pam_shells.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_stress/pam_stress.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_succeed_if/pam_succeed_if.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_time/pam_time.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_timestamp/pam_timestamp.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_timestamp/pam_timestamp_check to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/sbin
Installing modules/pam_tty_audit/pam_tty_audit.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_umask/pam_umask.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_unix/pam_unix.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_unix/unix_chkpwd to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/sbin
Installing modules/pam_userdb/pam_userdb.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_usertype/pam_usertype.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_warn/pam_warn.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_wheel/pam_wheel.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing modules/pam_xauth/pam_xauth.so to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security
Installing /tmp/nix-build-linux-pam-1.7.1.drv-0/source/libpam/include/security/_pam_compat.h to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/include/security
Installing /tmp/nix-build-linux-pam-1.7.1.drv-0/source/libpam/include/security/_pam_macros.h to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/include/security
Installing /tmp/nix-build-linux-pam-1.7.1.drv-0/source/libpam/include/security/_pam_types.h to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/include/security
Installing /tmp/nix-build-linux-pam-1.7.1.drv-0/source/libpam/include/security/pam_appl.h to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/include/security
Installing /tmp/nix-build-linux-pam-1.7.1.drv-0/source/libpam/include/security/pam_ext.h to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/include/security
Installing /tmp/nix-build-linux-pam-1.7.1.drv-0/source/libpam/include/security/pam_modules.h to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/include/security
Installing /tmp/nix-build-linux-pam-1.7.1.drv-0/source/libpam/include/security/pam_modutil.h to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/include/security
Installing /tmp/nix-build-linux-pam-1.7.1.drv-0/source/libpamc/include/security/pam_client.h to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/include/security
Installing /tmp/nix-build-linux-pam-1.7.1.drv-0/source/libpam_misc/include/security/pam_misc.h to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/include/security
Installing new directory /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/etc/security/limits.d
Installing new directory /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/etc/security/namespace.d
Installing /tmp/nix-build-linux-pam-1.7.1.drv-0/source/build/meson-private/pam.pc to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/pkgconfig
Installing /tmp/nix-build-linux-pam-1.7.1.drv-0/source/build/meson-private/pamc.pc to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/pkgconfig
Installing /tmp/nix-build-linux-pam-1.7.1.drv-0/source/build/meson-private/pam_misc.pc to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/pkgconfig
Installing /tmp/nix-build-linux-pam-1.7.1.drv-0/source/doc/index.html to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/doc/Linux-PAM
Installing /tmp/nix-build-linux-pam-1.7.1.drv-0/source/doc/specs/rfc86.0.txt to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/doc/Linux-PAM
Installing /tmp/nix-build-linux-pam-1.7.1.drv-0/source/modules/pam_access/access.conf to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/etc/security
Installing /tmp/nix-build-linux-pam-1.7.1.drv-0/source/modules/pam_env/pam_env.conf to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/etc/security
Installing /tmp/nix-build-linux-pam-1.7.1.drv-0/source/modules/pam_env/environment to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/etc
Installing /tmp/nix-build-linux-pam-1.7.1.drv-0/source/modules/pam_faillock/faillock.conf to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/etc/security
Installing /tmp/nix-build-linux-pam-1.7.1.drv-0/source/modules/pam_filter/pam_filter.h to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/include/security
Installing /tmp/nix-build-linux-pam-1.7.1.drv-0/source/modules/pam_group/group.conf to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/etc/security
Installing /tmp/nix-build-linux-pam-1.7.1.drv-0/source/modules/pam_limits/limits.conf to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/etc/security
Installing /tmp/nix-build-linux-pam-1.7.1.drv-0/source/build/modules/pam_namespace/pam_namespace_helper to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/sbin
Installing /tmp/nix-build-linux-pam-1.7.1.drv-0/source/build/modules/pam_namespace/pam_namespace.service to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/systemd/system
Installing /tmp/nix-build-linux-pam-1.7.1.drv-0/source/modules/pam_namespace/namespace.conf to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/etc/security
Installing /tmp/nix-build-linux-pam-1.7.1.drv-0/source/modules/pam_namespace/namespace.init to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/etc/security
Installing /tmp/nix-build-linux-pam-1.7.1.drv-0/source/modules/pam_pwhistory/pwhistory.conf to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/etc/security
Installing /tmp/nix-build-linux-pam-1.7.1.drv-0/source/modules/pam_time/time.conf to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/etc/security
Installing symlink pointing to libpam.so.0.85.1 to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/libpam.so.0
Installing symlink pointing to libpam.so.0 to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/libpam.so
Installing symlink pointing to libpamc.so.0.82.1 to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/libpamc.so.0
Installing symlink pointing to libpamc.so.0 to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/libpamc.so
Installing symlink pointing to libpam_misc.so.0.82.1 to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/libpam_misc.so.0
Installing symlink pointing to libpam_misc.so.0 to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/libpam_misc.so
Moving /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/sbin/pam_namespace_helper to /nix/store/gb9vaakanqahnm49kdn9jlc5vkh37s4k-linux-pam-1.7.1-scripts/sbin/pam_namespace_helper
Moving /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/etc/security/namespace.init to /nix/store/gb9vaakanqahnm49kdn9jlc5vkh37s4k-linux-pam-1.7.1-scripts/etc/security/namespace.init
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
Moving /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/share/doc to /nix/store/zmxqmshikggcg8kh35mqzal1r4iwhc2s-linux-pam-1.7.1-doc/share/doc
Patching '/nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/pkgconfig/pam.pc' includedir to output /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1
Patching '/nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/pkgconfig/pam_misc.pc' includedir to output /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1
Patching '/nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/pkgconfig/pamc.pc' includedir to output /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1
shrinking RPATHs of ELF executables and libraries in /nix/store/zmxqmshikggcg8kh35mqzal1r4iwhc2s-linux-pam-1.7.1-doc
checking for references to /tmp/nix-build-linux-pam-1.7.1.drv-0/ in /nix/store/zmxqmshikggcg8kh35mqzal1r4iwhc2s-linux-pam-1.7.1-doc...
patching script interpreter paths in /nix/store/zmxqmshikggcg8kh35mqzal1r4iwhc2s-linux-pam-1.7.1-doc
shrinking RPATHs of ELF executables and libraries in /nix/store/gb9vaakanqahnm49kdn9jlc5vkh37s4k-linux-pam-1.7.1-scripts
checking for references to /tmp/nix-build-linux-pam-1.7.1.drv-0/ in /nix/store/gb9vaakanqahnm49kdn9jlc5vkh37s4k-linux-pam-1.7.1-scripts...
moving /nix/store/gb9vaakanqahnm49kdn9jlc5vkh37s4k-linux-pam-1.7.1-scripts/sbin/* to /nix/store/gb9vaakanqahnm49kdn9jlc5vkh37s4k-linux-pam-1.7.1-scripts/bin
patching script interpreter paths in /nix/store/gb9vaakanqahnm49kdn9jlc5vkh37s4k-linux-pam-1.7.1-scripts
/nix/store/gb9vaakanqahnm49kdn9jlc5vkh37s4k-linux-pam-1.7.1-scripts/etc/security/namespace.init: interpreter directive changed from "#!/bin/sh" to "/nix/store/2azkqwknbxpcvcc7cmqrbxnk5s25qzgd-bash-interactive-5.3p3/bin/sh"
/nix/store/gb9vaakanqahnm49kdn9jlc5vkh37s4k-linux-pam-1.7.1-scripts/bin/pam_namespace_helper: interpreter directive changed from "#!/bin/sh" to "/nix/store/2azkqwknbxpcvcc7cmqrbxnk5s25qzgd-bash-interactive-5.3p3/bin/sh"
stripping (with command strip and flags -S -p) in  /nix/store/gb9vaakanqahnm49kdn9jlc5vkh37s4k-linux-pam-1.7.1-scripts/bin /nix/store/gb9vaakanqahnm49kdn9jlc5vkh37s4k-linux-pam-1.7.1-scripts/sbin
shrinking RPATHs of ELF executables and libraries in /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/libpam.so.0.85.1
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/libpam_misc.so.0.82.1
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_canonicalize_user.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_xauth.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_faillock.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_env.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_warn.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_limits.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_shells.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_tty_audit.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_mkhomedir.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_exec.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_pwhistory.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_access.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_lastlog.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_mail.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_filter.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_ftp.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_localuser.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_timestamp.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_issue.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_namespace.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_debug.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_nologin.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_rhosts.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_stress.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_keyinit.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_deny.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_loginuid.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_listfile.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_umask.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_wheel.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_filter/upperLOWER
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_time.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_faildelay.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_permit.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_motd.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_succeed_if.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_usertype.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_securetty.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_group.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_echo.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_userdb.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_unix.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_rootok.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/security/pam_setquota.so
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib/libpamc.so.0.82.1
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/sbin/unix_chkpwd
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/sbin/faillock
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/sbin/pam_timestamp_check
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/sbin/pwhistory_helper
shrinking /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/sbin/mkhomedir_helper
checking for references to /tmp/nix-build-linux-pam-1.7.1.drv-0/ in /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1...
moving /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/sbin/* to /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/bin
patching script interpreter paths in /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1
stripping (with command strip and flags -S -p) in  /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/lib /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/bin /nix/store/ia6yzfs0bq9vsphvj1kdagfqsci711vj-linux-pam-1.7.1/sbin
```

### Additional context

Meson checks the existence of `/etc/xml/catalog`:

https://github.com/linux-pam/linux-pam/blob/693c4f75b10b25e09f70fe0b22f41bdcf9a48968/meson.build#L531-L542

Outside sandbox, builder can see /etc, so meson configures differently.

Setting meson option `xml-catalog` to some dummy path seems resolves the problem.

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.0-37-cloud-arm64, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.29.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/dlnlry1366ngn5b4rbix18b763arzqly-nixpkgs/nixpkgs`

### Notify maintainers

This package has no maintainers.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/506446
