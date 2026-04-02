From: "vorburger" <vorburger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ssh-tpm-agent: Missing dependency on keyutils
Date: Thu, 02 Apr 2026 00:52:12 +0000
Message-ID: <505869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505869
X-GitHub-Login: vorburger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

[I was toying](https://github.com/vorburger/nixfiles/blob/develop/modules/services/_ssh-tpm-agent.nix) with getting `ssh-tpm-agent` working in a minimal NixOS installation on the Console ([docs](https://github.com/vorburger/nixfiles/blob/develop/docs/docs/reference/ssh-tpm-keygen.md
)), without any Wayland/X11 graphical environment. It works great (of course!) for SSH keys on the TPM without any PIN / passphrase.

I wouldn't fully get it to easily work cleanly for key with a passphrase (on the Console).

One of the reasons, among others, is what I believe to be a (small) "packaging bug":

When my `journalctl --user --unit ssh-tpm-agent` shows `failed getting pin for key:`,

looking at [this](https://github.com/Foxboron/ssh-tpm-agent/blob/a3cde87934ea75ebe721d20c4d6d4da9cec0a7e4/cmd/ssh-tpm-agent/main.go#L259), it seems to me that `ssh-tpm-agent` _"depends on"_ `keyctl` from `keyutils`.

While that doesn't solve all the problems to get key with a passphrase working on the Console, it's one pre-requisite.

In graphical environments I'm guessing `keyutils` is probably just _"always there anyway",_ so this problem doesn't show up there. 

I'll see if I can raise a PR for this.

### Steps to reproduce

Install `ssh-tpm-agent` on a Console-only NixOS and try to use a SSH key with a passphrase in a TPM.

### Expected behaviour

It should work.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.20, NixOS, 26.05 (Yarara), 26.05.20260327.832efc0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/cqzw8bdv3bjjrvhln6nhc5hk2y0sxqs8-source`
```

### Notify maintainers

@sgo @stigtsp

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
GitHub: https://github.com/NixOS/nixpkgs/issues/505869
