From: "erdosxx" <erdosxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bun: core dump for old CPUs
Date: Thu, 30 Oct 2025 04:42:05 +0000
Message-ID: <456902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456902
X-GitHub-Login: erdosxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The current bun package for Linux 64 architecture use Linux x64 binary as is defined in the following snippet.
```nix
  passthru = {
    sources = {
     ...
      "x86_64-linux" = fetchurl {
        url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-linux-x64.zip";
        hash = "sha256-QAgkyCv8wIVDZbytoRz1PXOE7LHiw9oOLAosalJ9Vik=";
      };
    };
``` 
 
This only support moderen CPUs and old CPUs has an issue to use.
To support old CPUs, url should be 
```nix
url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-linux-x64-baseline.zip";
```
Can you support both binaries especially for old CPUs?

### Steps to reproduce

$ nix run nixpkgs\#bun -- --help
zsh: illegal hardware instruction (core dumped)  nix run nixpkgs\#bun -- --help

### Expected behaviour

bun also need to works in old CPUs.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.55, NixOS, 25.11 (Xantusia), 25.11.20251028.7f2539c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/4k58m8bpyhndfbigy4fqjbapfqrhz7cl-source`

### Notify maintainers

@DAlperin
@jk
@thilobillerbeck
@cdmistman
@coffeeispower
@diogomdp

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
GitHub: https://github.com/NixOS/nixpkgs/issues/456902
