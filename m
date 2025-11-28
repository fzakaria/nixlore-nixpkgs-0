From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kodiPackages.sendtokodi: Add deno to PATH for YouTube JS challenges
Date: Fri, 28 Nov 2025 17:51:49 +0000
Message-ID: <466006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466006
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

While `yt-dlp` has added `deno` for the YouTube JS challenges to the executable `PATH` in the [last update](https://github.com/NixOS/nixpkgs/pull/460892/), this currently doesn't work for the sendtokodi add-on. See the Kodi log line below.

The `sendtokodi` add-on rightfully directly calls into the `yt-dlp` python functions. This means the wrapper adding `deno` to the `PATH` isn't applied.

### Steps to reproduce

Build Kodi with the add-on (`kodi.passthru.withPackages (kpkgs: [kpkgs.sendtokodi])`) and try to play a YouTube video. You will see the same message in the Kodi log.

### Expected behaviour

The `sendtokodi` package should automatically add `deno` to the Kodi path so `yt-dlp` can do the JS challenges

### Screenshots

_No response_

### Relevant log output
```console
error <general>: WARNING: [youtube] No supported JavaScript runtime could be found. YouTube extraction without a JS runtime has been deprecated, and some formats may be missing. See  https://github.com/yt-dlp/yt-dlp/wiki/EJS  for details on installing one. To silence this warning, you can use  --extractor-args "youtube:player_client=default"
```
### Additional context

I am certain that this affects nixos-unstable as well.

To remedy, I think the most compatible solution is to modify the Kodi wrapper to let add-ons add packages to the `PATH`.

I don't think modifying `yt-dlp` to make `deno` available is maintainable long-term. `yt-dlp` just searches the `PATH` and calls executables like `deno` or `ffmpeg` directly.

---

The log also complains about missing `ffmpeg`. Would this help `sendtokodi` for link extraction? I'm not sure.
```
error <general>: WARNING: ffmpeg not found. The downloaded format may not be the best available. Installing ffmpeg is strongly recommended: https://github.com/yt-dlp/yt-dlp#dependencies
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.56-hardened1, NixOS, 25.05 (Warbler), 25.05.20251124.1c8ba8d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /root/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/root/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/root/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/root/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ayb0kxl9hkzrpb8pr9rqh8z6365l7x5i-lix-2.91.3/share`
 - nixpkgs: `/nix/store/qlvj3hhq8gl8cr62ryc906lbkmgsr0gl-source`

### Notify maintainers

@pks-t.
As I propose changing the core Kodi wrapper, also @NixOS/kodi.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/466006
