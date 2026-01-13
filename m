From: "tv42" <tv42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: usb-modeswitch: No longer contains systemd service
Date: Tue, 13 Jan 2026 19:29:32 +0000
Message-ID: <479790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479790
X-GitHub-Login: tv42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

usb-modeswitch recent changes made it no longer include the systemd service.

The systemd service is still there in 25.11:

```
$ nix build -o 25.11 github:nixos/nixpkgs/nixos-25.11#usb-modeswitch && ls 25.11/lib/systemd/system/
usb_modeswitch@.service
```

but not in unstable:

```
$ nix build -o unstable github:nixos/nixpkgs#usb-modeswitch && tree unstable/
unstable/
├── bin
│   ├── usb_modeswitch
│   └── usb_modeswitch_dispatcher
├── etc
│   └── usb_modeswitch.conf
├── lib
│   └── udev
│       └── usb_modeswitch
├── sbin -> bin
└── share
    └── man
        └── man1
            ├── usb_modeswitch.1.gz
            └── usb_modeswitch_dispatcher.1.gz

9 directories, 6 files
```

I discovered this when my label maker stopped working until I manually ran the modeswitch.

### Steps to reproduce

see above

### Expected behaviour

label printer continues working

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05.20260112.383121c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/v6car4qj48kn5bs31kirpr6dn3r0sjc7-source`


### Notify maintainers

@MarcWeber @peterhoeg 

@yzhou216 (for making the latest change)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/479790
