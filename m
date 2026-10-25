From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/navidrome: Fails to start with no plugins enabled
Date: Sun, 25 Oct 2026 13:18:45 +0000
Message-ID: <578796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578796
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

A plain configuration with just `services.navidrome.enable = true;` will see the following failure on start:
```
Oct 25 13:06:33 nixos navidrome[662]: FATAL: creating directory: creating directory "/nix/store/4lcc6xw3b9cg405sa9blx02wd9db1cz2-navidrome-wrapped-0.64.2/share/plugins": mkdir /nix/store/4lcc6xw3b9cg405sa9blx02wd9db1cz2-navidrome-wrapped-0.64.2/share: read-only file system
```

### Steps to reproduce

```
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/3a32588c117116d2bf0edc33915981398fab2b00";
  outputs = {nixpkgs, ...}: {
    packages = (m: builtins.mapAttrs (_: m) nixpkgs.legacyPackages) (pkgs: {
      default = (m: (pkgs.nixos m).vm) ({modulesPath, ...}: {
        imports = ["${modulesPath}/virtualisation/qemu-vm.nix"];
        virtualisation.graphics = false;
        system.stateVersion = "26.11";
        services.getty.autologinUser = "root";
        services.navidrome.enable = true;
      });
    });
  };
}
```
(`nix run` the flake and then check `journalctl -u navidrome`.)

### Expected behaviour

.

### Screenshots

Service starts properly

### Relevant log output

```console

```

### Additional context

- Setting `services.navidrome.settings.Plugins.Enabled = false;` is a trivial workaround
- https://github.com/NixOS/nixpkgs/commit/efcf3c9c25be58745cfa98d4032048a9387c821c looks like a likely culprit

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.58, NixOS, 26.11 (Zokor), 26.11pre-git`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `not found`

### Notify maintainers

@RossSmyth 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [ ] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/578796
