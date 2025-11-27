From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: spotify
Date: Thu, 27 Nov 2025 17:03:15 +0000
Message-ID: <465676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465676
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

On `aarch64-darwin`, without already having this package build cached in `/nix/store`:
```
NIXPKGS_ALLOW_UNFREE=1 nix-build -A spotify
```
### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

I searched "spotify" in the Hydra search bar and didn't see any aarch64-darwin search results.

### Relevant log output
```console
error: hash mismatch in fixed-output derivation '/nix/store/gn53a33ij7l8a90ff2iz36x3242vbqs5-SpotifyARM64.dmg.drv':
         specified: sha256-gEZxRBT7Jo2m6pirf+CreJiMeE2mhIkpe9Mv5t0RI58=
            got:    sha256-0gwoptqLBJBM0qJQ+dGAZdCD6WXzDJEs0BfOxz7f2nQ=
error: Cannot build '/nix/store/1v7yz1xmjpjp9i50sk5y4jwbp8k2gh72-spotify-1.2.75.510.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9irzaljfy1s3hkawaczg5q7hgjs7vb0k-spotify-1.2.75.510
```
### Additional context

See also #450516 and #442057.

Because I already have this package built and cached in `/nix/store` on my local machine, this build failure is actually from GitHub Actions, in which I installed Nix via [cachix/install-nix-action@v31](https://github.com/cachix/install-nix-action/tree/v31). Thus, `nix-shell -p nix-info` doesn't work since there is no `<nixpkgs>`, so I instead used the following command to get the **System metadata** below:
```sh
nix run nixpkgs/nixos-unstable#nix-info -- -m
```
### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.2`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - nixpkgs: `not found`

### Notify maintainers

@matteo-pacini @Enzime

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/465676
