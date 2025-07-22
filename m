From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/installation-cd: Very slow boot device causes some weird problems
Date: Tue, 22 Jul 2025 16:38:39 +0000
Message-ID: <427503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427503
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

On a "slow" (about 2Mibps) "CD" (samba share connected using IPMI), a number of issues occur:

1. There were some weird errors about `/root` failing to mount
2. `systemd-modules-load` times out
3. `systemd-udevd` times out
4. A number of other services were very close to timing out
5. A "Login timed out after 60 seconds" message is displayed in a loop about 6 times before it actually logs you in, which is a great way to freak out someone that has been waiting for the liveusb to boot for over 50 minutes 🫠

### Steps to reproduce

You can probably replicate something similar with a custom USB/IP client

### Expected behaviour

The services don't time out, and neither do the logins

### Screenshots

https://github.com/user-attachments/assets/0638b5f3-89d7-4444-91d9-9331af0ebeb6

https://github.com/user-attachments/assets/76062dfb-a477-4fa4-9a9e-96183af77784

### Relevant log output
```console

```
### Additional context

This is a pretty silly bug report as I imagine I'm in a group of $n\approx 1$, but these do represent actual bugs that could theoretically be encountered by other people.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.12.39, NixOS, 25.05 (Warbler), 25.05.806796.92c2e04a4755`
- multi user?: `yes`
- version: `nix-env (nix) 2.28.4`
- channels(root): `"nixos-25.05.806796.92c2e04a4755"`
- nixpkgs: `/nix/store/wi2x24<I'm not writing the rest of the hash character by character>fs1v-nixos-25.05.806796.92c2e04a4755/nixos`

### Notify maintainers

CC last toucher, @SuperSandro2000

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/427503
