From: "trchen1033" <trchen1033@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnugrep: patchShebangs discrepancy between native and cross build
Date: Mon, 13 Jul 2026 17:51:08 +0000
Message-ID: <541546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541546
X-GitHub-Login: trchen1033
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Not sure if it is intentional or a bug. In native builds, the shebangs in `bin/egrep` and `bin/fgrep` were unpatched, e.g.:
```
$ nix build nixpkgs#gnugrep
$ cat result/bin/egrep
#! /bin/sh
exec /nix/store/w8xlvapzxcz23ba312q119p57bnc7200-gnugrep-3.12/bin/grep -E "$@"
```
While in cross builds the shebang is patched to `runtimeShellPackage`, e.g.:
```
$ nix build nixpkgs#pkgsCross.aarch64-multiplatform.gnugrep
$ cat result/bin/egrep
#!/nix/store/01hpdayb436avkx182bzdjaim6x3z8qx-bash-aarch64-unknown-linux-gnu-5.3p9/bin/sh
exec /nix/store/3ryg1lgyim4w3c8qfrg56flidlwynz3g-gnugrep-aarch64-unknown-linux-gnu-3.12/bin/grep -E "$@"
```

Arguably the native build is less hermetic, but it has always been a NixOS contract that `/bin/sh` must symlink to some reasonable version of bash.

On the other hand the cross build behavior caused problem with `modules/profiles/bashless.nix`. A minimal bashless NixOS cross build would fail due to this accidental dependency.

Overriding `runtimeShellPackage=null` would just work:
```
$ nix build --impure --expr '(builtins.getFlake "nixpkgs").legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.gnugrep.override {runtimeShellPackage=null;}'
$ cat result/bin/egrep
#! /bin/sh
exec /nix/store/xcyphxgim4d6nxdsa77g5gi595l4kavj-gnugrep-aarch64-unknown-linux-gnu-3.12/bin/grep -E "$@"
```

### Steps to reproduce

```
nix build nixpkgs#gnugrep
cat result/bin/egrep
nix build nixpkgs#pkgsCross.aarch64-multiplatform.gnugrep
cat result/bin/egrep
```

### Expected behaviour

I don't know what's correct. Personally I'd prefer `makeBinaryWrapper`.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.11-gentoo-dist, Gentoo, 2.18, nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.21.1) 2.34.7`
 - nixpkgs: `/nix/store/xabzwxx7wyg5q55l9g7s6bxp76dqha1k-nixpkgs/nixpkgs`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/541546
