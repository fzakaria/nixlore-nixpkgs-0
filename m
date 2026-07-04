From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ace-of-penguins: help triggers segfault
Date: Sat, 04 Jul 2026 21:49:30 +0000
Message-ID: <538503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538503
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Running games in the ace-of-penguins package, then pressing `h` or `F1` -- which should launch the help menu -- instead triggers the game to crash with a segfault.

### Steps to reproduce

I've set up a minimal test image that demonstrates the problem on a clean virtual machine: https://github.com/me-and/nixos-minimal-vm/tree/ace-of-penguins

Assuming you have the appropriate experimental features enabled, you should be able to run `nix run github:me-and/nixos-minimal-vm/ace-of-penguins` to build and launch a virtual machine.  The machine has minimal configuration other than installing Plasma and ace-of-penguins.

1. Launch the VM with `nix run github:me-and/nixos-minimal-vm/ace-of-penguins`.
2. Click the launcher icon in the bottom left, then "System", then "Konsole" (so we can see stdout/stderr).
3. Type `spider` and press `Return`.
4. Click on the window that appears to clear the banner.
5. Optionally play some of the game, just to check it works...
6. Press `F1` or `h`, and see the game crashes with a segfault printed in the terminal window.

Alternatively, a quicker check that doesn't exclude environmental issues:

1. Run `nix shell --option experimental-features 'nix-command flakes' nixpkgs#ace-of-penguins --command spider`
2. Click on the window that appears to clear the banner.
3. Press `F1` or `h`, and see the game crashes with a segfault printed in the terminal window.

### Expected behaviour

The game shows some useful help text.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.36, NixOS, 26.11 (Zokor), 26.11.20260626.e73de5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/kfs4nfy1705ksbn0gv15ls921cc90h2z-source`

### Notify maintainers

No maintainers :(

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
GitHub: https://github.com/NixOS/nixpkgs/issues/538503
