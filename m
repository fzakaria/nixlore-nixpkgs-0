From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: equibop (aarch64-linux)
Date: Thu, 16 Oct 2025 07:15:50 +0000
Message-ID: <452500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452500
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix build github:NixOS/nixpkgs/364873e4a84d#equibop`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/309925336

### Relevant log output

```console
equibop> Reading icns family from icon.icns...
equibop>  Extracting icons from icon.icns...
equibop> libicns: icns_get_image_info_for_type: Unable to parse icon type 'icp4'
equibop>   Saved 'ic11' element to icon_32x32x32.png.
equibop> libicns: icns_get_image_info_for_type: Unable to parse icon type 'icp5'
equibop>   Saved 'ic12' element to icon_64x64x32.png.
equibop>   Saved 'ic07' element to icon_128x128x32.png.
equibop>   Saved 'ic13' element to icon_256x256x32.png.
equibop>   Saved 'ic08' element to icon_256x256x32.png.
equibop>   Saved 'ic14' element to icon_512x512x32.png.
equibop>   Saved 'ic09' element to icon_512x512x32.png.
equibop> /nix/store/3hinhazfa9ba69id3hz5nliska3c88k5-stdenv-linux/setup: line 260:   621 Segmentation fault         /nix/store/9qvpdzirfhwp8qvh15vn07i2698njp07-libicns-0.8.1-unstable-2022-04-10/bin/icns2png -x icon.icns
```

### Additional context

First bad commit is in https://github.com/NixOS/nixpkgs/pull/449579. The built `icons.icns` file size increased from 128K to 208K in that update and converting it to a png fails with a segfault at:

https://github.com/NixOS/nixpkgs/blob/74636b138868e8a20e05e61a0e0fba471146435b/pkgs/by-name/eq/equibop/package.nix#L86

I'm not using this package myself aarch64-linux, just noticed this failure from https://github.com/NixOS/nixpkgs/pull/452264#issuecomment-3408843503.

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.11 (Xantusia), 25.11.20251009.0b4defa-patched`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: aarch64-linux
Additional system types:
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/gep/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/gep/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/gep/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/gep/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/jsxrdg0ghzx3mj2qbqglvv1hjk6avd2s-lix-2.93.3/share`
 - nixpkgs: `/nix/store/9rfm3gjhphdvi7qnzdsi7piw1gi4c8vp-source`

### Notify maintainers

@NotAShelf 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/452500
