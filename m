From: "holy-bannaa" <holy-bannaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cdesktopenv
Date: Fri, 05 Dec 2025 21:59:15 +0000
Message-ID: <468235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468235
X-GitHub-Login: holy-bannaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. add  `services.xserver.desktopManager.cde.enable = true;` to configuration.nix
2. rebuild

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/314155056

### Relevant log output
```console
error: Cannot build '/nix/store/1zqvy8z13ia2n6wybsp044w3ay071s8v-cde-2.5.1.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/gil27b04qlpvy8p6ppl1bcpv0m1wkqsa-cde-2.5.1
       Last 25 log lines:
       > connect.c:88:19: error: initialization of 'LONG' {aka 'int'} from 'void *' makes integer from pointer without a cast [-Wint-conversion]
       >    88 |    DB_ADDR ndba = NULL;   /* db address of next member record */
       >       |                   ^~~~
       > make[4]: *** [Makefile:701: libraima_la-connect.lo] Error 1
       > make[4]: *** Waiting for unfinished jobs....
       > libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../../include -DANSICPP -DMULTIBYTE -DNLS16 -D_POSIX_SOURCE -D_DEFAULT_SOURCE -D_BSD_SOURCE -D_SVID_SOURCE -DUSE_XINERAMA -DUSE_XRENDER -DCDE_INSTALLATION_TOP=\"/nix/store/gil27b04qlpvy8p6ppl1bcpv0m1wkqsa-cde-2.5.1\" -I../../../include/Dt -I../../../include -DCDE_CONFIGURATION_TOP=\"/nix/store/gil27b04qlpvy8p6ppl1bcpv0m1wkqsa-cde-2.5.1/etc\" -DNO_TRANS -DUNIX -D_POSIX_SOURCE -DMULTIBYTE -D_XOPEN_SOURCE=700 -g -O2 -DOPT_TIRPC -I/nix/store/pakx07cmlfmrnk03kz46kmiaf4cx6lb1-libtirpc-1.3.7-dev/include/tirpc -Wno-unused-result -Wno-write-strings -fno-strict-aliasing -Wno-format-truncation -pthread -c csowrite.c  -fPIC -DPIC -o .libs/libraima_la-csowrite.o
       > libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../../include -DANSICPP -DMULTIBYTE -DNLS16 -D_POSIX_SOURCE -D_DEFAULT_SOURCE -D_BSD_SOURCE -D_SVID_SOURCE -DUSE_XINERAMA -DUSE_XRENDER -DCDE_INSTALLATION_TOP=\"/nix/store/gil27b04qlpvy8p6ppl1bcpv0m1wkqsa-cde-2.5.1\" -I../../../include/Dt -I../../../include -DCDE_CONFIGURATION_TOP=\"/nix/store/gil27b04qlpvy8p6ppl1bcpv0m1wkqsa-cde-2.5.1/etc\" -DNO_TRANS -DUNIX -D_POSIX_SOURCE -DMULTIBYTE -D_XOPEN_SOURCE=700 -g -O2 -DOPT_TIRPC -I/nix/store/pakx07cmlfmrnk03kz46kmiaf4cx6lb1-libtirpc-1.3.7-dev/include/tirpc -Wno-unused-result -Wno-write-strings -fno-strict-aliasing -Wno-format-truncation -pthread -c dbacode.c  -fPIC -DPIC -o .libs/libraima_la-dbacode.o
       > libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../../include -DANSICPP -DMULTIBYTE -DNLS16 -D_POSIX_SOURCE -D_DEFAULT_SOURCE -D_BSD_SOURCE -D_SVID_SOURCE -DUSE_XINERAMA -DUSE_XRENDER -DCDE_INSTALLATION_TOP=\"/nix/store/gil27b04qlpvy8p6ppl1bcpv0m1wkqsa-cde-2.5.1\" -I../../../include/Dt -I../../../include -DCDE_CONFIGURATION_TOP=\"/nix/store/gil27b04qlpvy8p6ppl1bcpv0m1wkqsa-cde-2.5.1/etc\" -DNO_TRANS -DUNIX -D_POSIX_SOURCE -DMULTIBYTE -D_XOPEN_SOURCE=700 -g -O2 -DOPT_TIRPC -I/nix/store/pakx07cmlfmrnk03kz46kmiaf4cx6lb1-libtirpc-1.3.7-dev/include/tirpc -Wno-unused-result -Wno-write-strings -fno-strict-aliasing -Wno-format-truncation -pthread -c dbdpath.c  -fPIC -DPIC -o .libs/libraima_la-dbdpath.o
       > libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../../include -DANSICPP -DMULTIBYTE -DNLS16 -D_POSIX_SOURCE -D_DEFAULT_SOURCE -D_BSD_SOURCE -D_SVID_SOURCE -DUSE_XINERAMA -DUSE_XRENDER -DCDE_INSTALLATION_TOP=\"/nix/store/gil27b04qlpvy8p6ppl1bcpv0m1wkqsa-cde-2.5.1\" -I../../../include/Dt -I../../../include -DCDE_CONFIGURATION_TOP=\"/nix/store/gil27b04qlpvy8p6ppl1bcpv0m1wkqsa-cde-2.5.1/etc\" -DNO_TRANS -DUNIX -D_POSIX_SOURCE -DMULTIBYTE -D_XOPEN_SOURCE=700 -g -O2 -DOPT_TIRPC -I/nix/store/pakx07cmlfmrnk03kz46kmiaf4cx6lb1-libtirpc-1.3.7-dev/include/tirpc -Wno-unused-result -Wno-write-strings -fno-strict-aliasing -Wno-format-truncation -pthread -c dbfpath.c  -fPIC -DPIC -o .libs/libraima_la-dbfpath.o
       > libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../../include -DANSICPP -DMULTIBYTE -DNLS16 -D_POSIX_SOURCE -D_DEFAULT_SOURCE -D_BSD_SOURCE -D_SVID_SOURCE -DUSE_XINERAMA -DUSE_XRENDER -DCDE_INSTALLATION_TOP=\"/nix/store/gil27b04qlpvy8p6ppl1bcpv0m1wkqsa-cde-2.5.1\" -I../../../include/Dt -I../../../include -DCDE_CONFIGURATION_TOP=\"/nix/store/gil27b04qlpvy8p6ppl1bcpv0m1wkqsa-cde-2.5.1/etc\" -DNO_TRANS -DUNIX -D_POSIX_SOURCE -DMULTIBYTE -D_XOPEN_SOURCE=700 -g -O2 -DOPT_TIRPC -I/nix/store/pakx07cmlfmrnk03kz46kmiaf4cx6lb1-libtirpc-1.3.7-dev/include/tirpc -Wno-unused-result -Wno-write-strings -fno-strict-aliasing -Wno-format-truncation -pthread -c dbswab.c  -fPIC -DPIC -o .libs/libraima_la-dbswab.o
       > libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../../include -DANSICPP -DMULTIBYTE -DNLS16 -D_POSIX_SOURCE -D_DEFAULT_SOURCE -D_BSD_SOURCE -D_SVID_SOURCE -DUSE_XINERAMA -DUSE_XRENDER -DCDE_INSTALLATION_TOP=\"/nix/store/gil27b04qlpvy8p6ppl1bcpv0m1wkqsa-cde-2.5.1\" -I../../../include/Dt -I../../../include -DCDE_CONFIGURATION_TOP=\"/nix/store/gil27b04qlpvy8p6ppl1bcpv0m1wkqsa-cde-2.5.1/etc\" -DNO_TRANS -DUNIX -D_POSIX_SOURCE -DMULTIBYTE -D_XOPEN_SOURCE=700 -g -O2 -DOPT_TIRPC -I/nix/store/pakx07cmlfmrnk03kz46kmiaf4cx6lb1-libtirpc-1.3.7-dev/include/tirpc -Wno-unused-result -Wno-write-strings -fno-strict-aliasing -Wno-format-truncation -pthread -c dbuserid.c  -fPIC -DPIC -o .libs/libraima_la-dbuserid.o
       > libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../../include -DANSICPP -DMULTIBYTE -DNLS16 -D_POSIX_SOURCE -D_DEFAULT_SOURCE -D_BSD_SOURCE -D_SVID_SOURCE -DUSE_XINERAMA -DUSE_XRENDER -DCDE_INSTALLATION_TOP=\"/nix/store/gil27b04qlpvy8p6ppl1bcpv0m1wkqsa-cde-2.5.1\" -I../../../include/Dt -I../../../include -DCDE_CONFIGURATION_TOP=\"/nix/store/gil27b04qlpvy8p6ppl1bcpv0m1wkqsa-cde-2.5.1/etc\" -DNO_TRANS -DUNIX -D_POSIX_SOURCE -DMULTIBYTE -D_XOPEN_SOURCE=700 -g -O2 -DOPT_TIRPC -I/nix/store/pakx07cmlfmrnk03kz46kmiaf4cx6lb1-libtirpc-1.3.7-dev/include/tirpc -Wno-unused-result -Wno-write-strings -fno-strict-aliasing -Wno-format-truncation -pthread -c discon.c  -fPIC -DPIC -o .libs/libraima_la-discon.o
       > libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../../include -DANSICPP -DMULTIBYTE -DNLS16 -D_POSIX_SOURCE -D_DEFAULT_SOURCE -D_BSD_SOURCE -D_SVID_SOURCE -DUSE_XINERAMA -DUSE_XRENDER -DCDE_INSTALLATION_TOP=\"/nix/store/gil27b04qlpvy8p6ppl1bcpv0m1wkqsa-cde-2.5.1\" -I../../../include/Dt -I../../../include -DCDE_CONFIGURATION_TOP=\"/nix/store/gil27b04qlpvy8p6ppl1bcpv0m1wkqsa-cde-2.5.1/etc\" -DNO_TRANS -DUNIX -D_POSIX_SOURCE -DMULTIBYTE -D_XOPEN_SOURCE=700 -g -O2 -DOPT_TIRPC -I/nix/store/pakx07cmlfmrnk03kz46kmiaf4cx6lb1-libtirpc-1.3.7-dev/include/tirpc -Wno-unused-result -Wno-write-strings -fno-strict-aliasing -Wno-format-truncation -pthread -c delete.c  -fPIC -DPIC -o .libs/libraima_la-delete.o
       > libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../../include -DANSICPP -DMULTIBYTE -DNLS16 -D_POSIX_SOURCE -D_DEFAULT_SOURCE -D_BSD_SOURCE -D_SVID_SOURCE -DUSE_XINERAMA -DUSE_XRENDER -DCDE_INSTALLATION_TOP=\"/nix/store/gil27b04qlpvy8p6ppl1bcpv0m1wkqsa-cde-2.5.1\" -I../../../include/Dt -I../../../include -DCDE_CONFIGURATION_TOP=\"/nix/store/gil27b04qlpvy8p6ppl1bcpv0m1wkqsa-cde-2.5.1/etc\" -DNO_TRANS -DUNIX -D_POSIX_SOURCE -DMULTIBYTE -D_XOPEN_SOURCE=700 -g -O2 -DOPT_TIRPC -I/nix/store/pakx07cmlfmrnk03kz46kmiaf4cx6lb1-libtirpc-1.3.7-dev/include/tirpc -Wno-unused-result -Wno-write-strings -fno-strict-aliasing -Wno-format-truncation -pthread -c dblfcns.c  -fPIC -DPIC -o .libs/libraima_la-dblfcns.o
       > libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../../include -DANSICPP -DMULTIBYTE -DNLS16 -D_POSIX_SOURCE -D_DEFAULT_SOURCE -D_BSD_SOURCE -D_SVID_SOURCE -DUSE_XINERAMA -DUSE_XRENDER -DCDE_INSTALLATION_TOP=\"/nix/store/gil27b04qlpvy8p6ppl1bcpv0m1wkqsa-cde-2.5.1\" -I../../../include/Dt -I../../../include -DCDE_CONFIGURATION_TOP=\"/nix/store/gil27b04qlpvy8p6ppl1bcpv0m1wkqsa-cde-2.5.1/etc\" -DNO_TRANS -DUNIX -D_POSIX_SOURCE -DMULTIBYTE -D_XOPEN_SOURCE=700 -g -O2 -DOPT_TIRPC -I/nix/store/pakx07cmlfmrnk03kz46kmiaf4cx6lb1-libtirpc-1.3.7-dev/include/tirpc -Wno-unused-result -Wno-write-strings -fno-strict-aliasing -Wno-format-truncation -pthread -c dio.c  -fPIC -DPIC -o .libs/libraima_la-dio.o
       > libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../../include -DANSICPP -DMULTIBYTE -DNLS16 -D_POSIX_SOURCE -D_DEFAULT_SOURCE -D_BSD_SOURCE -D_SVID_SOURCE -DUSE_XINERAMA -DUSE_XRENDER -DCDE_INSTALLATION_TOP=\"/nix/store/gil27b04qlpvy8p6ppl1bcpv0m1wkqsa-cde-2.5.1\" -I../../../include/Dt -I../../../include -DCDE_CONFIGURATION_TOP=\"/nix/store/gil27b04qlpvy8p6ppl1bcpv0m1wkqsa-cde-2.5.1/etc\" -DNO_TRANS -DUNIX -D_POSIX_SOURCE -DMULTIBYTE -D_XOPEN_SOURCE=700 -g -O2 -DOPT_TIRPC -I/nix/store/pakx07cmlfmrnk03kz46kmiaf4cx6lb1-libtirpc-1.3.7-dev/include/tirpc -Wno-unused-result -Wno-write-strings -fno-strict-aliasing -Wno-format-truncation -pthread -c destroy.c  -fPIC -DPIC -o .libs/libraima_la-destroy.o
       > libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../../include -DANSICPP -DMULTIBYTE -DNLS16 -D_POSIX_SOURCE -D_DEFAULT_SOURCE -D_BSD_SOURCE -D_SVID_SOURCE -DUSE_XINERAMA -DUSE_XRENDER -DCDE_INSTALLATION_TOP=\"/nix/store/gil27b04qlpvy8p6ppl1bcpv0m1wkqsa-cde-2.5.1\" -I../../../include/Dt -I../../../include -DCDE_CONFIGURATION_TOP=\"/nix/store/gil27b04qlpvy8p6ppl1bcpv0m1wkqsa-cde-2.5.1/etc\" -DNO_TRANS -DUNIX -D_POSIX_SOURCE -DMULTIBYTE -D_XOPEN_SOURCE=700 -g -O2 -DOPT_TIRPC -I/nix/store/pakx07cmlfmrnk03kz46kmiaf4cx6lb1-libtirpc-1.3.7-dev/include/tirpc -Wno-unused-result -Wno-write-strings -fno-strict-aliasing -Wno-format-truncation -pthread -c disdel.c  -fPIC -DPIC -o .libs/libraima_la-disdel.o
       > make[4]: Leaving directory '/build/cde-2.5.1/lib/DtSearch/raima'
       > make[3]: *** [Makefile:1018: all-recursive] Error 1
       > make[3]: Leaving directory '/build/cde-2.5.1/lib/DtSearch'
       > make[2]: *** [Makefile:556: all] Error 2
       > make[2]: Leaving directory '/build/cde-2.5.1/lib/DtSearch'
       > make[1]: *** [Makefile:441: all-recursive] Error 1
       > make[1]: Leaving directory '/build/cde-2.5.1/lib'
       > make: *** [Makefile:586: all-recursive] Error 1
       For full logs, run:
         nix log /nix/store/1zqvy8z13ia2n6wybsp044w3ay071s8v-cde-2.5.1.drv
error: Cannot build '/nix/store/b6wr688bflpw4n4rcb05b2hmpbkavhgj-ensure-all-wrappers-paths-exist.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1zv0y0syqacpfrxnjxg61amklprads7p-ensure-all-wrappers-paths-exist
error: Cannot build '/nix/store/5dsz3wn0bnz6hwikk78i1cf47hbm3nx4-security-wrapper-dtmail-x86_64-unknown-linux-musl.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/298r2zxnxp8ai2gdd5ddzc0mdd248id9-security-wrapper-dtmail-x86_64-unknown-linux-musl
error: Cannot build '/nix/store/v5qbsx6w57wb2pvgqf4g7l5pjgwv4hra-xinetd.conf.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4wfgq1wf0fkm6wh58ciz6mdzan0fsgy1-xinetd.conf
error: Cannot build '/nix/store/w3b2l23vl6v9j79gyxd28ihkqhq4206y-xsession.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6lnn4lhi0v186s94s5dnabb8g9wkc1gx-xsession
error: Cannot build '/nix/store/35k9d5l272jgwmj527h175g0aiw8qfqg-nixos-system-greg-butterschotch-26.05.20251203.ebc94f8.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/vr5k39ix03ayrmmaf76sqq3z0d1q3si0-nixos-system-greg-butterschotch-26.05.20251203.ebc94f8
```
### Additional context

<3

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.17.9-xanmod1, NixOS, 26.05 (Yarara), 26.05.20251203.ebc94f8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/vnrrzq0vf5m2432a3bcgw0r6vw3rrfx8-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/468235
