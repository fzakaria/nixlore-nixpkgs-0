From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/etc: switching configuration with `etc.overlay` breaks cwd
Date: Wed, 07 Jan 2026 04:49:42 +0000
Message-ID: <477628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477628
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When the current working directory is in `/etc` and you switch to a new configuration that remounts `/etc` (with `etc.overlay`), some applications break because `getcwd` returns an error.

### Steps to reproduce

1. `cd` somewhere in `/etc`
2. `nixos-rebuild test` to a config that changes `/etc` so it remounts
3. `python -c 'import os; print(os.getcwd())'`

For a real application that breaks, try `jj`.

### Expected behaviour

Switching configuration should not break an open directory that is present in both the old and new `/etc`.

### Screenshots

_No response_

### Relevant log output
```console
[nix-shell:/etc/nixos]$ pwd
/etc/nixos

[nix-shell:/etc/nixos]$ echo $PWD
/etc/nixos

[nix-shell:/etc/nixos]$ python -c 'import os; print(os.getcwd())'
/etc/nixos

[nix-shell:/etc/nixos]$ nixos-rebuild test --sudo
building the system configuration...
activating the configuration...
remounting /etc...
Moving mount
Mounting beneath top mount
Attaching mount /run/nixos-etc.kQvjgZCHpo -> /etc
Moving single attached mount
reloading user units for majiirpaktu...
restarting sysinit-reactivation.target
the following new units were started: run-keys.mount, run-nixos\x2detc\x2dmetadata.r6kDbokHLZ.mount, sysinit-reactivation.target, systemd-tmpfiles-resetup.service
Done. The new configuration is /nix/store/xy39zvnc2kzif9q2955fvhzbcx79jny2-nixos-system-server-25.11.20251223.76701a1

[nix-shell:/etc/nixos]$ pwd
/etc/nixos

[nix-shell:/etc/nixos]$ echo $PWD
/etc/nixos

[nix-shell:/etc/nixos]$ python -c 'import os; print(os.getcwd())'
Traceback (most recent call last):
  File "<string>", line 1, in <module>
    import os; print(os.getcwd())
                     ~~~~~~~~~^^
FileNotFoundError: [Errno 2] No such file or directory

[nix-shell:/etc/nixos]$ cd /etc/nixos

[nix-shell:/etc/nixos]$ python -c 'import os; print(os.getcwd())'
/etc/nixos

[nix-shell:/etc/nixos]$ jj
Error: Could not determine current directory
Hint: Did you update to a commit where the directory doesn't exist or can't be accessed?
```
### Additional context

Since we put the config in `/etc/nixos` by default, it's probably not uncommon that a user would hit this situation.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.11 (Xantusia), 25.11.20251223.76701a1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`

### Notify maintainers

@nikstur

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
GitHub: https://github.com/NixOS/nixpkgs/issues/477628
