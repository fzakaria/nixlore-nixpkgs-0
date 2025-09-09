From: "Lokito23" <Lokito23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/safeeyes: Fails on start, and refuses to restart
Date: Tue, 09 Sep 2025 19:18:12 +0000
Message-ID: <441562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441562
X-GitHub-Login: Lokito23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When `safeeyes.service` attempts to start upon login, it fails to load.

It also throws an error that a `NoneType` object doesn't have the attribute of `needs_retry`.

### Steps to reproduce

1. Enable the `services.safeeyes` module
2. Logout
3. Login
4. Safeeyes crashed upon login

### Expected behaviour

Safeeyes should be able to load

### Screenshots

_No response_

### Relevant log output

```console
safeeyes[4181]:            ~~~~~~~~~~~~~~~^^^^^^^^^
safeeyes[4181]:   File "/nix/store/byrdx2ni3bcixckqycx0pr2qdvmzlfw9-python3.13-xlib-0.33/li>
safeeyes[4181]:     raise error.DisplayNameError(display)
safeeyes[4181]: Xlib.error.DisplayNameError: Bad display name ""
safeeyes[4181]: Traceback (most recent call last):
safeeyes[4181]:   File "/nix/store/p415darm5y4lkvpll8xw81cbm5br245a-safeeyes-2.2.3/lib/pyth>
safeeyes[4181]:     if self.plugins_manager.needs_retry():
safeeyes[4181]:        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
safeeyes[4181]: AttributeError: 'NoneType' object has no attribute 'needs_retry'
systemd[3461]: safeeyes.service: Consumed 730ms CPU time, 87M memory peak.
```

### Additional context

This system is running KDE Plasma, on the Wayland version.

I've tried with the Home Manager version of this module and it also fails.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.1, NixOS, 25.11 (Xantusia), 25.11.20250819.2007595`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/pxnx7dbr0pz3qpgw2r315wdbb00afdw7-source`

### Notify maintainers

Unmaintained.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/441562
