From: "Crocmagnon" <Crocmagnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/paperless: fails to install granian on nixos-25.11 (fixed in release-25.11)
Date: Sat, 20 Dec 2025 19:29:12 +0000
Message-ID: <472792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472792
X-GitHub-Login: Crocmagnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Same as #471641, the granian package fails to install due to expired certificates ; which prevents the installation of paperless.
A fix (#471477) has been merged and ported to `release-25.11` (#471742) but not `nixos-25.11`.

### Steps to reproduce

in flake.nix: `nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";`
in configuration.nix: `services.paperless.enable = true;`
then `nixos-rebuild switch`

### Expected behaviour

Service is installed and started

### Screenshots

_No response_

### Relevant log output

See #471641

### Additional context

_No response_

### System metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.1, NixOS, 25.11 (Xantusia), 25.11.20251215.c6f52eb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/h804a5w2y4cqmzkrcgp37m8804ialqi4-source`
```

### Notify maintainers

@leona
@SuperSandro2000
@erikarvstedt
@atemu
@theuni

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [ ] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/472792
