From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tauno-monitor: 0.2.11 -> 0.2.13
Date: Sat, 02 Aug 2025 23:31:21 +0000
Message-ID: <430493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430493
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update tauno-monitor to v0.2.13.

Changelog: [https://github.com/taunoe/tauno-monitor/releases/tag/v0.2.13](https://github.com/taunoe/tauno-monitor/releases/tag/v0.2.13)

[https://github.com/taunoe/tauno-monitor/compare/v0.2.11...v0.2.13](https://github.com/taunoe/tauno-monitor/compare/v0.2.11...v0.2.13)

However I noticed a warning on startup without any device being attached. It is not a crash or error but I want to check if it is an upstream "issue" before merging.
This warning shows up since v0.2.9 (don't know why I didn't see it).
```
/nix/store/wyqiskrzyvy5p9ka2lxpwqa34whan4wi-tauno-monitor-0.2.13/share/tauno-monitor/tauno_monitor/usb_db.py:22790: SyntaxWarning: invalid escape sequence '\R'
  "1400": " CD\RW 40X",
Name          : ttyS3
Description   : n/a
HWID          : n/a
VID           : None
PID           : None
Serial Number : None
Location      : None
Manufacturer  : None
Product       : None
Interface     : None
```
Ok in [line 22790](https://github.com/taunoe/tauno-monitor/blob/main/src/usb_db.py#L22790) there is actually this dict value: `" CD\RW 40X"`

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/430493
base-commit: 42c1366a75ce5321f20549f51c0fcecc4f854edf
