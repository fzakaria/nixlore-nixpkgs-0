From: "strangeglyph" <strangeglyph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nextcloud: secrets declared via services.nextcloud.secrets are overridden by setting defaults
Date: Thu, 05 Feb 2026 15:19:26 +0000
Message-ID: <487286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487286
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Nixos currently generates an override config for nextcloud that loads credentials declared via `services.nextcloud.secrets` first and then merges the general module settings `services.nextcloud.secrets` into them (https://github.com/NixOS/nixpkgs/blob/nixos-25.11/nixos/modules/services/web-apps/nextcloud.nix#L302). This causes secrets to be overwritten where the settings have default values.

### Steps to reproduce

1. Create a file `/tmp/mail_smtpname` containing `test@example.com`
2. Set `services.nextcloud.secrets.mail_smtpname = "/tmp/mail_smtpname";`
3. Run `occ config:system:get mail_smtpname`
4. Observe that the returned value is an empty string, not test@example.com

### Expected behaviour

Secrets should take precedence over plain-text settings

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata
```
> nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /root/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/root/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/root/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/root/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/hpy2frfbn8azc3819gy889pfxfblvicq-lix-2.94.0/share`
```
### Notify maintainers

@provokateurin @Ma27 @dotlambda @britter @bachp 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/487286
