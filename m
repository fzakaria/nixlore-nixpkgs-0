From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ntpd-rs
Date: Sat, 07 Mar 2026 20:15:15 +0000
Message-ID: <497682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497682
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

* `nix build nixpkgs#ntpd-rs`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/323190249

### Relevant log output
```console
Running phase: checkPhase
Executing cargoCheckHook
<snip>
test result: FAILED. 229 passed; 12 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.24s
```
### Additional context

ntpd-rs tests are failing because the included testing certificates have expired. There is an [unreleased upstream commit](https://github.com/pendulum-project/ntpd-rs/commit/1df0cc959248612faf705f2fd69f53057fd0372e) which fixes the issue (by updating the certificates used for the tests). I'm happy to open a PR adding this patch unless there's another way the maintainers would prefer to address the issue until the next release.

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.47, NixOS, 25.11 (Xantusia), 25.11.6561.1267bb4920d0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: aarch64-linux
Additional system types:
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/gmacon/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/gmacon/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/gmacon/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/gmacon/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/b9zqn4l7qhhlhb0fyvdkjzykwqswyvqb-lix-2.93.3/share`
 - channels(root): `"nixos-24.05.1358.47b604b07d1e"`
 - nixpkgs: `/nix/store/7lb5sif83z65lvk27ch2y77irn2a5d94-source`

### Notify maintainers

@fpletz @getchoo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/497682
