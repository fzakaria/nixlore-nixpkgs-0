From: "anarion80" <anarion80@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: goobook: fails to build due to unmet `simplejson<4.0.0` constraint (nixpkgs ships simplejson 4.1.1)
Date: Tue, 18 Aug 2026 14:55:17 +0000
Message-ID: <553958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553958
X-GitHub-Login: anarion80
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

goobook 3.5.2 fails to build on nixpkgs unstable. The package expression declares simplejson without a version pin, so   it inherits the current nixpkgs version (4.1.1), but the built wheel's metadata requires simplejson>=3.16.0,<4.0.0. nixpkgs' pythonRuntimeDepsCheckHook now enforces those metadata constraints against the build environment, so the build fails:

  │ - simplejson<4.0.0,>=3.16.0 not satisfied by version 4.1.1

The package itself was not changed recently - the breakage came from the simplejson 4.x bump in nixpkgs combined with the runtime-deps check. The upstream goobook constraint (<4.0.0) is presumably conservative; simplejson 4.x keeps a stable API, so this is likely just a stale pin in the nixpkgs expression.

### Steps to reproduce

1. Build goobook from nixos-unstable:
     │ $ nix build 'nixpkgs#goobook'

     Reproduced at nixos-unstable rev e5bdc4a41d4c072fe1e3787eaa0320a384741d44 (26.11.20260816); the same problem is
     present on current master (pkgs/by-name/go/goobook/package.nix is unchanged and simplejson is still 4.1.1).
  2. Observe the build failure (see log below).

### Expected behaviour

goobook should build successfully and run. Possible fixes: pin a compatible simplejson (3.x) for the package, relax the constraint via pythonRelaxDeps = [ "simplejson" ] (the package already uses this mechanism for google-api-python-client, pyxdg, and setuptools), or bump goobook if a newer release exists.

### Screenshots

n/a

### Relevant log output
```console
error: Cannot build '/nix/store/bj5f9cfczab3nh2zhifyi2fv8fh7g9pf-goobook-3.5.2.drv'.
        Reason: builder failed with exit code 1.
        Last 25 log lines:
        > Executing pythonRuntimeDepsCheck
        > Checking runtime dependencies for goobook-3.5.2-py3-none-any.whl
        >   - simplejson<4.0.0,>=3.16.0 not satisfied by version 4.1.1
        For full logs, run:
          nix log /nix/store/bj5f9cfczab3nh2zhifyi2fv8fh7g9pf-goobook-3.5.2.drv
```
### Additional context

 A local workaround that unblocks the build is an overlay with pythonRelaxDeps = [ "simplejson" ] (builds goobook against simplejson 4.1.1).
  • Related runtime issue in the same package (worth checking when fixing): goobook 3.5.2 imports pkg_resources (goobook/application.py), which setuptools ≥ 82 removed - so even after fixing the build, every invocation crashes with ModuleNotFoundError: No module named 'pkg_resources'. The package declares setuptools as a dependency, so this may need a pkg_resources shim, a patch, or an upstream version bump.
  • The nixpkgs goobook expression has maintainers = [ ]; (no maintainers to notify).

This issue was prepared by LLM.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 7.1.4, NixOS, 26.11 (Zokor), 26.11.20260816.e5bdc4a`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.34.8`
- nixpkgs: `/nix/store/ch2ccimw448szzgnlbzzmlf8jx62lw6z-nixos-25.05.802491.7c43f080a7f2/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/553958
