From: "fdnt7" <fdnt7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zed-editor: fails to build on Hydra, but does build locally
Date: Tue, 03 Mar 2026 23:35:26 +0000
Message-ID: <496384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496384
X-GitHub-Login: fdnt7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Package `zed-editor-0.225.12` is [failing to build on Hydra](https://hydra.nixos.org/build/323096988), so the built package is not cached in the binary cache. That being said, the local build is still successful after compilation.

### Steps to reproduce

1. Build `zed-editor-0.225.12` on `nixos-unstable` @ 8c809a146a14 with a `x86_64-linux` system. 
2. Observe that the built package is not cached, so it will be built locally (takes up to an hour or more, but it will be successful).

### Expected behaviour

The package should be cached, so the local build should use that cache and finish timely.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

`zed-editor` has a very large code base and takes 1-2 hours to build locally. A broken binary cache entry effectively makes the package unusable for most users who cannot afford that build time, making this worth tracking even if the Hydra failure is already known.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.5, NixOS, 26.05 (Yarara), 26.05.20260302.cf59864`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/s08d9f5avsqs69r1y2gyivxgfwv4a88c-source`

### Notify maintainers

@GaetanLepage @niklaskorz 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/496384
