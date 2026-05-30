From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] switch-to-configuration-ng: Fix timers resulting in old unit running
Date: Sat, 30 May 2026 02:14:10 +0000
Message-ID: <525813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525813
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* [ ] Draft PR because I LLM-translated this fully automatically from my Perl PR #307562 to gather some quick feedback on the idea before I put more time into it.
  * Especially from @jmbaur and @dasJ via https://github.com/NixOS/nixpkgs/pull/308801#issuecomment-2093558900
  * I have also written comparatively little Rust so far, and have not read the code of `switch-to-configuration-ng` yet (haven't had the time to yet, just trying to make servers behave for now), so thorough review / change suggestions would be very appreciated. I have _nothing_ against anybody familiar with `switch-to-configuration-ng` saying "OK I'll take it from here" and take over, though I'll also be happy to put in more time and implement review feedback if preferred.

---

Fixes #49415.

This is the backport of the equivalent fix to `switch-to-configuration.pl` PR'd in https://github.com/NixOS/nixpkgs/pull/307562.

This is a fully LLM-automated translation of that older PR to the Rust `switch-to-configuration-ng`.

Assisted-by: Zoo Code + Claude Opus 4.8

---

I have verified that without this patch, the problem my PR in #307562 fixed in `switch-to-configuration.pl` is present in `switch-to-configuration-ng` of NixOS 25.11, and that this PR apparently fixes it.

I could repro the bug after 2 `switch-to-configuration`s without the patch, but with this patch could not repro it within 10 tries. So that's promising. The expected new output
```
starting (via restart, see #49415) the following units: nebula@servers.service
```
is printed when I change a config file (I use `nebula` for testing, and suffering from, this) via:
```nix
services.nebula.networks."mynet".settings.lighthouse.interval = 22;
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
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/525813
base-commit: ee35db3f134a6265c84f49ca88a9c89409cbd1b1
