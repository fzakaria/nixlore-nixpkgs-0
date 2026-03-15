From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.pkginfo2
Date: Sun, 15 Mar 2026 22:21:41 +0000
Message-ID: <500230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500230
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix-build -A python3Packages.pkginfo2` (tested on `533335db4d4b1d4c3450adcaa9f02b94e64ae2ff`)

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/322463034

### Relevant log output

```console
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/bash"
configure flags: --prefix=/nix/store/vhyv4980wkmskkmlsj7nnpw1vbk17q9m-python3.14-pkginfo2-30.1.0 --bindir=/nix/store/vhyv4980wkmskkmlsj7nnpw1vbk17q9m-python3.14-pkginfo2-30.1.0/bin --sbindir=/nix/store/vhyv4980wkmskkmlsj7nnpw1vbk17q9m-python3.14-pkginfo2-30.1.0/sbin --includedir=/nix/store/vhyv4980wkmskkmlsj7nnpw1vbk17q9m-python3.14-pkginfo2-30.1.0/include --mandir=/nix/store/vhyv4980wkmskkmlsj7nnpw1vbk17q9m-python3.14-pkginfo2-30.1.0/share/man --infodir=/nix/store/vhyv4980wkmskkmlsj7nnpw1vbk17q9m-python3.14-pkginfo2-30.1.0/share/info --docdir=/nix/store/vhyv4980wkmskkmlsj7nnpw1vbk17q9m-python3.14-pkginfo2-30.1.0/share/doc/python3.14-pkginfo2 --libdir=/nix/store/vhyv4980wkmskkmlsj7nnpw1vbk17q9m-python3.14-pkginfo2-30.1.0/lib --libexecdir=/nix/store/vhyv4980wkmskkmlsj7nnpw1vbk17q9m-python3.14-pkginfo2-30.1.0/libexec --localedir=/nix/store/vhyv4980wkmskkmlsj7nnpw1vbk17q9m-python3.14-pkginfo2-30.1.0/share/locale
./configure: line 109: curl: command not found
```

### Additional context

adding curl to `nativeBuildInputs` while result in a fetch error:
```
       > ./configure: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/bash"
       > configure flags: --prefix=/nix/store/k2d3x4aia7vbb14dfjp10y7w0slwm2gv-python3.13-pkginfo2-30.1.0 --bindir=/nix/store/k2d3x4aia7vbb14dfjp10y7w0slwm2gv-python3.13-pkginfo2-30.1.0/bin --sbindir=/nix/store/k2d3x4aia7vbb14dfjp10y7w0slwm2gv-python3.13-pkginfo2-30.1.0/sbin --includedir=/nix/store/k2d3x4aia7vbb14dfjp10y7w0slwm2gv-python3.13-pkginfo2-30.1.0/include --mandir=/nix/store/k2d3x4aia7vbb14dfjp10y7w0slwm2gv-python3.13-pkginfo2-30.1.0/share/man --infodir=/nix/store/k2d3x4aia7vbb14dfjp10y7w0slwm2gv-python3.13-pkginfo2-30.1.0/share/info --docdir=/nix/store/k2d3x4aia7vbb14dfjp10y7w0slwm2gv-python3.13-pkginfo2-30.1.0/share/doc/python3.13-pkginfo2 --libdir=/nix/store/k2d3x4aia7vbb14dfjp10y7w0slwm2gv-python3.13-pkginfo2-30.1.0/lib --libexecdir=/nix/store/k2d3x4aia7vbb14dfjp10y7w0slwm2gv-python3.13-pkginfo2-30.1.0/libexec --localedir=/nix/store/k2d3x4aia7vbb14dfjp10y7w0slwm2gv-python3.13-pkginfo2-30.1.0/share/locale
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >   0      0   0      0   0      0      0      0                              0curl: (6) Could not resolve host: bootstrap.pypa.io
       For full logs, run:
         nix log /nix/store/8375v570fxxq4f17111apvfaccsikyvj-python3.13-pkginfo2-30.1.0.drv
```

using `dontConfigure = true;` fail on tests:
```
       > =========================== short test summary info ============================
       > ERROR tests/examples/mypackage-0.1/setup.py
       > ERROR tests/wonky/namespaced/wonky/__init__.py
       > ERROR tests/wonky/namespaced/wonky/__init__.py
       > !!!!!!!!!!!!!!!!!!! Interrupted: 3 errors during collection !!!!!!!!!!!!!!!!!!!!
       > ======================== 2 warnings, 3 errors in 0.87s =========================
```
I cant tell if this is related.

This break `scancode-toolkit`, noticed in #499952

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.8, NixOS, 26.05 (Yarara), 26.05.20260130.62c8382`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/9ddbmv9s0h6092m1fi85rv2vv32165lp-source`

### Notify maintainers

@fabaff 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/500230
