From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/plasma6: some packages cannot be excluded using excludePackages
Date: Tue, 02 Jun 2026 12:24:32 +0000
Message-ID: <527116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527116
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Some packages added to `environment.systemPackages` by `services.desktopManager.plasma6.enable` cannot be excluded using `environment.plasma6.excludePackages`. This seems to be because they're (conditionally) added _after_ packages listed by `excludePackages` are removed.
Example of a package that can be removed: https://github.com/NixOS/nixpkgs/blob/02cdda9b25384f1b9ad35d0004939fc31fe545a2/nixos/modules/services/desktop-managers/plasma6.nix#L178-L182
Example of one that can't be, because it is added after the call to `removePackagesByName`: https://github.com/NixOS/nixpkgs/blob/02cdda9b25384f1b9ad35d0004939fc31fe545a2/nixos/modules/services/desktop-managers/plasma6.nix#L216
Now of course, it makes sense that you can't remove _every_ package, but most of these are not required and should be able to be excluded (e.g. in case of `skanpage` I might want to use a different program to access `sane` so I don't need `skanpage` taking up space), especially given they're only added conditionally anyway.

### Steps to reproduce

1. Have `services.desktopManager.plasma6.enable = true;` and e.g. `config.hardware.sane.enable = true;` in your config
2. Observe that `skanpage` is now installed
3. Add it to `environment.plasma6.excludePackages`
4. It's still installed, despite being excluded
6. Have `config.services.flatpak.enable || config.services.fwupd.enable` be true
7. `discover` is now installed
8. Add it to `environment.plasma6.excludePackages`.
9. It's no longer installed as expected

### Expected behaviour

`environment.plasma6.excludePackages` removes the listed packages

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10, NixOS, 26.05 (Yarara), 26.05.889.b51242d7d436`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/6p1fv0wbwxyc0zhikcim3p7yybf356cz-nixos-26.05/nixos`

### Notify maintainers

@NixOS/qt-kde 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/527116
