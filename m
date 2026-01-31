From: "XenGi" <XenGi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/kanboard: settings array is not applied
Date: Sat, 31 Jan 2026 13:12:00 +0000
Message-ID: <485617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485617
X-GitHub-Login: XenGi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The array in [services.kanboard.settings](https://search.nixos.org/options?channel=25.11&query=kanboard) ends up as Environment vars in the php-fpm config file like this:
```ini
env[DATA_DIR] = /var/lib/kanboard
env[DEBUG] = true
env[PLUGIN_INSTALLER] = true
```
Generated from this nix config:
```nix
services.kanboard.settings = {
  PLUGIN_INSTALLER = "true";
  DEBUG = "true";
};
```
This doesn't seem to have any effect on the kanboard installation. Debug mode is not enabled (I don't see any more messages in journald). The webUI still says that plugin installation is not enabled.

### Steps to reproduce

Set nix option `services.kanboard.settings.PLUGIN_INSTALLER = "true";` and visit the Kanboard webui Plugin directory to see if plugin installs are enabled.

### Expected behaviour

You should be able to install plugins.

### Screenshots

https://github.com/user-attachments/assets/276e228b-8844-4198-a7f4-4d508041e441

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.9, NixOS, 25.11 (Xantusia), 25.11.20260128.fa83fd8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/vl17kg85iryyjyf114vkqzskn7s9d5x5-source`

### Notify maintainers

@yzx9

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
GitHub: https://github.com/NixOS/nixpkgs/issues/485617
