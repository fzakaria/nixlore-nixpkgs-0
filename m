From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: at-spi2-atk build failure on staging-next on darwin
Date: Wed, 05 Nov 2025 09:20:45 +0000
Message-ID: <458768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458768
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

git checkout staging-next
```
git log|head
commit 6c9a2c41e4aceb29abdac9a9abbd205ba11c035d
Merge: b43ee8e4e23d e7e92a1a28f2
Author: dotlambda <github@dotlambda.de>
Date:   Wed Nov 5 06:21:24 2025 +0000

    python312Packages.mat2: fix tests (#458657)
```
nix build .#at-spi2-atk

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/yhk24axb0fpbxy4qrbmay64gi3y0s51r-at-spi2-core-2.58.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/719llm1spgdw05ny54hdpdpm9l51ipjf-at-spi2-core-2.58.0
         /nix/store/bqcjynp8y8c07x33lg37rbn7ix0yi3wl-at-spi2-core-2.58.0-dev
       Last 25 log lines:
       > [75/294] Compiling C object atspi/libatspi.0.dylib.p/atspi-event-listener.c.o
       > FAILED: [code=1] atspi/libatspi.0.dylib.p/atspi-event-listener.c.o
       > clang -Iatspi/libatspi.0.dylib.p -Iatspi -I../atspi -I. -I.. -Iregistryd -I../registryd -I/nix/store/qd1vgqmnnakl2s3ch5pp3w0pqccf0bch-dbus-1.14.10-dev/include/dbus-1.0 -I/nix/store/4gd89i9807hpig0hfk1f8118g5axq4xy-dbus-1.14.10-lib/lib/dbus-1.0/include -I/nix/store/m2skj7vms4w528rk9dn2vbr8k6lpa4ip-glib-2.86.1-dev/include -I/nix/store/m2skj7vms4w528rk9dn2vbr8k6lpa4ip-glib-2.86.1-dev/include/glib-2.0 -I/nix/store/ri2l6adygz41d0kpg0j2bcvmhc0p9bh9-glib-2.86.1/lib/glib-2.0/include -I/nix/store/nf90l2if2p7w1fwv2afr4n4h0hamn2an-libx11-1.8.12-dev/include -I/nix/store/jag4lmjsrjafbnnmp84sd2y5mfj9v7av-xorgproto-2024.1/include -I/nix/store/ypqcm46hc55zvyp9mb97pk7y8c0xcxmi-libxtst-1.2.5/include -I/nix/store/301zqa8in8ihldlminpyhmw5gqw9gx96-libxi-1.8.2-dev/include -fdiagnostics-color=always -Wall -Winvalid-pch -std=c99 -D_XOPEN_SOURCE=700 -D_GNU_SOURCE -DG_DISABLE_SINGLE_INCLUDES -DATK_DISABLE_SINGLE_INCLUDES '-DG_LOG_DOMAIN="dbind"' -MD -MQ atspi/libatspi.0.dylib.p/atspi-event-listener.c.o -MF atspi/libatspi.0.dylib.p/atspi-event-listener.c.o.d -o atspi/libatspi.0.dylib.p/atspi-event-listener.c.o -c ../atspi/atspi-event-listener.c
       > ../atspi/atspi-event-listener.c:1039:3: error: call to undeclared function 'timersub'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
       >  1039 |   timersub (&cur_time, &window_filter_time, &elapsed_time);
       >       |   ^
       > 1 error generated.
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/gbcxxnc5wkgsgiccx7s8xwfiqvrblf4w-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/458768
