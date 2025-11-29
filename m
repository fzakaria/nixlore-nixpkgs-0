From: "jakobkukla" <jakobkukla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnumake: doesn't install `gmake` symlink
Date: Sat, 29 Nov 2025 21:36:18 +0000
Message-ID: <466390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466390
X-GitHub-Login: jakobkukla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`gnumake` only installs as `make` not `gmake`. Some build systems like CMake will prefer `gmake` over `make` if found. Not sure if this can be considered a bug but I have run in the following situation:

On a system with `gnumake` installed system-wide as `gmake`, when opening a nix development shell with `cmake` and `make`, running `cmake -S . -B build` will configure the system-wide `gmake` instead of the nix-shipped `make`. 

Could we consider adding `gmake` to `PATH` as well?

### Steps to reproduce

Run `nix shell nixpkgs#gnumake`. `gmake` is not in `PATH`.

### Expected behaviour

`gmake` should be in `PATH`?

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata


### Notify maintainers

@emilazy I tagged you, since you were the last person touching the package and there are no maintainers listed unfortunately.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/466390
