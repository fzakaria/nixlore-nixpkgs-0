From: "LucasOe" <LucasOe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: proton-pass-cli: `Error: Error creating client features` when using gnome-keyring
Date: Fri, 06 Mar 2026 09:57:47 +0000
Message-ID: <497155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497155
X-GitHub-Login: LucasOe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Running `pass-cli login` on NixOS with `services.gnome.gnome-keyring.enable = true` results in the following error:

```
 > pass-cli login
Error: Error creating client features

Caused by:
    0: Failed to get encryption key for database
    1: Could not get local key from keyring
    2: Error accessing keyring: No matching entry found in secure storage
```

This problem has been mentioned in https://github.com/NixOS/nixpkgs/pull/470407#issuecomment-3660900997. In that discussion, switching the desktop environment to COSMIC resolved the problem. However, it would be preferable if `pass-cli` worked correctly without requiring a change of desktop environment.

### Steps to reproduce

1. Enable GNOME Keyring in the system configuration: `services.gnome.gnome-keyring.enable = true;`
2. Rebuild and log into a GNOME session
3. Run `proton-pass-cli` and attempt to log in: `pass-cli login`
4. Observe the error shown above

### Expected behaviour

`pass-cli login` should be able to create or access its key in the kernel keyring without permission errors.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.15, NixOS, 26.05 (Yarara), 26.05.20260304.80bdc1e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/4cbg4rsanwlrgpgrw1926lxhy1723k70-source`

### Notify maintainers

@delafthi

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
GitHub: https://github.com/NixOS/nixpkgs/issues/497155
