From: "Blooym" <Blooym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/gnome: gnome-control-center cannot find gnome-control-center-print-renderer
Date: Fri, 29 May 2026 14:58:31 +0000
Message-ID: <525610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525610
X-GitHub-Login: Blooym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (26.05)

### Describe the bug

When opening the "about this system" page in GNOME, the GPU is always reported at "Unknown" instead of properly detecting due to a the gnome-control-center-print-renderer not being found at the correct path. It does look like the gnome service installs it, but that is located at `/nix/store/i8jl11gkchb6d7qhm5198gsz5wpg1gja-gnome-control-center-50.1/libexec/gnome-control-center-print-renderer
` instead of `/nix/store/xscfjagd406whggfhnbvallfxmd8kyvb-gmobile-0.7.0/libexec/gnome-control-center-print-renderer`.

### Steps to reproduce

Enable the gnome system service as standard, then run `gnome-control-center` and open the `About` tab.

### Expected behaviour

The GPU is reported correctly.

### Screenshots

https://github.com/user-attachments/assets/f9c9c71e-e513-41c9-a81f-a9f621f78178

### Relevant log output
```console
15:53:15.3606      cc-system-panel[ 7967]:   DEBUG: About to launch '/nix/store/xscfjagd406whggfhnbvallfxmd8kyvb-gmobile-0.7.0/libexec/gnome-control-center-print-renderer'
15:53:15.3606      cc-system-panel[ 7967]:   DEBUG: No additional environment variables
15:53:15.3649      cc-system-panel[ 7967]:   DEBUG: Failed to get GPU: Failed to execute child process “/nix/store/xscfjagd406whggfhnbvallfxmd8kyvb-gmobile-0.7.0/libexec/gnome-control-center-print-renderer” (No such file or directory)
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10-zen1, NixOS, 26.05 (Yarara), 26.05.20260528.ec942ba`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/lyna/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/lyna/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/lyna/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/lyna/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/6jw52bmf68qfpcyxhyh9gb1avir5x7s3-gnome-settings-daemon-50.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/hmqgwax4s290mg1mi1g9vbabyjckr0db-lix-2.94.2/share`
 - nixpkgs: `/nix/store/lff22h6g4kvy848a7z8prfb0cgmy2hgy-source`

### Notify maintainers

@NixOS/gnome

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
GitHub: https://github.com/NixOS/nixpkgs/issues/525610
