From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [staging] systemd: fix `/etc/localtime` symlink
Date: Sat, 04 Apr 2026 03:08:39 +0000
Message-ID: <506481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506481
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #499098
Fixes #505374

This is essentially a revert of #475466 (e8a805af1005ffeb98d4376dd2cbb9b9a809ab3b) in favor of a proper fix because unlike first assumed, this affects not just `systemd` internally, but virtually any program that uses `icu::TimeZone` to read the system's time zone.

And while we could patch `icu`, I believe this will take far too long and we arguably don't know who else depends on the same assumption `icu` made.

All I know is every `chromium`-based browser[^0], including `electron`, calls `icu::TimeZone::detectHostTimeZone()`, which returns the special time zone `Etc/Unknown` instead of the configured one when using `timedated`, either
directly via `timedatectl set-timezone` or via D-Bus.

The reason for this is `icu::TimeZone` assumes[^1] every valid `/etc/localtime` symlink includes `/zoneinfo/` before the zoneinfo (olson) timezone id.

This is a pretty decent guess and also applied to NixOS since ever, up until we bumped `systemd` to v258 in #427968 (1c5d47dd782dd7e63d16978d4bc0c6065361bcd8), which included an upstream change that made the symlink relative.

The issue is, a relative `/etc/localtime` symlink in other distros results in e.g. `../usr/share/zoneinfo/UTC`, not `zoneinfo/UTC`. For NixOS, however, we patch systemd to use `/etc/zoneinfo` instead of `/usr/share/zoneinfo`.

`zoneinfo/UTC` breaks the assumption `icu::TimeZone` makes, because `zoneinfo/` is not `/zoneinfo/`. We could try to trick it by needlessly making the relative symlink `./zoneinfo/` instead, but this is both more fragile and makes the patch significantly larger. And as stated above already, we simply don't know who else makes similar assumptions.

So to fix this for good, we force the symlink to be absolute, just like we had it prior to `systemd` v258.

Note that we could also simply unconditionally set

~~~nix
{
  systemd.services."systemd-timedated".environment.SYSTEMD_ETC_LOCALTIME = "/etc/localtime";
}
~~~

to make the symlink absolute. But I'd argue this would cause this edge-case to slowly slide into obscurity, almost asking  for it to resurface in the future eventually.

[^0]: https://source.chromium.org/chromium/chromium/src/+/refs/tags/146.0.7680.177:services/device/time_zone_monitor/time_zone_monitor.cc;l=57-59;bpv=0
[^1]: https://github.com/unicode-org/icu/blob/release-78.3/icu4c/source/common/putil.cpp#L686-L695

## Things done

- Built on platform:
  - [x] x86_64-linux (`systemd`)
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests] (`nixosTests.timezone`, `nixosTests.systemd`). 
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
GitHub: https://github.com/NixOS/nixpkgs/pull/506481
base-commit: badf05949a2f9144fb7ad21f07e467fbeb20aba0
