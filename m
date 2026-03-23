From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/matter-server: bluetooth commissioning not working due to dbus access issues
Date: Mon, 23 Mar 2026 16:28:58 +0000
Message-ID: <502703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502703
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Direct bluetooth device commissioning doesn't work because of dbus access problems with dynamic systemd user.
Possible because dynamic user doesn't match default dbus access rules.

Also see https://github.com/systemd/systemd/issues/9503

### Steps to reproduce

Set
```nix
services.matter-server.extraArgs = [ "--bluetooth-adapter=0" ];
```
Try to "Commission new Thread Device" on `:5580` webui.
Thread dataset id can be taken from `ot-ctl dataset active -x` if you're running otbr


### Expected behaviour

Node is commissioned

### Screenshots

_No response_

### Relevant log output

```console
(Dummy-6) CHIP_ERROR [chip.native.DL] FAIL: Get D-Bus system bus: The connection is closed
```

### Additional context

With
```nix
systemd.services.matter-server.serviceConfig.DynamicUser = lib.mkForce false;
```
it works, but maybe that's not the best fix
- should an explicit user be created
- should it only be opt-in for when you enable bluetooth?

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.47, NixOS, 25.11 (Xantusia), 25.11.7647.9fe1300f4360`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.05, unstable"`
 - nixpkgs: `/nix/store/4jnnysmn3mpb7ndi3i71zlc0qj73srkc-nixos-25.05/nixos`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/502703
