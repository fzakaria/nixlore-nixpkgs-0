From: "ohorsey" <ohorsey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tmux: newSession option spawns two sessions
Date: Wed, 15 Jul 2026 18:27:59 +0000
Message-ID: <542321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542321
X-GitHub-Login: ohorsey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The newSession = true; option in programs.tmux inserts
```
# Use -A to make new-session idempotent: attach if session "0" exists,
# otherwise create it. This prevents duplicate sessions when multiple
# configs (e.g., system and user) both enable newSession.
new-session -A -s 0
```
into ~/.config/tmux/tmux.conf.

That works when run directly from the terminal, i.e 'tmux new-session -A -s 0', but when inserted in the .conf it creates a race on starting the tmux server with 'tmux', spawns two sessions, 0 and 1, and attaches the user to session 1.

Option was modified in [b3b1a85370516b5cdf386a2f90a85f852e0ce3bb](https://github.com/NixOS/nixpkgs/commit/b3b1a85370516b5cdf386a2f90a85f852e0ce3bb).

### Steps to reproduce

set

programs.tmux = {
  enable = true;
  newSession = true;
};

rebuild and switch

run 'tmux' in your terminal.

### Expected behaviour

Tmux should launch, attaching me to session zero.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Confirmed on fedora and rhel as well that behaviour is reproduced with new-session -A -s 0 inserted into tmux.conf on non nixOs distros as well.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.36, NixOS, 26.11 (Zokor), 26.11.20260626.e73de5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/kfs4nfy1705ksbn0gv15ls921cc90h2z-source`

### Notify maintainers

@hxtmdev I'm submitting a pr as well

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
GitHub: https://github.com/NixOS/nixpkgs/issues/542321
