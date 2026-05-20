From: "adamscott" <adamscott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: angle: generated pkg-config `angle.pc` file is missing content
Date: Wed, 20 May 2026 20:57:13 +0000
Message-ID: <522377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522377
X-GitHub-Login: adamscott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The generated `/nix/store/lffwsqvrcvvi6kxxpqqrac45qlczy2vp-angle-7258/lib/pkgconfig/angle.pc` is missing some content.

```pkg-config
prefix=/nix/store/a517cpzdck5d255kp77azn01ns99p3sz-angle-7258
exec_prefix=/nix/store/a517cpzdck5d255kp77azn01ns99p3sz-angle-7258
libdir=/nix/store/a517cpzdck5d255kp77azn01ns99p3sz-angle-7258/lib
includedir=/nix/store/a517cpzdck5d255kp77azn01ns99p3sz-angle-7258/include

Name: angle
Description: Conformant OpenGL ES implementation for Windows, Mac, Linux, iOS and Android

URL: https://angleproject.org
Version: 7258
Libs: -L -lEGL -lEGL_vulkan_secondaries -lGLESv1_CM -lGLESv2 -lGLESv2_vulkan_secondaries -lGLESv2_with_capture -lVkICD_mock_icd -lfeature_support
Cflags: -I

```

See how `Libs: -L` doesn't have any path appended, nor `Cflags: -I`.

### Steps to reproduce

1. Install the `angle` package from `nixpkgs-unstable@5ac79fd` (i.e. from a flake).
2. See how `/nix/store/lffwsqvrcvvi6kxxpqqrac45qlczy2vp-angle-7258/lib/pkgconfig/angle.pc` is missing some content.

### Expected behaviour

The .pc file should have this content for `Libs` and `Cflags` instead:
```
Libs: -L/nix/store/ifyi1xf3w8j90764rgn1dg1k0mgv0fsd-angle-7258/lib -lEGL -lEGL_vulkan_secondaries -lGLESv1_CM -lGLESv2 -lGLESv2_vulkan_secondaries -lGLESv2_with_capture -lVkICD_mock_icd -lfeature_support
Cflags: -I/nix/store/ifyi1xf3w8j90764rgn1dg1k0mgv0fsd-angle-7258/include

```

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

It seems to be an issue related to string interpolation, somewhat.
https://github.com/NixOS/nixpkgs/blob/22b5577ab32f946edde57fb119c503e13634f2b4/pkgs/by-name/an/angle/package.nix#L134-L176

### System metadata

```
❯ nix-shell -p nix-info --run "nix-info -m"
warning: unknown setting 'allow-unsupported-system'
unpacking 'https://flakehub.com/f/DeterminateSystems/nixpkgs-weekly/%2A.tar.gz' into the Git cache...
this path will be fetched (1.7 KiB download, 4.3 KiB unpacked):
  /nix/store/bxc8fihgw9h5vjwrpqd4cgl1wdvwpg61-nix-info
copying path '/nix/store/bxc8fihgw9h5vjwrpqd4cgl1wdvwpg61-nix-info' from 'https://cache.nixos.org'...
warning: unknown setting 'allow-unsupported-system'
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5`
 - multi-user?: `yes`
 - sandbox: `no`
warning: unknown setting 'allow-unsupported-system'
 - version: `nix-env (Determinate Nix 3.20.0) 2.34.6`
 - nixpkgs: `/nix/store/77dbgds155bbz3vd3qywq1sii07i5ljs-source`

```

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/522377
