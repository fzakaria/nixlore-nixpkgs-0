From: "ntninja" <ntninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: radicale: Should be packaged as Python library, rather than application, to allow adding plugins
Date: Tue, 12 Aug 2025 08:52:15 +0000
Message-ID: <433040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433040
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Currently, adding plugins to Radicale requires something like this:
```nix
services.radicale = {
    package = pkgs.radicale.overrideDerivation(prev: {
        propagatedBuildInputs = prev.propagatedBuildInputs ++ [
            pkgs.python3Packages.<PKGNAME>
        ];
    });
};
```
This is not very clean and means that Radicale will be rebuild for every plugin changes although plugins are runtime-only additions.

### Steps to reproduce

See above – for a packages example plugin see:
https://gitlab.com/ntninja/modoboa-nixos/-/blob/main/overlay/python-pkgs/radicale-modoboa-auth-oauth2/default.nix

### Expected behaviour

It should be a Python package (in addition to application), so that you can build your own Python environment also containing runtime plugins

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.82, NixOS, 25.05 (Warbler), 25.05.808020.c5f08b62ed75`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05, nixos-unstable"`
 - nixpkgs: `/nix/store/i3lripzw77x80yrbmdcf22sdfn13jfn1-nixos-25.05/nixos`

### Notify maintainers

@dotlambda @erictapen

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
GitHub: https://github.com/NixOS/nixpkgs/issues/433040
