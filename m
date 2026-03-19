From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: switch-to-configuration-ng: dry-activate no longer outputs service changes
Date: Thu, 19 Mar 2026 18:58:16 +0000
Message-ID: <501386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501386
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

dry-activate previously listed the systemctl changes it would make. No longer, which seems to make it not so useful. The terminal also seems to be somewhat corrupted, as there is excessive spacing and newlines are not being rendered.

### Steps to reproduce

`nixos-rebuild --flake .# --sudo dry-activate`

### Expected behaviour

To list systemd services being started/reloaded/restarted etc. as before.

### Screenshots

_No response_

### Relevant log output

```console
$ nixos-rebuild --flake .# --sudo dry-activate
Starting [systemd-run] /nix/store/xxxxx-nixos-system-26.05.20260318.b40629e/bin/switch-to-configuration dry-activate...
                                                                                                                                                       Started [systemd-run] /nix/store/xxxxx-nixos-system-26.05.20260318.b40629e/bin/switch-to-configuration dry-activate.
                                                                                                                                            Checking switch inhibitors... done
               Done. The new configuration is /nix/store/xxxxx-nixos-system-26.05.20260318.b40629e

$ nixos-rebuild --flake .# --sudo switch
building the system configuration...
Starting [systemd-run] /nix/store/xxxxx-nixos-system-26.05.20260318.b40629e/bin/switch-to-configuration test...
Started [systemd-run] /nix/store/xxxxx-nixos-system-26.05.20260318.b40629e/bin/switch-to-configuration test.
Checking switch inhibitors... done
switching to system configuration /nix/store/xxxxx-nixos-system-26.05.20260318.b40629e
activating the configuration...
setting up /etc...
reloading user units for user...
restarting sysinit-reactivation.target
reloading the following units: dbus.service
restarting the following units: polkit.service
Done. The new configuration is /nix/store/xxxxx-nixos-system-26.05.20260318.b40629e
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.15, NixOS, 26.05 (Yarara), 26.05.20260318.b40629e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`

### Notify maintainers

@jmbaur

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/501386
