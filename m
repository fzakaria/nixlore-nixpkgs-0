From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/lightdm: `users.conf` is created by module but not used
Date: Thu, 17 Sep 2026 03:34:04 +0000
Message-ID: <564091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564091
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The lightdm module creates `/etc/lightdm/users.conf`, which it fills with information from `services.displayManager.hiddenUsers`. However, the module also enables `services.accounts-daemon`, which means that lightdm never reads this file and always defers to AccountsService.

This file should not be created and `hiddenUsers` should be repurposed to work with `AccountsService` or documented not to work with lightdm.

### Steps to reproduce

1. Enable lightdm
2. Observe `/etc/lightdm/users.conf` existing

### Expected behaviour

The file should not exist and `services.displayManager.hiddenUsers` should be documented to not work with lightdm.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.5, NixOS, 26.11 (Zokor), 26.11.20260913.ef34387`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.2`
 - nixpkgs: `/nix/store/6lzk5svimswkcv7nwbz89330x0qc1kj0-source`

### Notify maintainers

No maintainers, and there aren't many people with recent commits.... @samunemeth?



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/564091
