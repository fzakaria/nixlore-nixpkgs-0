From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wasmtime: binary missing from PATH
Date: Tue, 07 Oct 2025 20:17:37 +0000
Message-ID: <449638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449638
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

See https://github.com/NixOS/nixpkgs/pull/438391#issuecomment-3378550849: `wasmtime` no longer appears on the `PATH` for `nix-shell` or `nix develop`.

### Steps to reproduce

You can test this by making a flake and putting `wasmtime` in the dev shell, or more simply by just running the following command in the Nixpkgs repo:

```sh
nix-shell --pure -I nixpkgs=$PWD -p wasmtime --run "wasmtime --version"
```

As of 3f405f03201c64c206cb309d3b8d45420d9f74bc and later, that command fails and prints `wasmtime: command not found`, whereas on its parent commits 4a9c6a985644058f4e5789205e73f26e268bf3df and 6c867d22dee9c36a93a1874697da46702fc99059, it succeeds and prints `wasmtime 33.0.0`.

### Expected behaviour

Wasmtime should be on the PATH when included in `nix-shell` or `nix develop`.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

The system metadata I've pasted here is for my MacBook, but it's the same on my NixOS machine.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.0.0, macOS 26.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.11.2) 2.31.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/ybmnblw90230yl4p0l18ghwx9ry597bz-source`

### Notify maintainers

@ereslibre @matthewbauer @nekowinston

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
GitHub: https://github.com/NixOS/nixpkgs/issues/449638
