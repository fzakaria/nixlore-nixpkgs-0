From: "Phantomwise" <Phantomwise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: exactaudiocopy
Date: Tue, 13 Jan 2026 00:04:36 +0000
Message-ID: <479524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479524
X-GitHub-Login: Phantomwise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

1. Have the package in your config
2. Update channel and try to rebuild
3. Build fails

Build failure details:
1. Rebuilding in progress
2. Building Cygwin
3. `trying https://mirrors.kernel.org/sourceware/cygwin/x86_64/release/cygwin/cygwin-3.6.1-1-x86_64.tar.xz`
4. then a load of errors ending with:
5. `error: cannot download cygwin-3.6.1-1-x86_64.tar.xz from any mirror`
6. more errors because of dependency chain

I checked https://mirrors.kernel.org/sourceware/cygwin/x86_64/release/cygwin/ and there's no `cygwin-3.6.1-1-x86_64.tar.xz`, the earlier version listed is `cygwin-3.6.3-1-x86_64.tar.xz` so I assume 3.6.1 is deprecated and has been removed.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
building '/nix/store/i38grn86gdrdjh75kbwj4j5szqppjw2z-cygwin-3.6.1-1-x86_64.tar.xz.drv'...
Compiler for C supports arguments -Werror=implicit: YES 
Compiler for C supports arguments -Werror=nonnull: YES 
Compiler for C supports arguments -Werror=init-self: YES 
Compiler for C supports arguments -Werror=main: YES 
Compiler for C supports arguments -Werror=missing-braces: YES 
Compiler for C supports arguments -Werror=sequence-point: YES 
Compiler for C supports arguments -Werror=return-type: YES 
Compiler for C supports arguments -Werror=trigraphs: YES 
Compiler for C supports arguments -Werror=array-bounds: YES 
Compiler for C supports arguments -Werror=write-strings: YES 
Compiler for C supports arguments -Werror=address: YES 
Compiler for C supports arguments -Werror=int-to-pointer-cast: YES 
Compiler for C supports arguments -Werror=pointer-to-int-cast: YES 
meson.build:61: WARNING: Consider using the built-in warning_level option instead of using "-Wall".
Found pkg-config: YES (/nix/store/ax8fg6rkz3aizf3lpqigqn55rc6bjkqs-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2

trying https://mirrors.kernel.org/sourceware/cygwin/x86_64/release/cygwin/cygwin-3.6.1-1-x86_64.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
Run-time dependency x11 found: YES 1.8.12
Run-time dependency xproto found: YES 7.0.33
Run-time dependency randrproto found: YES 1.6.0
Run-time dependency renderproto found: YES 0.11.1
Run-time dependency xextproto found: YES 7.3.0
Run-time dependency inputproto found: YES 2.3.99.2
Run-time dependency kbproto found: YES 1.0.7
Run-time dependency fontsproto found: YES 2.1.3
Run-time dependency fixesproto found: YES 6.1
Run-time dependency damageproto found: YES 1.2.1
Run-time dependency xcmiscproto found: YES 1.2.2
Run-time dependency bigreqsproto found: YES 1.1.2
Run-time dependency presentproto found: YES 1.4
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
Run-time dependency xtrans found: YES 1.6.0
Run-time dependency videoproto found: YES 2.3.3
Run-time dependency compositeproto found: YES 0.4.2
Run-time dependency recordproto found: YES 1.14.2
Run-time dependency scrnsaverproto found: YES 1.2.3
Run-time dependency resourceproto found: YES 1.2.0
Run-time dependency dri3proto found: YES 1.4
Run-time dependency xineramaproto found: YES 1.2.1
Run-time dependency xf86bigfontproto found: YES 1.2.0
Run-time dependency xf86vidmodeproto found: YES 2.3.1
Run-time dependency xshmfence found: YES 1.3.3
Run-time dependency xwaylandproto found: YES 1.0
Run-time dependency dpmsproto found: YES 1.2
Run-time dependency pixman-1 found: YES 0.46.4
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency libbsd-overlay found: NO (tried pkgconfig and cmake)
Run-time dependency xkbcomp found: YES 1.5.0
Run-time dependency xkbfile found: YES 1.1.3
Run-time dependency xfont2 found: YES 2.0.7
Run-time dependency libsystemd found: YES 258
Run-time dependency libxcvt found: YES 0.1.3
Run-time dependency wayland-client found: YES 1.24.0
Run-time dependency wayland-protocols found: YES 1.45
Dependency libxcvt found: YES 0.1.3 (cached)
Dependency xshmfence found: YES 1.3.3 (cached)
Run-time dependency libdrm found: YES 2.4.129
Run-time dependency epoxy found: YES 1.5.10
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries 
Warning: left.
Checking for function "getaddrinfo" : YES 
Run-time dependency gbm found: YES 25.1.0
Dependency epoxy found: YES 1.5.10 (cached)
Run-time dependency libdecor-0 found: YES 0.2.4
Run-time dependency libei-1.0 found: YES 1.5.0
Run-time dependency liboeffis-1.0 found: YES 1.5.0
Checking for function "SHA1Init" : NO 
Checking for function "CC_SHA1_Init" : NO 
Has header "wincrypt.h" : NO 
Library md found: NO
Run-time dependency libsha1 found: NO (tried pkgconfig and cmake)
Run-time dependency nettle found: NO (tried pkgconfig and cmake)
libgcrypt-config found: NO
Run-time dependency libgcrypt found: NO (tried pkgconfig and config-tool)
Library crypto found: YES
Run-time dependency openssl found: YES 3.6.0
Message: Using libcrypto SHA1 functions
Run-time dependency xdmcp found: YES 1.1.5
Dependency libdrm found: YES 2.4.129 (cached)
Has header "sys/eventfd.h" : YES 
Has header "sys/shm.h" : YES 
Library m found: YES
Library dl found: YES
Run-time dependency libselinux found: NO (tried pkgconfig and cmake)
Run-time dependency audit found: NO (tried pkgconfig and cmake)
Run-time dependency libunwind found: YES 1.8.3
Configuring Xserver.1 using configuration
Run-time dependency xorg-sgml-doctools found: NO (tried pkgconfig and cmake)
Program xmlto found: NO
Program xsltproc found: NO
Program fop found: NO
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
Run-time dependency dri found: YES 25.0
Checking if "typeof()" compiles: YES 
Checking for function "clock_gettime" : YES 
Checking if "CLOCK_MONOTONIC" compiles: YES 
Checking for size of "unsigned long" : 8 
Header "pthread.h" has symbol "PTHREAD_MUTEX_RECURSIVE" : YES 
Checking if "pthread_setname_np(tid, name)" compiles: YES 
Has header "dlfcn.h" : YES 
Has header "execinfo.h" : YES 
Has header "fnmatch.h" : YES 
Has header "stdlib.h" : YES 
Has header "string.h" : YES 
Has header "strings.h" : YES 
Has header "sys/ucred.h" : NO 
Has header "sys/utsname.h" : YES 
Has header "sys/sysmacros.h" : YES 
Checking for function "arc4random_buf" with dependency libbsd-overlay: YES 
Checking for function "backtrace" : YES 
copying path '/nix/store/qfa5rw6mdrz8m4zdir1792apzai0g6di-gst-plugins-base-1.26.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/56rs7ni7z29nr34sby4zk2l0va7aqmpv-gstreamer-1.26.5' from 'https://cache.nixos.org'...
Checking for function "cbrt" : YES 
Checking for function "epoll_create1" : YES 
Checking for function "getuid" : YES 
Checking for function "geteuid" : YES 
Checking for function "isastream" : NO 
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Checking for function "issetugid" : NO 
error: cannot download cygwin-3.6.1-1-x86_64.tar.xz from any mirror
building '/nix/store/agbj21xmiz29rg5yppfxdvkgzyxz2kl0-closure-info.drv'...
error: Cannot build '/nix/store/i38grn86gdrdjh75kbwj4j5szqppjw2z-cygwin-3.6.1-1-x86_64.tar.xz.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/v2kbp9xz2mdfvlm108qr3n1xp88m5my9-cygwin-3.6.1-1-x86_64.tar.xz
error: Cannot build '/nix/store/1hdi7mq707pfwbzfqd0rv0mna3ylinrd-patched_eac-1.8.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/miipdigqddyldgbv6g458l86rkx8zbyc-patched_eac-1.8.0
error: Cannot build '/nix/store/3pvgm3ipa2lqds8fa5rsr7vmafk5b054-exact-audio-copy.desktop.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/a57gghksypyb727b5xwlplpg782vhpx6-exact-audio-copy.desktop
error: Cannot build '/nix/store/g9h3rgapksgm2g0gkdb5q6plhphbv9c7-exact-audio-copy-1.8.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5kabn6vmc0bill8qga2m70wjskzk0sbp-exact-audio-copy-1.8.0
copying path '/nix/store/85as3fcny430f3dkh1a52hz0nggiphys-libbpf-1.6.2' from 'https://cache.nixos.org'...
copying path '/nix/store/ihab92a7g78281v01wbvggycdjm7amyp-pango-1.57.0-dev' from 'https://cache.nixos.org'...
error: Cannot build '/nix/store/n5glhiavv9i9ld52kk89ikd6pxw94smn-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/p5saw3952f6y5sx15r4kna0sinrichm6-system-path
copying path '/nix/store/2qfbxd5268m5v1h8f8nwz6kp18x3d0dy-mesa-25.2.6' from 'https://cache.nixos.org'...
copying path '/nix/store/mbldvj355jqx9hbaa1x1g92sf032yv55-systemd-minimal-258.2' from 'https://cache.nixos.org'...
copying path '/nix/store/rhycadw0v5x1abac2shxl5v0j2kgffhj-tpm2-tss-4.1.3' from 'https://cache.nixos.org'...
error: Cannot build '/nix/store/l8ncj5p6wl4ci6nql7nw8s2bsw3sdffl-nixos-system-nixos-25.11.3695.d03088749a11.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/adsdfpaaa70a7jmr09bdqr6lzqbiw569-nixos-system-nixos-25.11.3695.d03088749a11
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 1.
```
### Additional context

I answered "Hydra doesn't try to build the package" but that's only a guess.
What actually happens is that the search works for every valid package I try EXCEPT for `exactaudiocopy`, which causes a server error every time. But when I try to search a gibberish package name I get the same error, so I assume that means that Hydra isn't trying to build exactaudiocopy. However it's my first time using Hydra and I don't actually know how it works so my guess might be wrong.
```
500 Internal Server Error

DBIx::Class::Storage::DBI::_dbh_execute(): DBI Exception: DBD::Pg::st execute failed: ERROR: canceling statement due to statement timeout [for Statement "SELECT me.id, me.finished, me.timestamp, me.jobset_id, me.job, me.nixname, me.description, me.drvpath, me.system, me.license, me.homepage, me.maintainers, me.maxsilent, me.timeout, me.ischannel, me.iscurrent, me.priority, me.globalpriority, me.starttime, me.stoptime, me.iscachedbuild, me.buildstatus, me.size, me.closuresize, me.releasename, me.keep, me.notificationpendingsince FROM builds me LEFT JOIN buildoutputs buildoutputs ON buildoutputs.build = me.id WHERE ( buildoutputs.path ILIKE ? ) ORDER BY id desc LIMIT ?" with ParamValues: 1='%exactaudiocopy%', 2='10'] at /nix/store/dm6pd21b4gcz6x3i6qb6rxkhv8kdjr74-hydra-0.1.20260105.41daeb3/libexec/hydra/lib/Hydra/Controller/Root.pm line 545

[Hydra](http://nixos.org/hydra) 0.1.20260105.41daeb3 (using nix-2.32.6 and nix-eval-jobs-2.32.1).
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.3, NixOS, 25.11 (Xantusia), 25.11.3265.3c9db02515ef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11, nixos-unstable"`
 - nixpkgs: `/nix/store/vxz0kx0crh7k4mp2zcrjihb8myj4a9h2-nixos-25.11/nixos`

### Notify maintainers

@brendanreis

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
GitHub: https://github.com/NixOS/nixpkgs/issues/479524
