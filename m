From: "korrat" <korrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: geeqie
Date: Wed, 30 Jul 2025 14:06:31 +0000
Message-ID: <429614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429614
X-GitHub-Login: korrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

```console
nix build --no-link --print-out-paths nixpkgs#geeqie
```

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/303800435

### Relevant log output

```console
error: Package ‘libsoup-2.74.3’ in /nix/store/fy1zkcaf993w05ylfqx93b27am49i27b-source/pkgs/development/libraries/libsoup/default.nix:134 is marked as insecure, refusing to evaluate.
```

### Additional context

`libsoup 2` has been marked vulnerable in #427813. An earlier PR, #399078, mentioned upgrading `libchamplain` to `libsoup 3`, but has been closed as that apparently already existed.
`geeqie` still tries to build the `libsoup 2` version of `libchamplain` it seems.

### System metadata

```console
> nix run nixpkgs#nix-info -- -m              
- system: `"x86_64-linux"`
- host os: `Linux 6.15.7, NixOS, 25.11 (Xantusia), 25.11pre-git`
- multi-user?: `no`
- sandbox: `yes`
- version: `nix-env (Nix) 2.28.4`
- nixpkgs: `not found`
```

### Notify maintainers

@pSub @markus1189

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
GitHub: https://github.com/NixOS/nixpkgs/issues/429614
