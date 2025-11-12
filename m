From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gcc.cc: fails to build without NIX_ENFORCE_PURITY
Date: Wed, 12 Nov 2025 00:05:59 +0000
Message-ID: <460809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460809
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I first noticed I couldn't build `gcc.cc` in a dev-shell, and then tracked the problem down to NIX_ENFORCE_PURITY.  When it's set, --sysroot is stripped in the ld wrapper. 

I believe --sysroot originally comes from this part of the linux stdenv:

```
                  # This affects only `xgcc` (the compiler which compiles the final compiler).
                  postFixup = (a.postFixup or "") + ''
                    echo "--sysroot=${lib.getDev prevStage.libc}" >> $out/nix-support/cc-cflags
                  '';
```

When it's not stripped, the initial configure fails with:

```
       > checking for the correct version of the gmp/mpfr libraries... no
       > configure: error: Building GCC requires GMP 4.2+, MPFR 3.1.0+ and MPC 0.8.0+.
       > Try the --with-gmp, --with-mpfr and/or --with-mpc options to specify
       > their locations.  Source code for these libraries can be found at
       > their respective hosting sites as well as at
       > https://gcc.gnu.org/pub/gcc/infrastructure/.  See also
       > http://gcc.gnu.org/install/prerequisites.html for additional info.  If
       > you obtained GMP, MPFR and/or MPC from a vendor distribution package,
       > make sure that you have installed both the libraries and the header
       > files.  They may be located in separate packages.
```

Which is caused by:

```
/nix/store/aal4c7s9m716gyr9jknlfvm04pp42bri-binutils-patchelfed-ld-2.44/bin/ld: /nix/store/s4mdinbgcqci35a9jd2iv30yyvv6dhwv-libmpc-1.3.1/lib/libmpc.so: undefined reference to `sqrt@GLIBC_2.2.5'
```

When --sysroot is removed from the ld args, this undefined reference goes away.

#24660 is sort of related.

### Steps to reproduce

```
nix build --impure --expr 'with import ./. {}; gcc.cc.overrideAttrs (super: { env.NIX_ENFORCE_PURITY = ""; })'
```

### Expected behaviour

package should ideally build in a dev-shell

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.3, NixOS, 25.11 (Xantusia), 25.11.20251017.8a92e6c`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(david): `"servers-22.11"`
 - channels(root): `""`
 - nixpkgs: `not found`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/460809
