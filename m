From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ffmpeg-full
Date: Fri, 10 Jul 2026 15:27:14 +0000
Message-ID: <540405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540405
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Updated to latest nixos-unstable and rebuilt. This is happening because I use handbrake and it configures ffmpeg-full in a specific way.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/336732908

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/lrsm8w8023kpna6kpw4kr4ixgkm850i9-ffmpeg
source root is ffmpeg
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/8ysv026pzkq2rab89wfvz4sf91ddqdv3-nvccflags-cpp14.patch
patching file configure
Hunk #1 succeeded at 7106 (offset 364 lines).
applying patch /nix/store/6v7njhg0nxy4lhs892fmg94rmygvdk0h-add-av_stream_get_first_dts-for-chromium.patch
patching file libavformat/avformat.h
Hunk #1 succeeded at 1178 with fuzz 2 (offset 50 lines).
patching file libavformat/mux_utils.c
Hunk #1 succeeded at 29 with fuzz 2 (offset -8 lines).
applying patch /nix/store/nvqf4pqxvm4wxyxy6sf1jacis198fr0y-source-patched/contrib/ffmpeg/A01-mov-read-name-track-tag-written-by-movenc.patch
patching file libavformat/mov.c
Hunk #1 FAILED at 391.
1 out of 1 hunk FAILED -- saving rejects to file libavformat/mov.c.rej
```

### Additional context

Installing `handbrake` causes this, as it uses `ffmpeg-full` and probably configures it in a specific way.
`ffmpeg-full` as a standalone is not broken: https://hydra.nixos.org/build/336725115

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.11 (Zokor), 26.11.20260705.d407951`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/bs/.config/nix/nix.conf:/nix/store/s2w5s3i0qg8f85g6c8rh69c0pl77b7pm-plasma-workspace-6.7.2/etc/xdg/nix/nix.conf:/nix/store/6cb3zjnwz0v3dz0cxralv4ym8y9al7hd-kglobalacceld-6.7.2/etc/xdg/nix/nix.conf:/nix/store/vah0fry2dsj8n2ai17ig7lb90xkw4sk5-baloo-6.27.0/etc/xdg/nix/nix.conf:/home/bs/.config/kdedefaults/nix/nix.conf:/home/bs/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/bs/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/bs/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/bs/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/bs/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/vjdi2nfyh74xnych9c6hk51il4jch2c6-lix-2.95.2/share`
 - nixpkgs: `/nix/store/ifpab9hxqmk2biwy594da8ipxzsp3y4s-source`

### Notify maintainers

@Anton-Latukha @wmertens

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/540405
