From: "Go08er" <Go08er@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_lenovo-legion_0.0.20-unstable-2025-07-11_?= =?utf-8?q?=E2=86=92_0.0.20-unstable-2026-05-12?=
Date: Thu, 28 May 2026 01:27:14 +0000
Message-ID: <525082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525082
X-GitHub-Login: Go08er
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Package name

lenovo-legion

### Upstream version

 0.0.20-unstable-2026-05-12

### Nixpkgs version

0.0.20-unstable-2025-07-11

### Changelog

https://github.com/johnfanv2/LenovoLegionLinux/compare/f559df04cc0705b2b181dfd0404110a4d1d6e2a9...7c19579d13ce686cf1e237699b9a78e80d03c977

### Additional context

• This update fixes Lenovo Legion Linux functionality on Linux 7.x kernels.

  Locally tested on NixOS unstable with:

  - Kernel: `7.0.9-zen2`
  - Package override: `lenovo-legion` / `lenovo-legion-module`
  - Upstream commit: `7c19579d13ce686cf1e237699b9a78e80d03c977`

  After the update, the following work again on my Lenovo Legion laptop:

  - `legion_cli --donotexpecthwmon hybrid-mode-status`
  - fan / hybrid-mode controls through Lenovo Legion Linux
  - platform profile integration through `power-profiles-daemon`

  Before this update, the older Nixpkgs package did not work correctly on Linux 7.x because the
  kernel-side device layout changed. The newer upstream code handles this by using the new Linux
  7 path while keeping older kernel paths available.

  The upstream source appears intended to remain backward compatible: it has explicit kernel-
  version branches for `< 7.0`, `< 6.14`, and `< 6.13`. I have only runtime-tested this exact
  bump on Linux `7.0.9-zen2`, so I recommend backtesting the module against currently supported
  Nixpkgs kernels, especially 6.12 LTS and any 6.18/6.19-era kernels present in the channel.

  If the update regresses older supported kernels, it may be worth either:

  - keeping the package version conditional on kernel version, or
  - applying the Linux 7 compatibility changes as a smaller patch on top of the current Nixpkgs
  version.

  Packaging note: this upstream revision already contains a literal package version in
  `setup.cfg`, so the existing `_VERSION` substitution used by the current Nixpkgs expression
  may need to be removed or adjusted.

### Notify maintainers

@ulrikstrid  @i-am-logger @CHN-beta

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/525082
