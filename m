From: "michelealbrigo" <michelealbrigo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: darktable
Date: Wed, 27 Aug 2025 07:35:52 +0000
Message-ID: <437429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437429
X-GitHub-Login: michelealbrigo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Steps to reproduce
```
config = {
 environment.systemPackages = with pkgs; [
  darktable
 ];
};
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/305829827

### Relevant log output
```console
error: builder for '/nix/store/scsk168bj9p9zs2fvic870ny5z1pcgxy-osm-gps-map-1.2.0.drv' failed with exit code 2;
       last 25 log lines:
       > config.status: creating docs/reference/version.xml
       > config.status: creating config.h
       > config.status: executing depfiles commands
       > config.status: executing libtool commands
       >
       > osm-gps-map v1.2.0
       >
       > Prefix............... : /nix/store/nby7kg7v0s4gr6f1yd3j732cs9dxr1zh-osm-gps-map-1.2.0
       > Introspection support : yes
       > gtk-doc documentation : no
       >
       > Running phase: buildPhase
       > build flags: SHELL=/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash
       > CDPATH="${ZSH_VERSION+.}:" && cd . && /nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash /build/source/missing aclocal-1.16 -I m4
       > /build/source/missing: line 81: aclocal-1.16: command not found
       > WARNING: 'aclocal-1.16' is missing on your system.
       >          You should only need it if you modified 'acinclude.m4' or
       >          'configure.ac' or m4 files included by 'configure.ac'.
       >          The 'aclocal' program is part of the GNU Automake package:
       >          <https://www.gnu.org/software/automake>
       >          It also requires GNU Autoconf, GNU m4 and Perl in order to run:
       >          <https://www.gnu.org/software/autoconf>
       >          <https://www.gnu.org/software/m4/>
       >          <https://www.perl.org/>
       > make: *** [Makefile:440: aclocal.m4] Error 127
       For full logs, run:
         nix log /nix/store/scsk168bj9p9zs2fvic870ny5z1pcgxy-osm-gps-map-1.2.0.drv
error: 1 dependencies of derivation '/nix/store/6gc9gdslmg3mcvsv18d27s6klc2jsffx-darktable-5.2.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lgl57q1l73abr7axdfvmpcrnjdj1y85g-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8x0s9hw9a3rvqzkyl3bvagp3jg8q63sp-nixos-system-tycho-station-25.11.20250825.3b9f00d.drv' failed to build
```
### Additional context

There are some past issues which might be relevant to this: https://github.com/NixOS/nixpkgs/issues/432583 https://github.com/NixOS/nixpkgs/issues/429268 https://github.com/NixOS/nixpkgs/issues/402543 (it looks like osm-gps-map is outdated and breaks frequently when things around are changed, hence the build failure of Darktable, which depends on it).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.1, NixOS, 25.11 (Xantusia), 25.11.20250819.2007595`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `""`
 - nixpkgs: `/nix/store/pxnx7dbr0pz3qpgw2r315wdbb00afdw7-source`

### Notify maintainers

@flosse @mrVanDalo @paperdigits @freyacodes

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
GitHub: https://github.com/NixOS/nixpkgs/issues/437429
