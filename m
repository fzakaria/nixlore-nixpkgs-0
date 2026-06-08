From: "hbakardzhiev" <hbakardzhiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/modules/services/web-apps/websurfx.nix: error converting Lua nil to u8 (expected number or string coercible to number)
Date: Mon, 08 Jun 2026 19:35:41 +0000
Message-ID: <529636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529636
X-GitHub-Login: hbakardzhiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

It seems that websurfx cannot convert certain datatype correctly and the service cannot boot.

### Steps to reproduce

sudo nixos-rebuild switch
when the following service is enabled:
```nix
  services.websurfx = {
    enable = true;
  };
```
### Expected behaviour

I am expecting that it doesn't fail.

### Screenshots

https://github.com/user-attachments/assets/150f2b65-b22c-4ac4-a007-7dbfe29c8cce

### Relevant log output
```console
Jun 08 20:27:32 bob systemd[1]: Started Websurfx, a metasearch engine.
Jun 08 20:27:32 bob websurfx[9347]: Error: Custom { kind: Other, error: "error converting Lua nil to u8 (expected number or string coercible to number)" }
Jun 08 20:27:32 bob systemd[1]: websurfx.service: Main process exited, code=exited, status=1/FAILURE
Jun 08 20:27:32 bob systemd[1]: websurfx.service: Failed with result 'exit-code'.
```
### Additional context

_No response_

### System metadata
```
[alice@bob:/etc/nixos]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (16.4 KiB download, 59.9 KiB unpacked):
  /nix/store/jci7gw90lh2vdjaxkb6pzf9xp4v08wzs-stdenv-linux
copying path '/nix/store/jci7gw90lh2vdjaxkb6pzf9xp4v08wzs-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.34, NixOS, 26.05 (Yarara), 26.05.20260606.9b69646`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/czgkz14jgyp1inif7gv3jf2rr0znmh3k-source`
```
### Notify maintainers

@theobori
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
GitHub: https://github.com/NixOS/nixpkgs/issues/529636
