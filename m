From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/polkit: systemd-homed user session is not recognized
Date: Mon, 09 Feb 2026 17:56:36 +0000
Message-ID: <488811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488811
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

NixOS unstable (26.05)

### Describe the bug

When logging in using a systemd-homed user, polkit does not consider the user to be a part of a user session for purposes of the polkit-127 auth_keep session tracking. This means `run0 ls` will prompt for authentication on each use in the same terminal session.

However, logging in as a `users.users.<username>` user works, and polkit correctly tracks the user session. Running `run0 ls` prompts for a password the first time, and successive calls do not result in a prompt.

Related issue: when logging in on a non-graphical tty (ex. tty3) as a homed user, the polkit authentication prompt does not ask to login as the homed user. Instead it asks the homed user to login as the non-homed admin user. This makes me believe that polkit is not recognizing the user session of the homed-user.

### Steps to reproduce
```nix
services.homed.enable = true;
services.userdb.enable = true;
services.displayManager.gdm.enable = true;
services.displayManager.gnome.enable = true;
```
Login as a homed user in gdm (creation of a homed user is not listed here, follow the docs).

Open a terminal and enter a command that prompts polkit (ex. `run0`).
After authenticating, run the same command again from the same terminal. It will prompt again.

### Expected behaviour

Polkit should remember auth_keep authentications for systemd-homed users

### Screenshots

_No response_

### Relevant log output
```console
$ loginctl 
SESSION   UID USER SEAT  LEADER CLASS   TTY  IDLE SINCE
      2 60188 skye seat0 2763   user    tty2 no   -    
      3 60188 skye -     2800   manager -    no   -    
$ # skye is my homed user
$ run0 ls
<polkit GUI prompt>
$ run0 ls
<polkit GUI prompt>
```
### Additional context

The auth_keep feature was implemented in Polkit 127 in [this PR](https://github.com/polkit-org/polkit/pull/533)

I believe there is an issue with the polkit module's integration (or lack thereof) with userdb, though I don't know of a way to test this theory.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.9, NixOS, 26.05 (Yarara), 26.05.20260208.d6c7193`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/gnf2ayqhb31qvgh1s9mg3aqaj9378cg7-source`

### Notify maintainers

@jtojnar

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/488811
