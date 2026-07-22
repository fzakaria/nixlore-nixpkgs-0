From: "TheGlitch76" <TheGlitch76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacsPackages.evil-ghostel: goes out of sync with ghostel
Date: Wed, 22 Jul 2026 23:17:03 +0000
Message-ID: <544713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544713
X-GitHub-Login: TheGlitch76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Since nixpkgs provides a version of ghostel different than what's on MELPA, it needs to manually keep evil-ghostel in sync as well, or evil-ghostel will randomly break as ghostel updates (or vice versa)

### Steps to reproduce

Install ghostel, evil, and evil-ghostel, from nixpkgs. `M-x ghostel` and then `M-x evil-ghostel-mode`. Observe that `evil-ghostel` tries to call nonexistent functions, breaking the terminal functionality.

### Expected behaviour

I have fixed this in my own config with a snippet like the following:
```nix
evil-ghostel.overrideAttrs (prev: {
  version = ghostel.version;
  src = ghostel.src;
})
```
which works because the [recipe](https://github.com/melpa/melpa/blob/master/recipes/evil-ghostel) for evil-ghostel pulls from the same github repository as ghostel. I have no idea if this solution is idiomatic or correct, but something like it could probably go into `melpa-packages.nix`

### Screenshots

_No response_

### Relevant log output
```console
Error muted by safe_call: (ghostel--window-buffer-change #<window 3 on *ghostel*>) signaled (void-function ghostel-alt-screen-p)
Error muted by safe_call: (ghostel--adjust-size #<window 3 on *ghostel*>) signaled (void-function ghostel-alt-screen-p)
Error running timer ‘ghostel--redraw-now’: (void-function ghostel-alt-screen-p)

(...)
```
### Additional context

_No response_

### System metadata

- system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/q1xsswrh8rfy39561x8hc3anfrbxzwvl-source`

### Notify maintainers

@Vonfry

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
GitHub: https://github.com/NixOS/nixpkgs/issues/544713
