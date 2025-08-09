From: "davide125" <davide125@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: frigate: preset-vulkan requires ffmpeg-full
Date: Sat, 09 Aug 2025 16:29:25 +0000
Message-ID: <432298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432298
X-GitHub-Login: davide125
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When using `ffmpeg.hwaccel_args = "preset-vulkan"`, ffmpeg fails because the `scale_vulkan` filter isn't available. Setting `systemd.services.frigate.path = lib.mkBefore [ pkgs.ffmpeg-full ]` works around this, but the package should probably default to `ffmpeg-full` when vulkan is enabled.

### Steps to reproduce

Set `ffmpeg.hwaccel_args = "preset-vulkan"` in the Frigate config

### Expected behaviour

ffmpeg should not crash

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.14.8-asahi, NixOS, 25.11 (Xantusia), 25.11pre840654.c2ae88e026f9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos, nixos-apple-silicon"`
 - nixpkgs: `/nix/store/adimvwhbppan4sq5kyrk14ysrbskb8b9-nixos/nixos`


### Notify maintainers

@mweinelt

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
GitHub: https://github.com/NixOS/nixpkgs/issues/432298
