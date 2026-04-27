From: "AstroSnail" <AstroSnail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/getty: getty no longer shows /etc/issue
Date: Mon, 27 Apr 2026 15:00:05 +0000
Message-ID: <514060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514060
X-GitHub-Login: AstroSnail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When I boot into NixOS, after all the systemd boot messages, the getty login prompt appears, and (up until nixpkgs `pre982522.b12141ef619e`) above it is a message generated from `/etc/issue`. Since nixpkgs `pre985613.0726a0ecb6d4` this no longer appears, and also the login prompt is repeated several times.

### Steps to reproduce

- Put something interesting in `/etc/issue`. (in my case: `\e{lightgreen}<<< Welcome to \n.\O (\S \s \m \r) \l >>>\e{reset}`)
- Boot into NixOS without a graphical greeter, i.e. directly into a tty.

### Expected behaviour

The getty message appears above the login prompt (and there is only one login prompt).

### Screenshots

Generation of the last working configuration:
https://github.com/user-attachments/assets/668437e7-da31-42d6-8cae-5962929abdf1
Expected output:
https://github.com/user-attachments/assets/2964f0d1-8c21-48bf-baa4-90c9394ea51d
Current output:
https://github.com/user-attachments/assets/8979f247-6e8f-4e7a-aa7b-87f52663f518

### Relevant log output
```console

```
### Additional context

Might've been caused by systemd update? That's the only change to the getty module that happened in between the nixpkgs bumps.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.24, NixOS, 26.05 (Yarara), 26.05pre985613.0726a0ecb6d4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - channels(root): `"home-manager, nixos"`
 - channels(erry): `"home-manager"`
 - nixpkgs: `/nix/store/p6lqiyz07sm8qkxi2nwdfxwhb47i37ad-nixos/nixos`

### Notify maintainers

@RossComputerGuy module maintainer
@r-vdp systemd update committer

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
GitHub: https://github.com/NixOS/nixpkgs/issues/514060
