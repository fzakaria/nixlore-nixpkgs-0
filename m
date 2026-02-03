From: "pdg137" <pdg137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: js8call: fails to produce sound
Date: Tue, 03 Feb 2026 16:24:09 +0000
Message-ID: <486598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486598
X-GitHub-Login: pdg137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The application no longer produces sound as necessary for communication. Tested on multiple platforms (WSL Ubuntu and a separate NixOS PC).

### Steps to reproduce

1. run js8call
2. enter placeholder configuration: e.g. callsign "AA1234", grid locator "AA00"
3. select audio devices
4. save configuration
5. click "Tune"

### Expected behaviour

A loud tone should play on the selected audio output device.

### Screenshots

_No response_

### Relevant log output

```console
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
26-02-03T16:08:04.237Z: Hamlib: rig_get_freq: rig or rig->caps is null
26-02-03T16:08:04.237Z: Hamlib: rig_get_mode: rig or rig->caps is null
26-02-03T16:08:04.388Z: QPainter::begin: Paint device returned engine == 0, type: 2
26-02-03T16:08:04.835Z: Hamlib: rig_get_freq: rig or rig->caps is null
26-02-03T16:08:04.836Z: Hamlib: rig_get_mode: rig or rig->caps is null
qt.multimedia.ffmpeg: 26-02-03T16:08:29.721Z: Using Qt multimedia with FFmpeg version 8.0 GPL version 3 or later
Failed to open VDPAU backend libvdpau_nvidia.so: cannot open shared object file: No such file or directory
```

### Additional context

This broke some time between the v2.3.1 PR https://github.com/NixOS/nixpkgs/pull/422981, which works fine, and d542db745310b6929708d9abea513f3ff19b1341 (nixos-25.11 from 2025-11-30). I tried bisecting without much luck. Replacing the source with the better-maintained js8call-improved package fixes the problem, and I intend to submit this package for inclusion in nixpkgs separately.

### System metadata

this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/niqdd7rqnk92r6kmvnmhnvz0r60x10jc-nix-info
copying path '/nix/store/niqdd7rqnk92r6kmvnmhnvz0r60x10jc-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87.2-microsoft-standard-WSL2, Ubuntu, 22.04.5 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `no`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/gxjjp82k7rnsvzlps4yzk0r79yhmshgc-nixpkgs`

### Notify maintainers

@mattmelling @sarcasticadmin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/486598
