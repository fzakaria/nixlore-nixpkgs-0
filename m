From: "moy" <moy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gccgo: fails to build in 26.05
Date: Fri, 26 Jun 2026 11:45:51 +0000
Message-ID: <535606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535606
X-GitHub-Login: moy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Package gccgo doesn't build in current stable (it used to in the previous release).

### Steps to reproduce

Just try to instantiate the package:
```
$ nix-shell -p gccgo |& tee /tmp/nix-shell-gccgo.txt
```
The build fails. Full output attached: [nix-shell-gccgo.txt](https://github.com/user-attachments/files/29379528/nix-shell-gccgo.txt)

Ideally the package should be fixed. Otherwise, perhaps the package should just be removed (doesn't build + no maintainer ...).

### Expected behaviour

It should build :-)

### Screenshots

_No response_

### Relevant log output

```console
The end of the output is:

       > make[4]: Entering directory '/build/build/x86_64-unknown-linux-gnu/libsanitizer'
       > true "AR_FLAGS=rc" "CC_FOR_BUILD=gcc" "CFLAGS=-O2 -I/nix/store/q5wv2ldpcv5w8yb2wmsngsygvlxb73fk-glibc-2.42-67-dev/include -B/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/ -idirafter /nix/store/q5wv2ldpcv5w8yb2wmsngsygvlxb73fk-glibc-2.42-67-dev/include -idirafter /nix/store/75jkvshvw6nbadwggndhkjmqqdfh6zv9-xgcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include-fixed -Wl,-rpath,/nix/store/ih0hrfkxjzxmfhy700cpzk8kgcd3h8ia-gccgo-15.2.0/lib -Wl,-L/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib -Wl,-rpath -Wl,/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib -Wl,-dynamic-linker=/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/ld-linux-x86-64.so.2" "CXXFLAGS=-O2 -I/nix/store/q5wv2ldpcv5w8yb2wmsngsygvlxb73fk-glibc-2.42-67-dev/include -B/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/ -idirafter /nix/store/q5wv2ldpcv5w8yb2wmsngsygvlxb73fk-glibc-2.42-67-dev/include -idirafter /nix/store/75jkvshvw6nbadwggndhkjmqqdfh6zv9-xgcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include-fixed -Wl,-rpath,/nix/store/ih0hrfkxjzxmfhy700cpzk8kgcd3h8ia-gccgo-15.2.0/lib -Wl,-L/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib -Wl,-rpath -Wl,/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib -Wl,-dynamic-linker=/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/ld-linux-x86-64.so.2" "CFLAGS_FOR_BUILD=-O2 -I/nix/store/q5wv2ldpcv5w8yb2wmsngsygvlxb73fk-glibc-2.42-67-dev/include -B/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/ -idirafter /nix/store/q5wv2ldpcv5w8yb2wmsngsygvlxb73fk-glibc-2.42-67-dev/include -idirafter /nix/store/75jkvshvw6nbadwggndhkjmqqdfh6zv9-xgcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include-fixed  -Wl,-L/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib -Wl,-rpath -Wl,/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib -Wl,-dynamic-linker=/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/ld-linux-x86-64.so.2" "CFLAGS_FOR_TARGET=-O2 -I/nix/store/q5wv2ldpcv5w8yb2wmsngsygvlxb73fk-glibc-2.42-67-dev/include -B/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/ -idirafter /nix/store/q5wv2ldpcv5w8yb2wmsngsygvlxb73fk-glibc-2.42-67-dev/include -idirafter /nix/store/75jkvshvw6nbadwggndhkjmqqdfh6zv9-xgcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include-fixed -Wl,-rpath,/nix/store/ih0hrfkxjzxmfhy700cpzk8kgcd3h8ia-gccgo-15.2.0/lib -Wl,-L/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib -Wl,-rpath -Wl,/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib -Wl,-dynamic-linker=/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/ld-linux-x86-64.so.2" "INSTALL=/nix/store/9s1f2d6d99gq1f142pi6xam51h0q1z4b-coreutils-static-9.10/bin/install -c" "INSTALL_DATA=/nix/store/9s1f2d6d99gq1f142pi6xam51h0q1z4b-coreutils-static-9.10/bin/install -c -m 644" "INSTALL_PROGRAM=/nix/store/9s1f2d6d99gq1f142pi6xam51h0q1z4b-coreutils-static-9.10/bin/install -c" "INSTALL_SCRIPT=/nix/store/9s1f2d6d99gq1f142pi6xam51h0q1z4b-coreutils-static-9.10/bin/install -c" "JC1FLAGS=" "LDFLAGS=-Wl,-rpath,/nix/store/ih0hrfkxjzxmfhy700cpzk8kgcd3h8ia-gccgo-15.2.0/lib -Wl,-L/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib -Wl,-rpath -Wl,/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib -Wl,-dynamic-linker=/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/ld-linux-x86-64.so.2" "LIBCFLAGS=-O2 -I/nix/store/q5wv2ldpcv5w8yb2wmsngsygvlxb73fk-glibc-2.42-67-dev/include -B/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/ -idirafter /nix/store/q5wv2ldpcv5w8yb2wmsngsygvlxb73fk-glibc-2.42-67-dev/include -idirafter /nix/store/75jkvshvw6nbadwggndhkjmqqdfh6zv9-xgcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include-fixed -Wl,-rpath,/nix/store/ih0hrfkxjzxmfhy700cpzk8kgcd3h8ia-gccgo-15.2.0/lib -Wl,-L/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib -Wl,-rpath -Wl,/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib -Wl,-dynamic-linker=/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/ld-linux-x86-64.so.2" "LIBCFLAGS_FOR_TARGET=-O2 -I/nix/store/q5wv2ldpcv5w8yb2wmsngsygvlxb73fk-glibc-2.42-67-dev/include -B/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/ -idirafter /nix/store/q5wv2ldpcv5w8yb2wmsngsygvlxb73fk-glibc-2.42-67-dev/include -idirafter /nix/store/75jkvshvw6nbadwggndhkjmqqdfh6zv9-xgcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include-fixed -Wl,-rpath,/nix/store/ih0hrfkxjzxmfhy700cpzk8kgcd3h8ia-gccgo-15.2.0/lib -Wl,-L/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib -Wl,-rpath -Wl,/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib -Wl,-dynamic-linker=/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/ld-linux-x86-64.so.2" "MAKE=make" "MAKEINFO=/build/gcc-15.2.0/missing makeinfo --split-size=5000000 --split-size=5000000   " "PICFLAG=" "PICFLAG_FOR_TARGET=" "SHELL=/nix/store/pzpmwj3agpmlkjfq0g62r2zxa7qysdya-bash-static-5.3/bin/bash" "RUNTESTFLAGS=" "exec_prefix=/nix/store/ih0hrfkxjzxmfhy700cpzk8kgcd3h8ia-gccgo-15.2.0" "infodir=/nix/store/ih0hrfkxjzxmfhy700cpzk8kgcd3h8ia-gccgo-15.2.0/share/info" "libdir=/nix/store/ih0hrfkxjzxmfhy700cpzk8kgcd3h8ia-gccgo-15.2.0/lib" "prefix=/nix/store/ih0hrfkxjzxmfhy700cpzk8kgcd3h8ia-gccgo-15.2.0" "includedir=/nix/store/ih0hrfkxjzxmfhy700cpzk8kgcd3h8ia-gccgo-15.2.0/include" "AR=ar " "AS=/build/build/./gcc/as" "LD=/build/build/./gcc/collect-ld" "LIBCFLAGS=-O2 -I/nix/store/q5wv2ldpcv5w8yb2wmsngsygvlxb73fk-glibc-2.42-67-dev/include -B/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/ -idirafter /nix/store/q5wv2ldpcv5w8yb2wmsngsygvlxb73fk-glibc-2.42-67-dev/include -idirafter /nix/store/75jkvshvw6nbadwggndhkjmqqdfh6zv9-xgcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include-fixed -Wl,-rpath,/nix/store/ih0hrfkxjzxmfhy700cpzk8kgcd3h8ia-gccgo-15.2.0/lib -Wl,-L/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib -Wl,-rpath -Wl,/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib -Wl,-dynamic-linker=/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/ld-linux-x86-64.so.2" "NM=/build/build/./gcc/nm" "PICFLAG=" "RANLIB=ranlib " "DESTDIR=" DO=all multi-do # make
       > make[4]: Leaving directory '/build/build/x86_64-unknown-linux-gnu/libsanitizer'
       > make[3]: Leaving directory '/build/build/x86_64-unknown-linux-gnu/libsanitizer'
       > make[2]: Leaving directory '/build/build/x86_64-unknown-linux-gnu/libsanitizer'
       > make[1]: Leaving directory '/build/build'
       > make: *** [Makefile:1104: all] Error 2
       For full logs, run:
         nix log /nix/store/irmq3bvsqlj09cv7sn8sv8yvwp3f9zq4-gccgo-15.2.0.drv
error: Cannot build '/nix/store/ii80f4f53p2h0yfdyr9v44ydv9sk1d6z-gccgo-wrapper-15.2.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/a6kj3izgkgrdg99nxvb5samnypd0aka6-gccgo-wrapper-15.2.0-man
         /nix/store/crvwmr9kkx51pbijzabqvi6chkyvws49-gccgo-wrapper-15.2.0-info
         /nix/store/p8cdsxqhss9184ah4v8gfwfsxx8n4690-gccgo-wrapper-15.2.0
error: Build failed due to failed dependency
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.05 (Yarara), 26.05.3123.667d5cf1c595`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/kyxkqg6wydr9c3g87503spqa1mbr7q70-nixos-26.05/nixos`



### Notify maintainers

No maintainer according to search.nixos.org

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/535606
