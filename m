From: "Yumasi" <Yumasi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: weston: sddm not starting up with wayland following 15.0.0 update
Date: Tue, 03 Mar 2026 22:21:21 +0000
Message-ID: <496361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496361
X-GitHub-Login: Yumasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Following the `weston` update to 15.0.0 (#492500), `sddm` no longer starts when using wayland. If trying to use `gdm` as the display manager, gdm does start start and shows the logging screen but then `hyprland` fails to start as well.

I found the `weston` update to cause the breakage by doing a bisect on nixpkgs between the last working generation I had, and the latest `nixpkgs-unstable`.

   Bisect log
```
git bisect start
# status: waiting for both good and bad commits
# good: [0182a361324364ae3f436a63005877674cf45efb] gitweb: set pname and version, modernize, update (#489530)
git bisect good 0182a361324364ae3f436a63005877674cf45efb
# status: waiting for bad commit, 1 good commit known
# bad: [cf59864ef8aa2e178cccedbe2c178185b0365705] ocamlPackages.eliom: 11.1.1 → 12.0.1 (#493321)
git bisect bad cf59864ef8aa2e178cccedbe2c178185b0365705
# bad: [a9d61ddd7df6a68025118e4b4c502827e5763ab6] python3Packages.shared: 0.0.27 -> 0.0.32
git bisect bad a9d61ddd7df6a68025118e4b4c502827e5763ab6
# good: [368d97d811f6704855e6b32d34d4508dedff47b1] procps: 4.0.5 -> 4.0.6 (#488095)
git bisect good 368d97d811f6704855e6b32d34d4508dedff47b1
# good: [630ef37f6f355b878558df451cd54bfb03f1cbfb] maintainers: drop atila
git bisect good 630ef37f6f355b878558df451cd54bfb03f1cbfb
# good: [3a66f5a40023dd147c9e69f54ab2878c8a68c9f0] home-assistant-custom-components.elegoo_printer: 2.6.4 -> 2.7.3 (#491897)
git bisect good 3a66f5a40023dd147c9e69f54ab2878c8a68c9f0
# bad: [7d745b3f4d2edae1e7ed367630f18ddf6d4efd6f] serie: 0.6.0 -> 0.6.1 (#492839)
git bisect bad 7d745b3f4d2edae1e7ed367630f18ddf6d4efd6f
# good: [ee4304932dbed20c156c673054e1a864e16991e1] decent-sampler: move icon to spec-compliant location (#492735)
git bisect good ee4304932dbed20c156c673054e1a864e16991e1
# bad: [0136e86cd9b46446a6e1b26142ae29e72d82d786] slade: 3.2.11 -> 3.2.12 (#492698)
git bisect bad 0136e86cd9b46446a6e1b26142ae29e72d82d786
# good: [593e2fe8586d97a879fa06465f2f3f4dc66b9c3b] nixos/roundcube: fix missing pspell dictionaries during setup (#478198)
git bisect good 593e2fe8586d97a879fa06465f2f3f4dc66b9c3b
# good: [48f0f175131cf1114e9562b6bdf93f61207acc32] python3Packages.django-pghistory: 3.9.1 -> 3.9.2 (#492689)
git bisect good 48f0f175131cf1114e9562b6bdf93f61207acc32
# good: [a747227dd4be8d26f41e34ff3ae7bd81e1114eca] all-the-package-names: 2.0.2355 -> 2.0.2363 (#492493)
git bisect good a747227dd4be8d26f41e34ff3ae7bd81e1114eca
# bad: [87c01348b3180d2974b0b8837517b89ba38005fa] libretro-shaders-slang: 0-unstable-2026-02-06 -> 0-unstable-2026-02-20 (#492725)
git bisect bad 87c01348b3180d2974b0b8837517b89ba38005fa
# bad: [91e2af124b7253139d043d4b9176576d88a29e8a] weston: 14.0.1 -> 15.0.0 (#492500)
git bisect bad 91e2af124b7253139d043d4b9176576d88a29e8a
# bad: [47f1a758a1b3d347fdc31d1aad6785b3ad0df9e9] weston: 14.0.1 -> 15.0.0
git bisect bad 47f1a758a1b3d347fdc31d1aad6785b3ad0df9e9
# first bad commit: [47f1a758a1b3d347fdc31d1aad6785b3ad0df9e9] weston: 14.0.1 -> 15.0.0
```
### Steps to reproduce

- Use `nixpkgs-unstable`
- Enable SDDM:
```nix
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };
```
### Expected behaviour

SDDM should start

### Screenshots

_No response_

### Relevant log output
```console
Mar 03 22:57:54 normandy systemd[1]: Started Display Manager.
Mar 03 22:57:54 normandy sddm[1520]: Initializing...
Mar 03 22:57:54 normandy sddm[1520]: Starting...
Mar 03 22:57:54 normandy sddm[1520]: Logind interface found
Mar 03 22:57:54 normandy sddm[1520]: Adding new display...
Mar 03 22:57:54 normandy sddm[1520]: Loaded empty theme configuration
Mar 03 22:57:54 normandy sddm[1520]: Using VT 1
Mar 03 22:57:54 normandy sddm[1520]: Display server started.
Mar 03 22:57:54 normandy sddm[1520]: Socket server starting...
Mar 03 22:57:54 normandy sddm[1520]: Socket server started.
Mar 03 22:57:54 normandy sddm[1520]: Loaded empty theme configuration
Mar 03 22:57:54 normandy sddm[1520]: Greeter starting...
Mar 03 22:57:54 normandy sddm-helper[1522]: [PAM] Starting...
Mar 03 22:57:54 normandy sddm-helper[1522]: [PAM] Authenticating...
Mar 03 22:57:54 normandy sddm-helper[1522]: [PAM] returning.
Mar 03 22:57:54 normandy sddm[1520]: Greeter session started successfully
Mar 03 22:57:55 normandy sddm-helper[1522]: [PAM] Closing session
Mar 03 22:57:55 normandy sddm-helper[1522]: [PAM] Ended.
Mar 03 22:57:55 normandy sddm[1520]: Auth: sddm-helper exited successfully
Mar 03 22:57:55 normandy sddm[1520]: Greeter stopped. SDDM::Auth::HELPER_SUCCESS
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.13, NixOS, 26.05 (Yarara), 26.05.20260303.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/yvwxxwsq3gmns7wcnndryjj69janl6px-source`

### Notify maintainers

@alyssais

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
GitHub: https://github.com/NixOS/nixpkgs/issues/496361
