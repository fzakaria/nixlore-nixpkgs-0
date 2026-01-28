From: "pacaroha" <pacaroha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fish: useOperatingSystemEtc doesn't make fish use operating system's /etc
Date: Wed, 28 Jan 2026 22:26:45 +0000
Message-ID: <484885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484885
X-GitHub-Login: pacaroha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

(I've put "unstable" as the branch, but this is still true on `master`.)

`useOperatingSystemEtc` is intended to make fish built via Nixpkgs' consult the usual configuration files in `/etc/fish`, which normally doesn't happen because Nixification means the package has its own little read-only prefix in the Nix store, including `/etc`. But as written, it only makes Nixpkgs-installed fish read *one* of those configuration files— `/etc/fish/config.fish`. It should also read:

- `/etc/fish/completions/*`
- `/etc/fish/functions/*`
- `/etc/fish/conf.d/*`

We already have the kind of code we need for this in the preinit environment setup stage that is present for NixOS; we just have to set `__extra_completionsdir`, `__extra_functionsdir`, and `__extra_confdir` appropriately. We should add a couple of paths there if `useOperatingSystemEtc` is set so that it functions as intended.

### Steps to reproduce

Use Nix to install `fish` on a system that doesn't have it, `sudo mkdir -p /etc/fish/conf.d`, and create a file there. It's never sourced.

### Expected behaviour

`useOperatingSystemEtc` should make Fish use the operating system's `/etc`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.11.3) 2.31.2`
 - nixpkgs: `/nix/store/5psdknhwl6mrm3nj3szy33kr57rricff-source`



### Notify maintainers

I intend to fix this myself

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
GitHub: https://github.com/NixOS/nixpkgs/issues/484885
