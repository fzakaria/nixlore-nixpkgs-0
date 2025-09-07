From: "growler" <growler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ttfautohints: fails to build on aarch64-darwin
Date: Sun, 07 Sep 2025 14:41:00 +0000
Message-ID: <440957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440957
X-GitHub-Login: growler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After the recent [updates](https://github.com/NixOS/nixpkgs/commit/e9f18b5ec3cebaf337af36aacc652f23466a64c7) ttfautohints just hangs on build, effectively blocking a number of dependent packages.

### Steps to reproduce

Use the following shell.nix

```
let 
    pkgs = import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/0987f8f26d7b889e23a7c533ae6d998b27924899.tar.gz") {};
in pkgs.mkShell {
  buildInputs = [
    pkgs.ttfautohint
  ];
}
```

and run nix-shell

### Expected behaviour

a successfully built package

### Screenshots

_No response_

### Relevant log output

```console
this derivation will be built:
  /nix/store/acg54mk0k6lbpl924yjmrpjzbs3ljy8l-ttfautohint-1.8.4.drv
building '/nix/store/acg54mk0k6lbpl924yjmrpjzbs3ljy8l-ttfautohint-1.8.4.drv'...
Running phase: qtPreHook
Running phase: unpackPhase
unpacking source archive /nix/store/7yjbpc75sf8g8ka2m439cgpn20fkqawm-ttfautohint-1.8.4.tar.gz
source root is ttfautohint-1.8.4
setting SOURCE_DATE_EPOCH to timestamp 1628932264 of file "ttfautohint-1.8.4/VERSION.TXT"
Running phase: patchPhase
Running phase: autoreconfPhase
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force -I gnulib/m4 -I m4
...
```

### Additional context

Fails to build on hydra [as well](https://hydra.nixos.org/build/306684830)

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.1`
 - nixpkgs: `/nix/store/b0vlbbvnq40yca0r0dx39092inxzlp5i-source`

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/440957
