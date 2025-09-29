From: "slendidev" <slendidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/wivrn: Bad user service file generated
Date: Mon, 29 Sep 2025 15:22:50 +0000
Message-ID: <447205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447205
X-GitHub-Login: slendidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Enabling the service creates a bad service file:
```
❯ systemctl --user list-unit-files | grep wivrn
wivrn.service                                                          bad            ignored
```


### Steps to reproduce

Put this in configuration:
```
services.wivrn = {
  enable = true;
  autoStart = true;
  defaultRuntime = true;
  openFirewall = true;
  config = {
    enable = true;
    json = {
      bitrate = 1000 * 1000000;
      encoders = [
        {
          encoder = "nvenc";
          codec = "nv1";
        }
      ];
      application = with pkgs; [ wlx-overlay-s ];
    };
  };
};
```
Try to fetch systemd status:
```
❯ systemctl status --user wivrn.service
Unit wivrn.service could not be found.
```

### Expected behaviour

 To have a correct unit file

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.48, NixOS, 25.11 (Xantusia), 25.11.20250924.2cd3cac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-dev-pre20250923-992c3ae
System type: x86_64-linux
Additional system types: aarch64-linux, armv7l-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/lain/.config/nix/nix.conf:/nix/store/xkx19jibf87080zzjq5jh2298h50w7sj-plasma-workspace-6.4.5/etc/xdg/nix/nix.conf:/nix/store/g250vlv87qz4mapmappkm63qh0ygjwal-kglobalacceld-6.4.5/etc/xdg/nix/nix.conf:/nix/store/16nwcff119m2mrbgg80mnr44bs89jbkk-baloo-6.18.0/etc/xdg/nix/nix.conf:/home/lain/.config/kdedefaults/nix/nix.conf:/nix/store/xkx19jibf87080zzjq5jh2298h50w7sj-plasma-workspace-6.4.5/etc/xdg/nix/nix.conf:/nix/store/g250vlv87qz4mapmappkm63qh0ygjwal-kglobalacceld-6.4.5/etc/xdg/nix/nix.conf:/nix/store/16nwcff119m2mrbgg80mnr44bs89jbkk-baloo-6.18.0/etc/xdg/nix/nix.conf:/home/lain/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/lain/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/lain/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/lain/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/7fjgvixsjbd8an04qsvpavf4x1gnfc6q-lix-2.94.0-dev-pre20250923-992c3ae/share`
 - channels(root): `"nixos, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/z3x2my3pi2bmjb586b53b3f0zzgy48zp-source`


### Notify maintainers

@PassiveLemon 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/447205
