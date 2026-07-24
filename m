From: "wariuccio" <wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rtk
Date: Fri, 24 Jul 2026 12:47:15 +0000
Message-ID: <545229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545229
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix build . -A rtk` on a recent nixpkgs unstable checkout

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/338815106/log

### Relevant log output

```console
error: constant `FILTERS_TOML` is never used
 --> src/core/constants.rs:4:11
  |
4 | pub const FILTERS_TOML: &str = "filters.toml";
  |           ^^^^^^^^^^^^
  |
  = note: `-D dead-code` implied by `-D warnings`
  = help: to override `-D warnings` add `#[expect(dead_code)]` or `#[allow(dead_code)]`

error: associated function `load` is never used
   --> src/core/toml_filter.rs:188:8
    |
185 | impl TomlFilterRegistry {
    | ----------------------- associated function in this implementation
...
188 |     fn load() -> Self {
    |        ^^^^

error: could not compile `rtk` (bin "rtk" test) due to 2 previous errors
```

### Additional context

Upstream is looking into this in https://github.com/rtk-ai/rtk/issues/3053

We could annotate the dead code/remote it fairly easily with a patch in nixpkgs

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.36, NixOS, 26.11 (Zokor), 26.11.20260723.e2587ca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/mario/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/mario/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/mario/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/mario/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/apcghgg26izq1rgprpvx4x1n6bh7b6bv-lix-2.95.2/share`
 - nixpkgs: `/nix/store/llgwlxshmy0ifvxh7f8wq53vk5x7vd13-source`



### Notify maintainers

@GaetanLepage
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/545229
