From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prefetch-npm-deps: fails with `file:` dependencies
Date: Mon, 26 Jan 2026 16:28:31 +0000
Message-ID: <484067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484067
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When using `prefetch-pnpm-deps` (and by consequence `buildNpmPackage`) with a `package-lock.json` that contains vendored `file:` dependencies, an error is thrown, even if the tarball is accessible:

```
Error: couldn't fetch node_modules/embedpdf-snippet at file:///vendor/embedpdf/embedpdf-snippet-1.5.0.tgz: invalid format
```

This happens when trying to [package](https://github.com/NixOS/nixpkgs/pull/454213#issuecomment-3707852230) a [recent version of bentopdf](https://github.com/alam00000/bentopdf/blob/v1.16.1/package-lock.json).

### Steps to reproduce

```sh
git clone https://github.com/alam00000/bentopdf
cd bentopdf
git checkout v1.16.1
nix run nixpkgs#prefetch-npm-deps -- ./package-lock.json
```

### Expected behaviour

prefetch-npm-deps should be able to find `file:` dependencies (relative to the `package-lock.json`'s directory?)

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

System metadata below is from my system, but I tried this with nixpkgs `master` branch commit 674ffd9136eafefc124468ad19b65fe2fa4d7958 as well.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.65, NixOS, 25.11 (Xantusia), 25.11.20260122.078d69f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/ws6jqxhhvy2nzjqmp7h8a1546ygrsfk6-source`

### Notify maintainers

@winterqt

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/484067
