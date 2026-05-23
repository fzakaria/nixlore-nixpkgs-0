From: "Aracnoss" <Aracnoss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/netbird: Default Netbird connection remains even when specifying your own clients
Date: Sat, 23 May 2026 14:42:15 +0000
Message-ID: <523384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523384
X-GitHub-Login: Aracnoss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Per the above, when enabling netbird, even when you define your own clients.<name> entries, the module still creates a daemon to connect to the default netbird cloud management.

I'm not sure if this should just be its own flag to enable/disable, or dependant on clients being entered, but it's not really ideal to have an unexpected service daemon for running in the background.

### Steps to reproduce

1. Configure `services.netbird` something like:
```
enable = true;
clients.<name> = {
  autoStart = true;
  environment = {
    NB_MANAGEMENT_URL = <URL>;
    NB_ADMIN_URL = <URL>;
  };
  login = {
    enable = true;
    setupKeyFile = <PATH>;
  };
  port = <PORT>;
  ui.enable = true;
};
```
2. See that your explicit client and a netbird-cloud client will be created separately.

### Expected behaviour

https://github.com/user-attachments/assets/2c7f68f3-269f-434d-afa7-cc774ef0118c
(Top entry is my explicit client, bottom entry is the default cloud client)

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/gvq9hvvnmkvrk27mba0jjjppj068z55x-stdenv-linux
copying path '/nix/store/gvq9hvvnmkvrk27mba0jjjppj068z55x-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.12-xanmod1, NixOS, 26.05 (Yarara), 26.05.20260418.b12141e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/michael/.config/nix/nix.conf:/nix/store/abwajg6cc2ah0xra9226srf099wpp5ip-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/michael/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/michael/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/michael/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/michael/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ny3vrkr5f85mbjsnj7i6r30n0prmp6xc-lix-2.94.1/share`
 - nixpkgs: `/nix/store/qmqfjcv57sha8g976zqycdkvairb461j-source`

### Notify maintainers

@nazarewk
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
GitHub: https://github.com/NixOS/nixpkgs/issues/523384
