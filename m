From: "alan-strohm" <alan-strohm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nginx.tailscaleAuth: expectedTailnet is broken
Date: Sun, 19 Apr 2026 00:30:25 +0000
Message-ID: <511273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511273
X-GitHub-Login: alan-strohm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The Expected-Tailnet header is being set on the main request.  In order to work, it needs to get set on the subrequest to /auth where it can be checked by services.tailscaleAuth.

### Steps to reproduce

Set `expectedTailnet` to a "bogus" tailnet

### Expected behaviour

Requests should 403 and `sudo journalctl -xeu tailscale-nginx-auth.service` should report:
```
user is part of tailnet <real>, wanted: bogus
```
Actual: the option has no effect.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

The fix is pretty easy.  I'd be happy to submit a PR.  But fixing it will mean that anyone currently setting the option to an incorrect value will suddenly start getting 403s.  Does that mean we should deprecate the option and switch to new one?  Is there a way to warn folks?

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.17.13-2-pve, NixOS, 25.11 (Xantusia), 25.11.20260324.1073dad`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/gc7wpaq7rr0lmmd8mnw7faljv932679j-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/511273
