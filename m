From: "DeeKahy" <DeeKahy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fluxer-canary-bin: init at 2026.1113.44516
Date: Fri, 14 Aug 2026 23:29:42 +0000
Message-ID: <552820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552820
X-GitHub-Login: DeeKahy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Why a binary repack rather than a source build

A source build was attempted in #497870 by @niklaskorz and closed with:

> The recently pushed refactored client has somewhat more complicated build requirements, so I'm unwilling to maintain this package for the time being.

I looked at reviving it and hit the same wall. `fluxer_desktop` now has a `workspace:*` dependency, so the `rootDir` approach in that PR no longer applies and the whole monorepo has to be fetched. `pnpm --filter=fluxer_desktop` keeps the install tractable (615 packages rather than 1979), but `scripts/build.mjs` then shells out to `cargo` against `tools/ci` to generate `src/common/BuildChannel.tsx`, and separately builds 22 local napi modules that are also Rust. Doing it properly means vendoring the workspace's 581-crate `Cargo.lock` alongside pnpm and electron-builder. I'm not signing up to maintain that, and a build with `FLUXER_SKIP_NATIVE=true` loses voice, video and screen capture, which is most of the point of the app.

### Why the canary channel

Upstream publishes two desktop channels out of the same pipeline, and both are live and moving: as of 2026-10-18, stable is at `2026.1018.223338` and canary at `2026.1018.223341`, cut three seconds apart, each shipping distinct artifacts with a real `sha256` in its release metadata.

This packages canary, the pre-release channel, as nixpkgs already does with `discord-canary` alongside `discord`. It is not a substitute for stable: stable belongs in its own `fluxer-bin`, which is #490554, and the two can land independently.

An earlier revision of this description argued that stable had been abandoned, since the stable endpoint had served 0.0.8 (2026-01-06) for seven months and returned `"sha256": null`. That stopped being true with the 2026-10-16 release — thanks @charludo for flagging it.

### Notes

`FLUXER_DISABLE_DESKTOP_FILE=1` is set in the FHS profile. Without it the app writes its own `.desktop` entry into `$XDG_DATA_HOME/applications` on every launch, with `Exec` pointing at the extracted AppImage contents. Those have no FHS environment and fail with "Could not start dynamically linked executable", and the entry shadows the one installed by this package, so launching from a desktop menu silently does nothing. Upstream provides this opt-out for packagers and still registers the `fluxer://` protocol handler when it is set.

The download host moved: `api.canary.fluxer.app/dl/...` now 302s to `pkgs.fluxer.com`. The package pins the final location directly.

`passthru.updateScript` reads upstream's release metadata endpoint (`https://pkgs.fluxer.com/desktop/canary/linux/<arch>/latest.json`), which serves the version and matching sha256 directly, so no fixed-output rebuild cycle is needed. Canary moves several times a day, so the version pinned here will drift from latest while the PR is open; that is expected, and the update script picks it up once merged.

The desktop entry inside the AppImage is `app.fluxer.FluxerDesktopCanary.desktop` and hardcodes an `/opt` path in both of its `Desktop Action` blocks, so three `Exec=` lines are rewritten, not one. `Icon=` and `StartupWMClass=` deliberately keep upstream's canary names: the former has to match the installed icon files, the latter the WM class the binary actually sets. Upstream ships only a 1024x1024 icon, which hicolor's index does not list, so some launchers never find it; the original is installed as-is and scaled down into the standard sizes alongside it.

x86_64-linux and aarch64-linux. Both AppImages come from the same upstream build and share a version. I built and ran x86_64-linux at `2026.1018.223341`. @Tomuus built and ran aarch64-linux on Asahi (kernel 7.1.5) at the earlier `2026.814.215154`; aarch64 has not been re-tested at the current version.

Renamed from `fluxer-canary` to `fluxer-canary-bin` per the request on the Fluxer NixOS server, which also matches the `-bin` convention for binary repacks and the naming in #490554.

Disclosure per the automation/AI policy: this package was written with Claude Code assisting (claude-opus-5). I reviewed every line, built and ran the result, and the commit carries an `Assisted-by:` trailer.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/552820
base-commit: 9298df729fb17547fe63571fd03edc041c0c7fea
