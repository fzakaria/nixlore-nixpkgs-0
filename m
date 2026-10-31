From: "xkeyC" <xkeyC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mkProtonBinDerivation: re-apply wine.inf when the prefix version changes
Date: Sat, 31 Oct 2026 18:45:56 +0000
Message-ID: <581490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581490
X-GitHub-Login: xkeyC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wineboot only re-applies `wine.inf` when its mtime differs from `.update-timestamp`. Every file in the Nix store has the same mtime, so a prefix upgraded by a Proton package from nixpkgs never receives changes from `wine.inf`.

This caused a real failure. dwproton 11.0-15 registers the `SamSs` service in `wine.inf`, and wineboot starts `lsass.exe` through it. In a prefix created on 11.0-14, the service is missing:

```
warn:wineboot:start_samss_service Failed to open SamSs service: error 1060
```

`lsass.exe` then doesn't run, and ACE anti-cheat fails with "Unable to load driver". I reported this in [dwproton#84](https://dawn.wine/dawn-winery/dwproton/issues/84#issuecomment-2003). That issue's original report fails differently on clean prefixes, and this PR doesn't address it.

The fix removes `.update-timestamp` when Proton sees a new prefix version, so wineboot re-applies `wine.inf` as it does on a normal install. It is now part of `mkProtonBinDerivation` (#580401), so `proton-ge-bin`, `dwproton-bin` and future Proton packages built with it all get it:

- If the release has a `proton` script, it is copied instead of symlinked and patched with `--replace-fail`, so the build fails if a future release changes the matched line.
- Releases without a `proton` script, such as compatibility tools other than Proton (for example `luxtorpeda-bin` in #585753), are left unchanged.

The helper's documentation describes the new behaviour.

## Relation to #321334

#321334 reports the same root cause for the `wine` package, but this PR doesn't fix it, because the two cases need different fixes:

- These packages ship a prebuilt `wineboot`, so patching wineboot at build time isn't practical. The `proton` script does run before wine on every launch and already tracks the prefix version, so it can clear the timestamp when that version changes.
- Plain `wine` has no such script and no recorded prefix version, so this approach doesn't carry over. It needs one of the options discussed in that issue, such as a wrapper or a wineboot patch.

## Testing

To reproduce, create a prefix with a dwproton version before 11.0-15, open it with 11.0-15 or newer, then look for `SamSs` in `pfx/system.reg`.

Before the rebase, I tested the same patch on `dwproton-bin` 11.0-15 on x86_64-linux with throwaway prefixes:

| Scenario | `SamSs` registered | `lsass.exe` running |
|---|---|---|
| Created on 11.0-14, opened with unpatched 11.0-15 | No | No |
| Created on 11.0-14, opened with patched 11.0-15 | Yes | Yes |
| Created on patched 11.0-15 | Yes | Yes |

Opening the upgraded prefix again on the same version left `.update-timestamp` untouched, so `wine.inf` isn't re-applied on every launch.

I also opened a real Wuthering Waves prefix with patched 11.0-16 through Steam. It has ACE installed and was previously on unpatched 11.0-15 with no `SamSs`. `wine.inf` was re-applied on that launch, `SamSs` was registered and `lsass.exe` started. Compared with a registry backup, `SamSs` was the only new service and no ACE or game keys changed. The other differences were device enumeration, audio device entries and similar per-launch values.

After rebasing onto `mkProtonBinDerivation`, on x86_64-linux:

- `dwproton-bin` (11.0-16) and `proton-ge-bin` (GE-Proton11-12) build. Both `proton` scripts contain the inserted lines with the right indentation, and the shebang is unchanged.
- The patched `proton` script of `dwproton-bin` is byte-identical to the one I have been running locally since the tests above.
- A test package built with `mkProtonBinDerivation` from a release with only `compatibilitytool.vdf` and no `proton` script builds, and its `compatibilitytool.vdf` is still renamed.

## Limitations

- A prefix already on the latest version is only fixed at the next version change.
- I didn't build on aarch64-linux. The `proton` script in the GE-Proton11-12 source, which both releases ship, contains the matched line exactly once.
- I've only tested the upgrade on one real prefix. For Nix users, this may be the first time `wine.inf` is re-applied to an old prefix.
- Re-applying `wine.inf` logs `SetupDefaultQueueCallbackW copy error 5` for NLS and winmd files, because Proton copied them into the prefix read-only from the store. In my test all 86 affected files already matched 11.0-16, so nothing was left stale, but a future change to those files wouldn't reach upgraded prefixes this way.

This change, the commit message and this description were prepared with Claude Code (Claude Opus 5.5). I reviewed them and take responsibility for them.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581490
base-commit: bd39cd07f396c038141ff939206ff995a53674a9
