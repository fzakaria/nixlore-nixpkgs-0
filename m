From: "justDeeevin" <justDeeevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/wayland: swaylock pam service added when any wayland session's module is enabled
Date: Fri, 04 Dec 2026 21:47:00 +0000
Message-ID: <597679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597679
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

When any wayland session's module is enabled, a pam service for swaylock is added.

### Steps to reproduce

Enable any wayland session's module (e.g. `programs.niri.enable = true`).

### Expected behaviour

Enabling a wayland session's module should only set options necessary for the session's use.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

It should go without saying that there should only be an enabled swaylock pam service if it's needed. None of the wayland sessions' modules themselves add a pam module, since other compositor-specific lockscreens have their own modules.

The original bad commit is c7bd528. It seems this sway-specific config was mistakenly treated as common across sessions.

Fixing this bug would break any configs that currently rely on this behavior. However, the impact depends on how the bug is fixed. For rough estimates, I used github search. As a baseline, I got 12.1k results for the query `path:*.nix swaylock` (representing all swaylock users)
- The minimal fix is to just remove the offending line. This would require all users of swaylock to manually add the pam service. I got 3.7k results for the query `path:*.nix security pam services swaylock` (representing users that manually add a swaylock pam service), which means roughly 69% of swaylock users' configs would break this way.
- It might be preferable to revert back to the behavior from before the offending commit, which would have the sway module add the pam service when enabled. I got 7k results for the query `(path:*.nix swaylock) AND NOT (programs.sway "enable = true") AND NOT (security pam services swaylock)` (representing non-sway swaylock users that don't manually add the pam service), which means roughly 58% of swaylock users' configs would break this way.

This data makes the second option seem preferable. One important caveat is that it would break the norm of other wayland session modules, which may be undesirable.

I figure the chosen solution should be up to the maintainers, but I would be happy to submit a PR when a decision is reached.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.6-zen1, NixOS, 26.11 (Zokor), 26.11.20261202.ddb397f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/20f0xzpzcavf2jd768lkr8w958c1bykc-source`

### Notify maintainers

No one module is the problem here. I think these maintainers are most relevant.

@sotormd: sway module
@GaetanLepage: author of the original bad commit

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/597679
