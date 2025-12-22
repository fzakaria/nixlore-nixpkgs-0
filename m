From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `sequoia-chameleon-gnupg`: missing dependencies for `gpg-sq`
Date: Mon, 22 Dec 2025 19:06:41 +0000
Message-ID: <473387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473387
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`sequoia-chameleon-gnupg`'s `gpg-sq` requires `gpg-agent` and `gpgconf` as dependencies but they aren't configured as such in [the `sequoia-chameleon-gnupg` package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix)

Also see https://gitlab.com/sequoia-pgp/sequoia-chameleon-gnupg#gpg-sq for details

### Steps to reproduce

1. `nix-shell --pure -p sequoia-chameleon-gnupg`
2. `gpg-sq --symmetric "this is a test string"`

**Output**: `gpg: this is a test string: encryption failed: gpgconf is not installed`

### Expected behaviour

a working `gpg-sq` with dependencies resolved

### Screenshots

_No response_

### Relevant log output

```console
gpg: this is a test string: encryption failed: gpgconf is not installed
```

### Additional context

- https://gitlab.com/sequoia-pgp/sequoia-chameleon-gnupg#gpg-sq
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.18.1, NixOS, 25.11 (Xantusia), 25.11.20251213.28bb483` _(**note**: also happening in unstable)_
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Determinate Nix 3.14.0) 2.32.4`
- channels(root): `""`
- nixpkgs: `/nix/store/sxx303my1hxx6zrbcrpwgjgvp9n1gd8v-source`

### Notify maintainers

@NickCao

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/473387
