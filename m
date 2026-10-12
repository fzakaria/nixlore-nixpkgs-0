From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: localsend: Font rendering broken on aarch64 machines, may affect all flutter apps
Date: Mon, 12 Oct 2026 21:10:04 +0000
Message-ID: <573374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573374
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I noticed that localsend is not rendering any fonts on aarch64 on two machines: A M1 Macbook and a Raspberry Pi 5.

Unfortunately I am new to the Flutter ecosystem, so I am not sure how the right fix would look like or be approached. Did add details about a workaround into the "additional context" section.

### Steps to reproduce

Start localsend:

- `nix run nixpkgs#localsend`

Observe that no fonts are rendered in the application window:

### Expected behaviour

Fonts should be rendered

### Screenshots

Current state:

https://github.com/user-attachments/assets/0f404059-ee06-4660-8199-264016c51ccd

Expected state:

https://github.com/user-attachments/assets/445965c8-e5b9-4f1f-91cb-9431550a36c0

### Relevant log output
```console

```
### Additional context

I tried to trace the issue back to the root cause, and it seems that the flutter engine together with NixOS are causing the problem. It seems that the flutter engine is using a pre-built binary which has no fontconfig in it. Then it seems to only try to find fonts in `/usr/share/fonts` which won't work on NixOS.

Did workaround the problem on my affected machines with the following NixOS module:
```nix
# TODO: Workaround. Remove once Flutter's linux-arm64 engine ships with
# fontconfig.
#
# Google's linux-arm64 engine is built without fontconfig, unlike the
# x86_64 one. Skia then falls back to its directory font manager, which
# scans the hardcoded /usr/share/fonts -- a path NixOS does not have. The
# result is that every Flutter app draws its bundled icons and no text at
# all, and nothing is logged, because an empty font set is not an error.
{ lib, pkgs, ... }:
{
  config = lib.mkIf pkgs.stdenv.hostPlatform.isAarch64 {
    fonts.fontDir.enable = true;

    systemd.tmpfiles.rules = [
      "d /usr/share 0755 root root -"
      "L+ /usr/share/fonts - - - - /run/current-system/sw/share/X11/fonts"
    ];
  };
}
```
During testing I also got a working run with an ad-hoc bind mount and created the above workaround afterwards.

### System metadata
```
 - system: `"aarch64-linux"`
 - host os: `Linux 7.1.8, NixOS, 26.11 (Zokor), 26.11.20260922.6774f7b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/zc9xvdvz642n6q20m04ixm30s98m6281-source`
```
### Notify maintainers

flutter: @ericdallo @NixOS/flutter
localsend: @sikmir @linsui @pandapip1 @prince213

cc @tebriel, who hit the same blank-text rendering with fluffychat on aarch64 in NixOS/nixpkgs#551136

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
GitHub: https://github.com/NixOS/nixpkgs/issues/573374
