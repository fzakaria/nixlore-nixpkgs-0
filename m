From: "AuricViolet" <AuricViolet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linux-pam 1.17.1
Date: Fri, 05 Sep 2025 23:46:39 +0000
Message-ID: <440546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440546
X-GitHub-Login: AuricViolet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

just attempting to rebuild-switch --upgrade-all after removing my flake.lock is not working, I hang on building linux-pam 1.7.1 every time 

I just encountered this yesterday, have had no issues since. 

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
`error: builder for '/nix/store/vz9bkxirdf6ifpb0bqv0rcnxmh66chm9-linux-pam-x86_64-unknown-linux-gnu-1.7.1.drv' failed with exit code 1;
       last 25 log lines:
       > [89/519] Compiling C object modules/pam_unix/pam_unix.so.p/md5_broken.c.o
       > [90/519] Linking target modules/pam_canonicalize_user/pam_canonicalize_user.so
       > FAILED: [code=1] modules/pam_canonicalize_user/pam_canonicalize_user.so
       > x86_64-unknown-linux-gnu-clang  -o modules/pam_canonicalize_user/pam_canonicalize_user.so modules/pam_canonicalize_user/pam_canonicalize_user.so.p/pam_canonicalize_user.c.o -Wl,--as-needed -Wl,--allow-shlib-undefined -shared -fPIC -Wl,--fatal-warnings -Wl,-O1 '-Wl,-rpath,$ORIGIN/../../libpam' -Wl,--start-group libpam_internal/libpam_internal.a libpam/libpam.so.0.85.1 -Wl,--end-group -Wl,--version-script=/build/source/modules/modules.map
       > x86_64-unknown-linux-gnu-ld: error: version script assignment of 'global' to symbol 'pam_sm_acct_mgmt' failed: symbol not defined
       > x86_64-unknown-linux-gnu-ld: error: version script assignment of 'global' to symbo[isolde@boreas:~]$ nix-shell -p nix-info --run "nix-info -m"c.o
       > [97/519] Compiling C object modules/pam_unix/pam_unix.so.p/passverify.c.o
       > [98/519] Compiling C object modules/pam_namespace/pam_namespace.so.p/pam_namespace.c.o
       > [99/519] Compiling C object modules/pam_wheel/pam_wheel.so.p/pam_wheel.c.o
       > [100/519] Linking target modules/pam_echo/pam_echo.so
       > [101/519] Linking target modules/pam_env/pam_env.so
       > [102/519] Compiling C object modules/pam_unix/pam_unix.so.p/md5_good.c.o
       > [103/519] Compiling C object modules/pam_unix/pam_unix.so.p/support.c.o
       > [104/519] Linking target modules/pam_exec/pam_exec.so
       > [105/519] Compiling C object modules/pam_xauth/pam_xauth.so.p/pam_xauth.c.o
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/vz9bkxirdf6ifpb0bqv0rcnxmh66chm9-linux-pam-x86_64-unknown-linux-gnu-1.7.1.drv
error: 1 dependencies of derivation '/nix/store/69zcppw8nfxksl7n06cnhxcf10gr270f-cups-x86_64-unknown-linux-gnu-2.4.12.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vylqrb4k2600pw13vdsbfgc29cmjfici-systemd-x86_64-unknown-linux-gnu-257.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b0wgdlr857pcca7v89wwdb6kcillb1xx-gtk+3-x86_64-unknown-linux-gnu-3.24.49.drv' failed to build
error (ignored): error: cannot unlink "/tmp/nix-build-avahi-0.8.drv-9/build/avahi-0.8": Directory not empty
error (ignored): error: cannot unlink "/tmp/nix-build-gnum4-x86_64-unknown-linux-gnu-1.4.20.drv-16/build/m4-1.4.20": Directory not empty
error (ignored): error: cannot unlink "/tmp/nix-build-libxml2-x86_64-unknown-linux-gnu-2.14.5.drv-4/build": Directory not empty
error: 1 dependencies of derivation '/nix/store/kk0iyrkgl2w231a3kdhwpr4hlr4kj9zl-nvidia-settings-x86_64-unknown-linux-gnu-580.65.06.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6knl4sidz0kzzcghrnmqjk9za5r8yngc-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/njx8zj6ja71v4qhm4adv2kfj2lnhgvz7-nixos-system-boreas-25.11.20250902.d0fc308.drv' failed to build
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/isolde/nixos#nixosConfigurations."boreas".config.system.build.toplevel' --no-link' returned non-zero exit status 1.

$ nix log /nix/store/vz9bkxirdf6ifpb0bqv0rcnxmh66chm9-linux-pam-x86_64-unknown-linux-gnu-1.7.1.drv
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
mesonConfigurePhase flags: --prefix=/nix/store/ljjh9dfc36xblhza6i9nixsj6yjqb3c5-linux-pam-x86_64-unknown-linux-gnu-1.7.1 --libdir=/nix/store/ljjh9dfc36xblhza6i9nixsj6yjqb3c5>
The Meson build system
Version: 1.8.3
Source dir: /build/source
Build dir: /build/source/build
Build type: cross build
Project name: Linux-PAM
Project version: 1.7.1
C compiler for the host machine: x86_64-unknown-linux-gnu-clang (clang 19.1.7 "clang version 19.1.7")
C linker for the host machine: x86_64-unknown-linux-gnu-clang ld.lld 19.1.7
C compiler for the build machine: gcc (gcc 14.3.0 "gcc (GCC) 14.3.0")
C linker for the build machine: gcc ld.bfd 2.44
Build machine cpu family: x86_64
Build machine cpu: x86_64
Host machine cpu family: x86_64
Host machine cpu: x86_64
Target machine cpu family: x86_64
Target machine cpu: x86_64
Checking for size of "long" : 8 
Compiler for C supports arguments -Wbad-function-cast: YES 
Compiler for C supports arguments -Wcast-align: YES 
Compiler for C supports arguments -Wcast-align=strict: NO 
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
Compiler for C supports arguments -Wzero-as-null-pointer-constant: YES 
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
Fetching value of define "__NR_keyctl" : 250 
Fetching value of define "_PATH_MAILDIR" : "/var/mail" 
Run-time dependency dl found: YES
Run-time dependency intl found: YES
Checking for function "bindtextdomain" with dependency intl: YES 
Checking for function "dngettext" with dependency intl: YES 
Found pkg-config: YES (/nix/store/9dm8gmv417lcgvx602wi2gig17kjs2g3-x86_64-unknown-linux-gnu-pkg-config-wrapper-0.29.2/bin/x86_64-unknown-linux-gnu-pkg-config) 0.29.2
Run-time dependency audit found: YES 4.1.2
Checking for size of "struct audit_tty_status" : 8 
Checking whether type "struct audit_tty_status" has member "log_passwd" : YES 
Run-time dependency libcrypt found: YES 4.4.38
Checking for function "crypt_r" with dependency libcrypt: YES 
Dependency libeconf skipped: feature econf disabled
Dependency libselinux skipped: feature selinux disabled
Run-time dependency libsystemd found: YES 257
Run-time dependency systemd found: YES 257
Library db found: YES
Checking if "dbm_open in libdb" links: YES 
Library util found: YES
Checking for function "logwtmp" with dependency -lutil: YES 
Checking for function "lckpwdf" : YES 
Program xsltproc found: YES (/nix/store/675s34l24dgzpvmz9mk4vqa8jbw778la-libxslt-1.1.43-bin/bin/xsltproc)
Program xmllint found: YES (/nix/store/rqdbz53cmzlm1kc9jr5079ynzjfp9asy-libxml2-2.14.5-bin/bin/xmllint)
Program w3m found: YES (/nix/store/d4fdry58p9pad5jmn0pm3afcz05i59pj-w3m-0.5.3+git20230121/bin/w3m)
Program fop found: NO
Program xmlcatalog found: YES (/nix/store/rqdbz53cmzlm1kc9jr5079ynzjfp9asy-libxml2-2.14.5-bin/bin/xmlcatalog)
Program flex found: YES (/nix/store/p1s2wspbwmnqn3wynpnr2lg1ykp7nms2-flex-2.6.4/bin/flex)
Program bison found: NO
Program byacc found: NO
Program gettext found: YES (/nix/store/kyhz6yr96zgkw4y5nqyaxy7ghh37v87s-gettext-0.25.1/bin/gettext)
Program msgfmt found: YES (/nix/store/kyhz6yr96zgkw4y5nqyaxy7ghh37v87s-gettext-0.25.1/bin/msgfmt)
Program msginit found: YES (/nix/store/kyhz6yr96zgkw4y5nqyaxy7ghh37v87s-gettext-0.25.1/bin/msginit)
Program msgmerge found: YES (/nix/store/kyhz6yr96zgkw4y5nqyaxy7ghh37v87s-gettext-0.25.1/bin/msgmerge)
Program xgettext found: YES (/nix/store/kyhz6yr96zgkw4y5nqyaxy7ghh37v87s-gettext-0.25.1/bin/xgettext)
Configuring config.h using configuration
Configuring pam_namespace_helper using configuration
Configuring pam_namespace.service using configuration
Build targets in project: 366

Linux-PAM 1.7.1

  User defined options
    Cross files  : /nix/store/33fi4wfdq89sfxzpqr6wxxg715df1sdq-cross-file.conf
    audit        : enabled
    auto_features: auto
    bindir       : /nix/store/ljjh9dfc36xblhza6i9nixsj6yjqb3c5-linux-pam-x86_64-unknown-linux-gnu-1.7.1/bin
    buildtype    : plain
    econf        : disabled
    elogind      : disabled
    examples     : false
    includedir   : /nix/store/ljjh9dfc36xblhza6i9nixsj6yjqb3c5-linux-pam-x86_64-unknown-linux-gnu-1.7.1/include
    infodir      : /nix/store/ljjh9dfc36xblhza6i9nixsj6yjqb3c5-linux-pam-x86_64-unknown-linux-gnu-1.7.1/share/info
    libdir       : /nix/store/ljjh9dfc36xblhza6i9nixsj6yjqb3c5-linux-pam-x86_64-unknown-linux-gnu-1.7.1/lib
    libexecdir   : /nix/store/ljjh9dfc36xblhza6i9nixsj6yjqb3c5-linux-pam-x86_64-unknown-linux-gnu-1.7.1/libexec
    localedir    : /nix/store/ljjh9dfc36xblhza6i9nixsj6yjqb3c5-linux-pam-x86_64-unknown-linux-gnu-1.7.1/share/locale
    logind       : enabled
    mandir       : /nix/store/j085mb0i5l0nn5p3j13xc6np4cnv9qgh-linux-pam-x86_64-unknown-linux-gnu-1.7.1-man/share/man
    nis          : disabled
    pam_lastlog  : enabled
    pam_unix     : enabled
    prefix       : /nix/store/ljjh9dfc36xblhza6i9nixsj6yjqb3c5-linux-pam-x86_64-unknown-linux-gnu-1.7.1
    sbindir      : /nix/store/ljjh9dfc36xblhza6i9nixsj6yjqb3c5-linux-pam-x86_64-unknown-linux-gnu-1.7.1/sbin
    selinux      : disabled
    sysconfdir   : etc
    wrap_mode    : nodownload
    xtests       : false

Found ninja-1.13.1 at /nix/store/nrq9nb3zpnc70wjqwkkf3bq9g261l4ak-ninja-1.13.1/bin/ninja
configurePhase completed in 48 seconds
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j16
[1/519] Compiling C object libpam_internal/libpam_internal.a.p/pam_debug.c.o
[2/519] Compiling C object libpam_internal/libpam_internal.a.p/pam_econf.c.o
[3/519] Compiling C object libpam/libpam.so.0.85.1.p/pam_account.c.o
[4/519] Compiling C object libpam/libpam.so.0.85.1.p/pam_dynamic.c.o
[5/519] Compiling C object libpam/libpam.so.0.85.1.p/pam_data.c.o
[6/519] Compiling C object libpam/libpam.so.0.85.1.p/pam_auth.c.o
[7/519] Compiling C object libpam/libpam.so.0.85.1.p/pam_delay.c.o
[8/519] Compiling C object libpam_internal/libpam_internal.a.p/pam_line.c.o
[9/519] Compiling C object libpam/libpam.so.0.85.1.p/pam_modutil_cleanup.c.o
[10/519] Compiling C object libpam/libpam.so.0.85.1.p/pam_end.c.o
[11/519] Compiling C object libpam/libpam.so.0.85.1.p/pam_modutil_check_user.c.o
[12/519] Compiling C object libpam/libpam.so.0.85.1.p/pam_audit.c.o
[13/519] Linking static target libpam_internal/libpam_internal.a
[14/519] Compiling C object libpam/libpam.so.0.85.1.p/pam_dispatch.c.o
[15/519] Compiling C object libpam/libpam.so.0.85.1.p/pam_item.c.o
[16/519] Compiling C object libpam/libpam.so.0.85.1.p/pam_get_authtok.c.o
[17/519] Compiling C object libpam/libpam.so.0.85.1.p/pam_misc.c.o
[18/519] Compiling C object libpam/libpam.so.0.85.1.p/pam_modutil_getlogin.c.o
[19/519] Compiling C object libpam/libpam.so.0.85.1.p/pam_modutil_getspnam.c.o
[20/519] Compiling C object libpam/libpam.so.0.85.1.p/pam_modutil_getgrgid.c.o
[21/519] Compiling C object libpam/libpam.so.0.85.1.p/pam_modutil_ioloop.c.o
[22/519] Compiling C object libpam/libpam.so.0.85.1.p/pam_env.c.o
[23/519] Compiling C object libpam/libpam.so.0.85.1.p/pam_modutil_ingroup.c.o
[24/519] Compiling C object libpam/libpam.so.0.85.1.p/pam_modutil_getpwuid.c.o
[25/519] Compiling C object libpam/libpam.so.0.85.1.p/pam_prelude.c.o
[26/519] Compiling C object libpam/libpam.so.0.85.1.p/pam_modutil_priv.c.o
[27/519] Compiling C object libpam/libpam.so.0.85.1.p/pam_modutil_searchkey.c.o
[28/519] Compiling C object libpam/libpam.so.0.85.1.p/pam_modutil_getpwnam.c.o
[29/519] Compiling C object libpam/libpam.so.0.85.1.p/pam_modutil_getgrnam.c.o
[30/519] Compiling C object libpam/libpam.so.0.85.1.p/pam_password.c.o
[31/519] Compiling C object libpam/libpam.so.0.85.1.p/pam_session.c.o
[32/519] Compiling C object libpam/libpam.so.0.85.1.p/pam_handlers.c.o
[33/519] Compiling C object modules/pam_deny/pam_deny.so.p/pam_deny.c.o
[34/519] Compiling C object modules/pam_canonicalize_user/pam_canonicalize_user.so.p/pam_canonicalize_user.c.o
[35/519] Compiling C object libpam/libpam.so.0.85.1.p/pam_modutil_sanitize.c.o
[36/519] Compiling C object libpam/libpam.so.0.85.1.p/pam_start.c.o
[37/519] Compiling C object libpam/libpam.so.0.85.1.p/pam_strerror.c.o
[38/519] Compiling C object libpam/libpam.so.0.85.1.p/pam_syslog.c.o
[39/519] Compiling C object modules/pam_debug/pam_debug.so.p/pam_debug.c.o
[40/519] Compiling C object libpam/libpam.so.0.85.1.p/pam_vprompt.c.o
[41/519] Compiling C object modules/pam_faillock/pam_faillock.so.p/faillock.c.o
[42/519] Compiling C object modules/pam_echo/pam_echo.so.p/pam_echo.c.o
[43/519] Compiling C object modules/pam_faildelay/pam_faildelay.so.p/pam_faildelay.c.o
[44/519] Compiling C object modules/pam_ftp/pam_ftp.so.p/pam_ftp.c.o
[45/519] Compiling C object modules/pam_faillock/pam_faillock.so.p/faillock_config.c.o
[46/519] Compiling C object modules/pam_faillock/pam_faillock.so.p/pam_faillock.c.o
[47/519] Compiling C object modules/pam_exec/pam_exec.so.p/pam_exec.c.o
[48/519] Linking target libpam/libpam.so.0.85.1
[49/519] Compiling C object modules/pam_keyinit/pam_keyinit.so.p/pam_keyinit.c.o
[50/519] Compiling C object modules/pam_env/pam_env.so.p/pam_env.c.o
[51/519] Compiling C object modules/pam_lastlog/pam_lastlog.so.p/pam_lastlog.c.o
[52/519] Compiling C object modules/pam_issue/pam_issue.so.p/pam_issue.c.o
[53/519] Compiling C object modules/pam_localuser/pam_localuser.so.p/pam_localuser.c.o
[54/519] Compiling C object modules/pam_loginuid/pam_loginuid.so.p/pam_loginuid.c.o
[55/519] Compiling C object modules/pam_filter/pam_filter.so.p/pam_filter.c.o
[56/519] Compiling C object modules/pam_listfile/pam_listfile.so.p/pam_listfile.c.o
[57/519] Compiling C object modules/pam_mail/pam_mail.so.p/pam_mail.c.o
[58/519] Compiling C object modules/pam_namespace/pam_namespace.so.p/argv_parse.c.o
[59/519] Compiling C object modules/pam_mkhomedir/pam_mkhomedir.so.p/pam_mkhomedir.c.o
[60/519] Compiling C object modules/pam_access/pam_access.so.p/pam_access.c.o
[61/519] Compiling C object modules/pam_group/pam_group.so.p/pam_group.c.o
[62/519] Generating symbol file libpam/libpam.so.0.85.1.p/libpam.so.0.85.1.symbols
[63/519] Compiling C object modules/pam_nologin/pam_nologin.so.p/pam_nologin.c.o
[64/519] Compiling C object modules/pam_permit/pam_permit.so.p/pam_permit.c.o
[65/519] Compiling C object modules/pam_rhosts/pam_rhosts.so.p/pam_rhosts.c.o
[66/519] Compiling C object modules/pam_motd/pam_motd.so.p/pam_motd.c.o
[67/519] Compiling C object modules/pam_pwhistory/pam_pwhistory.so.p/opasswd.c.o
[68/519] Compiling C object modules/pam_namespace/pam_namespace.so.p/md5.c.o
[69/519] Compiling C object modules/pam_pwhistory/pam_pwhistory.so.p/pwhistory_config.c.o
[70/519] Compiling C object modules/pam_pwhistory/pam_pwhistory.so.p/pam_pwhistory.c.o
[71/519] Compiling C object modules/pam_shells/pam_shells.so.p/pam_shells.c.o
[72/519] Compiling C object modules/pam_timestamp/pam_timestamp.so.p/hmacsha1.c.o
[73/519] Compiling C object modules/pam_rootok/pam_rootok.so.p/pam_rootok.c.o
[74/519] Compiling C object modules/pam_stress/pam_stress.so.p/pam_stress.c.o
[75/519] Compiling C object modules/pam_securetty/pam_securetty.so.p/pam_securetty.c.o
[76/519] Compiling C object modules/pam_limits/pam_limits.so.p/pam_limits.c.o
[77/519] Compiling C object modules/pam_setquota/pam_setquota.so.p/pam_setquota.c.o
[78/519] Compiling C object modules/pam_timestamp/pam_timestamp.so.p/sha1.c.o
[79/519] Compiling C object modules/pam_unix/pam_unix.so.p/bigcrypt.c.o
[80/519] Compiling C object modules/pam_timestamp/pam_timestamp.so.p/pam_timestamp.c.o
[81/519] Compiling C object modules/pam_tty_audit/pam_tty_audit.so.p/pam_tty_audit.c.o
[82/519] Compiling C object modules/pam_umask/pam_umask.so.p/pam_umask.c.o
[83/519] Compiling C object modules/pam_unix/pam_unix.so.p/pam_unix_acct.c.o
[84/519] Compiling C object modules/pam_unix/pam_unix.so.p/pam_unix_passwd.c.o
[85/519] Compiling C object modules/pam_unix/pam_unix.so.p/pam_unix_auth.c.o
[86/519] Compiling C object modules/pam_unix/pam_unix.so.p/pam_unix_sess.c.o
[87/519] Compiling C object modules/pam_warn/pam_warn.so.p/pam_warn.c.o
[88/519] Compiling C object modules/pam_time/pam_time.so.p/pam_time.c.o
[89/519] Compiling C object modules/pam_unix/pam_unix.so.p/md5_broken.c.o
[90/519] Linking target modules/pam_canonicalize_user/pam_canonicalize_user.so
FAILED: [code=1] modules/pam_canonicalize_user/pam_canonicalize_user.so 
x86_64-unknown-linux-gnu-clang  -o modules/pam_canonicalize_user/pam_canonicalize_user.so modules/pam_canonicalize_user/pam_canonicalize_user.so.p/pam_canonicalize_user.c.o >
x86_64-unknown-linux-gnu-ld: error: version script assignment of 'global' to symbol 'pam_sm_acct_mgmt' failed: symbol not defined
x86_64-unknown-linux-gnu-ld: error: version script assignment of 'global' to symbol 'pam_sm_chauthtok' failed: symbol not defined
x86_64-unknown-linux-gnu-ld: error: version script assignment of 'global' to symbol 'pam_sm_close_session' failed: symbol not defined
x86_64-unknown-linux-gnu-ld: error: version script assignment of 'global' to symbol 'pam_sm_open_session' failed: symbol not defined
clang: error: linker command failed with exit code 1 (use -v to see invocation)
[91/519] Linking target modules/pam_access/pam_access.so
[92/519] Linking target modules/pam_deny/pam_deny.so
[93/519] Linking target modules/pam_debug/pam_debug.so
[94/519] Compiling C object modules/pam_succeed_if/pam_succeed_if.so.p/pam_succeed_if.c.o
[95/519] Compiling C object modules/pam_usertype/pam_usertype.so.p/pam_usertype.c.o
[96/519] Compiling C object modules/pam_userdb/pam_userdb.so.p/pam_userdb.c.o
[97/519] Compiling C object modules/pam_unix/pam_unix.so.p/passverify.c.o
[98/519] Compiling C object modules/pam_namespace/pam_namespace.so.p/pam_namespace.c.o
[99/519] Compiling C object modules/pam_wheel/pam_wheel.so.p/pam_wheel.c.o
[100/519] Linking target modules/pam_echo/pam_echo.so
[101/519] Linking target modules/pam_env/pam_env.so
[102/519] Compiling C object modules/pam_unix/pam_unix.so.p/md5_good.c.o
[103/519] Compiling C object modules/pam_unix/pam_unix.so.p/support.c.o
[104/519] Linking target modules/pam_exec/pam_exec.so
[105/519] Compiling C object modules/pam_xauth/pam_xauth.so.p/pam_xauth.c.o
ninja: build stopped: subcommand failed.
`
```

### Additional context

I just removed my flake.lock and attempted to re-create it as a way of fixing a drv that was giving me issues.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.4-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250902.d0fc308`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-unstable"`
 - nixpkgs: `/nix/store/8vfhnwmmzqqzy97q9c5m4bzyaqqf63zy-source`



### Notify maintainers

Maintainers

This package has no maintainers.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/440546
