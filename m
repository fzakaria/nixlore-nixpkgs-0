From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] easyeffects: 7.2.5 -> 8.0.3
Date: Sun, 09 Nov 2025 23:10:46 +0000
Message-ID: <460185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460185
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/wwmm/easyeffects/blob/v8.0.0/CHANGELOG.md#800
Diff: https://github.com/wwmm/easyeffects/compare/v7.2.5...v8.0.0

Upstream has dropped `gtk4` in favor of `qt6`, so this needed a few changes.

Everything I tested *seem* to work fine,  but additional testing would be nice welcomed.
One feature I didn't tested, is the newly added experiential global shortcut support.

A few things to note:
- Replaced `itstool` in favor of `intltool` as per upstream change
- Removed `speexdsp'` to instead use the regular package without any overrides. I wasn't able to repro the crash, so it seems fine to remove? I would like to know what you think and if I should revert this change, @getchoo, as you are the one who added this fix
- Added `webrtc-audio-processing` for the new `Echo Canceller` effect
- Added myself as a maintainer
- The patch is necessary to build, otherwise it when fail with:
```
       > -- The following REQUIRED packages have not been found:
       >
       >  * org.kde.kirigami-QMLModule, QML module 'org.kde.kirigami' is a runtime dependency.
       >
       > CMake Error at /nix/store/5bn5f4ivqf4xn19khh4kcg4ngnjs6spg-cmake-4.1.2/share/cmake-4.1/Modules/FeatureSummary.cmake:499 (message):
       >   feature_summary() Error: REQUIRED package(s) are missing, aborting CMake
       >   run.
       > Call Stack (most recent call first):
       >   CMakeLists.txt:105 (feature_summary)
       >
       > 
       > -- Configuring incomplete, errors occurred!
```
It will still complain with the patch, but it does build and `easyeffects` doesn't seem to have any regression because of this. I'm not very familiar with KDE's `kirigami`, so more input on this would be welcomed.

The relevant logs after applying the patch:
```
easyeffects> -- The following RUNTIME packages have not been found:
easyeffects> 
easyeffects>  * org.kde.kirigami-QMLModule, QML module 'org.kde.kirigami' is a runtime dependency.
```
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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/460185
base-commit: 0aeecc2e0dfd1f3b81170757dfc7d302862b853f
