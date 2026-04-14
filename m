From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kdePackages.kwin: backport https://invent.kde.org/plasma/kwin/-/merge_requests/8716 from 6.6 to fix https://bugs.kde.org/show_bug.cgi?id=511611
Date: Tue, 14 Apr 2026 17:43:00 +0000
Message-ID: <510034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510034
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://bugs.kde.org/show_bug.cgi?id=511611
> ### SUMMARY
>
> Occasionally, kwin_wayland failing to request access to input devices from logind, resulting in inaccessible mouse and keyboard in its graphical session. This happens not every login, just at random login attempt, both at the clean boot or re-login. Mouse and keyboard are inaccessible in this case due to permission request failing (btw, mouse pointer is invisible, but it is not the problem with drm and video driver in this situation. so software cursor doesn't help). And when that happens, I can't interact with my PC though keyboard. keystrokes are blocked and the ways to deal with it is wait for screen off and sysrq-ing virtual console and login to it or hit ctrl+alt+del to reboot system. At the time, when error happened, this log line appears in journald:
>
> Failed to activate /org/freedesktop/login1/session/_32 session. Maybe another compositor is running?
>
> There is no another compositor runnging and I using sddm greeter with Wayland backend. This error didn't happen in 6.4.5 or even 6.4.91 and appeared with Plasma 6.5.0 release.
>
> ### STEPS TO REPRODUCE
> 1.  Login from sddm to Plasma Wayland session.
> 2.  Expect no possibility for interaction with interface (only ctrl+alt+del or wait for screen of and sysrq-ing)
>
>
> ### OBSERVED RESULT
>
> No possibility for interaction with interface (only ctrl+alt+del or wait for screen of and sysrq-ing). (happens not every time)
>
> ### EXPECTED RESULT
>
> Normal interraction with interface (which happens not every login)

https://invent.kde.org/plasma/kwin/-/merge_requests/8716 fix this but only merged into `6.6` branch.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/510034
base-commit: dbdf9c2e960834b150d1d7b1fe2eefafd05d20fe
