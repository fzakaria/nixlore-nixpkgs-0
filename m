From: "maxcabrajac" <maxcabrajac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: telegram-desktop: Crashes when other people start their cameras during video calls
Date: Mon, 14 Sep 2026 22:12:12 +0000
Message-ID: <563356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563356
X-GitHub-Login: maxcabrajac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Telegram crashes whenever other people open their camera.

### Steps to reproduce

1. Open telegram-desktop
2. Start an audio call with someone
3. Ask them to open their camera
4. Witness telegram crashing

### Expected behaviour

No crashes during video calls

### Screenshots

_No response_

### Relevant log output

```console
QEGLPlatformContext: Failed to create context: 3009
QRhiGles2: Failed to create temporary context
QEGLPlatformContext: Failed to create context: 3009
QRhiGles2: Failed to create context
error: empty dic file 
Hash Manager Error : 2
[h264 @ 0x55c290248340] [IMGUTILS @ 0x7d97eb1fb300] Picture size 0x640 is invalid
[h264 @ 0x55c290248340] Ignoring invalid width/height values
[h264 @ 0x55c290248340] [IMGUTILS @ 0x7d97eb1fb2e0] Picture size 0x0 is invalid
Assertion src->f->buf[0] failed at libavcodec/h264_picture.c:113
```

### Additional context

I've bisected the issue through my generations:
My last working generation points to 34ab99075ac4f7e40cf037eef32cb1c360bb85e9 
My first broken generation points to d6524aaca2ff07876657ae2b323f24be4874944b
I didn't bisect between these two commits.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.4-cachyos-lto, NixOS, 26.11 (Zokor), 26.11.20260911.eaad089`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/1zgx1qz27l24y7zwx1ijk8xy5ca7yp3i-source`

### Notify maintainers

@NickCao 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/563356
