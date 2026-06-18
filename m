From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openapv: cache.nixos.org has hash mismatch for aarch64-linux
Date: Thu, 18 Jun 2026 16:48:35 +0000
Message-ID: <533028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533028
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When I try to install `openapv` (or anything that depends on it, e.g. any SDL app) for `aarch64-linux`, I get `error: hash mismatch importing path` when it tries to use the version from cache.nixos.org. Store path is `/nix/store/0mg3mag909yg8pk14cjsppxs2px7iqfv-openapv-0.2.1.2`.

### Steps to reproduce
```console
$ nix build --system aarch64-linux 'nixpkgs#openapv'
$ # OR
$ NIX_PATH='nixpkgs=https://github.com/NixOS/nixpkgs/archive/8b8e8bc1073c9dc84ad9ed6b2281f1892e0a1d79.tar.gz' nix-build '<nixpkgs>' --argstr system aarch64-linux -A openapv
$ # OR
$ nix-store --realise /nix/store/0mg3mag909yg8pk14cjsppxs2px7iqfv-openapv-0.2.1.2
```
### Expected behaviour

`openapv` should be successfully copied from the official cache.

### Screenshots

_No response_

### Relevant log output
```console
these 5 paths will be fetched (10.7 MiB download, 47.7 MiB unpacked):
  /nix/store/1bdzriipn18184zpwh2lfdabk2gqcgxn-glibc-2.42-61
  /nix/store/f04zlspmsqzyv15kcxbn6mx4wb71a0jm-libidn2-2.3.8
  /nix/store/xag03kgklavhhq66qnac59pqxpxvjqga-libunistring-1.4.2
  /nix/store/0mg3mag909yg8pk14cjsppxs2px7iqfv-openapv-0.2.1.2
  /nix/store/xzs7w65n77a94hmpwkfsnwqkj2k5akn4-xgcc-15.2.0-libgcc
copying path '/nix/store/xag03kgklavhhq66qnac59pqxpxvjqga-libunistring-1.4.2' from 'https://cache.nixos.org'...
copying path '/nix/store/xzs7w65n77a94hmpwkfsnwqkj2k5akn4-xgcc-15.2.0-libgcc' from 'https://cache.nixos.org'...
copying path '/nix/store/f04zlspmsqzyv15kcxbn6mx4wb71a0jm-libidn2-2.3.8' from 'https://cache.nixos.org'...
copying path '/nix/store/1bdzriipn18184zpwh2lfdabk2gqcgxn-glibc-2.42-61' from 'https://cache.nixos.org'...
copying path '/nix/store/0mg3mag909yg8pk14cjsppxs2px7iqfv-openapv-0.2.1.2' from 'https://cache.nixos.org'...
error: hash mismatch importing path '/nix/store/0mg3mag909yg8pk14cjsppxs2px7iqfv-openapv-0.2.1.2';
         specified: sha256:1gas028j4n2yial0csbcxzyfswwc8jb58is2x4mrblzx3zx5721y
         got:       sha256:1q42a29bjw701v658l1wppj4k8hgvv76b4xxj10dk7c2rzjxp4kw
error: path '/nix/store/0mg3mag909yg8pk14cjsppxs2px7iqfv-openapv-0.2.1.2' is required, but there is no substituter that can build it
```
### Additional context

This happens under GitHub Actions on an `aarch64-linux` runner (<https://github.com/Rhys-T/nur-packages/actions/runs/27746595459/job/82179328002#step:12:238>) as well as locally on my `x86_64-darwin` machine.

I don't know whether this is the correct place to report this or not. Couldn't find anywhere else that was obviously more appropriate. Let me know if you need me to repost it elsewhere.

### System metadata

This is the `nix-info` for my local machine. I can try and get it from the GitHub Actions setup too if you need it.

 - system: `"x86_64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/3vwqdnqp4gf5bn5dkrhf2difxb1d1plq-nixpkgs/nixpkgs`
   - Note: This is not the one I was using for testing this issue - haven't updated it that recently.

### Notify maintainers

`openapv`: @pyrox0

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
GitHub: https://github.com/NixOS/nixpkgs/issues/533028
