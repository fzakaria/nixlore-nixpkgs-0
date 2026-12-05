From: "FlorianB-DE" <FlorianB-DE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discord: can't display participants cam and screen shares
Date: Sat, 05 Dec 2026 01:00:41 +0000
Message-ID: <597743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597743
X-GitHub-Login: FlorianB-DE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Previous Stable (26.05)

### Describe the bug

Disclaimer: I've been digging with my LLM which was able to fix it. When asking what went wrong, it printed:
pkgs.discord 1.0.159 does not ship OpenH264 The package disables host updates (SKIP_HOST_UPDATE via disable-breaking-updates.py), and Discord downloads the Cisco library at runtime into `~/.config/discord/discord_asset_cache/openh264/.`

That host and the downloaded library disagree on the filename. The 1.0.159 voice process is started with:

```
--enable-libopenh264
--openh264-library-path=$HOME/.config/discord/discord_asset_cache/openh264/libopenh264-2.5.1-linux64.7.so
```

WebRTC uses the same path in the H.264 codec parameters. Discord's asset cleanup treats 2.5.1 as leftover and removes it. After a run that kept `libopenh264-2.7.0-linux64.8.so`, later startups logged:
```
OpenH264 cleanup: Deleted unused file "libopenh264-2.5.1-linux64.7.so"
``` 

Watching a camera or a screen share then does this for every stream:

- `ElectronVideoDecoder::Initialize failed. status: 5`
- Fallback: Setting OpenH264 library path to: `.../libopenh264-2.5.1-linux64.7.so`
- `avcodec_open2 error: -1313558101 (AVERROR_UNKNOWN)`
- `Failed to initialize decoder.` Zero frames decoded.
- `video-stream-receiver-ready-timeout`, which the client shows as Error 2012.

This shows up on NixOS because the host stays pinned while OpenH264 is still fetched and pruned at runtime. An earlier session of host 1.0.161 had already installed 2.7.0 and deleted 2.5.1; the packaged 1.0.159 kept deleting 2.5.1 on startup even though its decoder still loads that name.



### Steps to reproduce

have `pkgs.discord` installed

### Minimal reproducer

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/8c5f4a7eea85fbc561588082cbc4da65305f3cda";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
    in
    {
      packages.${system}.default = pkgs.discord;
    };
}
```

### Expected behaviour

being able to watch others Camera and Screen share

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.66, NixOS, 26.05 (Yarara), 26.05.15577.02c2b5b48355`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/q01pwwrv93g7hpq75ckc1i0qrqzw9mfc-nixos-26.05/nixos`


### Notify maintainers

@Artturin @4evy @Infinidoge @jopejoe1 @Scrumplex 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/597743
