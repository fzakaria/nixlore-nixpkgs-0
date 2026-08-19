From: "Eason20000" <Eason20000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cairo: x11Support is always enabled
Date: Wed, 19 Aug 2026 14:24:45 +0000
Message-ID: <554325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554325
X-GitHub-Login: Eason20000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

In `pkgs/by-name/ca/cairo/package.nix`, attribute `x11Support` is defined as follow:

```nix
  x11Support ? !stdenv.hostPlatform.isDarwin || true,
```

This makes its value always `true`.

I don't know whether it's possible to build `cairo` with `x11Support` on darwin. I was just trying to build gtk4 in pkgsCross.mingw-ucrt-x86_64 and found this.

### Steps to reproduce

1. Enter nixpkgs repository
2. Look at `pkgs/by-name/ca/cairo/package.nix`

### Expected behaviour

Maybe:

```nix
  x11Support ? stdenv.hostPlatform.isLinux,
```

Or:

```nix
  x11Support ? !stdenv.hostPlatform.isDarwin,
```

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.40, NixOS, 26.11 (Zokor), 26.11.20260730.1559d3d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/lj0fr41wwbrx2mwq2378jg8qrns7b93d-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/554325
