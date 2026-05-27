From: "jmbromley" <jmbromley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/modules.services/x11/window-managers/wmii: causes nixos-rebuild to fail
Date: Wed, 27 May 2026 23:28:01 +0000
Message-ID: <525065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525065
X-GitHub-Login: jmbromley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The version of nixpkgs currently in 25.11 has a deprecation that throws an error:  'wmii_hg' has been renamed to/replaced by 'wmii' in aliases.nix.

However the version of nixos/modules/services/x11/window-managers/wmii.nix currently in 25.11 directly references 'wmii_hg' itself, thus even if all references to 'wmii_hg' are replaced with references to 'wmii' in configuration.nix, nixos-rebuild will *still* fail on any configuration that tries to use wmii as the window manager.

This seems to be caused by out-of-sync backports:  the version of nixos/modules/services/x11/window-managers/wmii.nix in master no longer references 'wmii_hg' but it seems this change was not backported to 25.11 when the updated aliases.nix from nixpkgs was backported/pushed to the 25.11 channel.

### Steps to reproduce

Attempt nixos-rebuild with any configuration.nix that has services.xserver.windowManager.wmii-enable set to true while on the 25.11 channel.

### Expected behaviour

Rebuilding should not fail with an error when 'wmii_hg' is no longer referenced in configuration.nix (or alternatively 'wmii_hg' should continue to be allowed in 25.11 and this change held back until 26.05). 

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.6.94, NixOS, 24.11 (Vicuna), 24.11.719113.50ab793786d9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-25.11"`
 - channels(jmb): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers


@KoviRobi 
@thiagokokada 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/525065
