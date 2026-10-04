From: "zibaone" <zibaone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kodiPackages.sendtokodi: 0.9.924 -> 0.10.0
Date: Sun, 04 Oct 2026 21:58:29 +0000
Message-ID: <570301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570301
X-GitHub-Login: zibaone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_Apologies for the initial submission not following the PR template. Thanks @RossSmyth and @aanderse for the guidance — the description below now follows the template, and the guidelines (incl. the automation/AI policy) have been reviewed before re-opening._

sendtokodi v0.10.0 re-architected the add-on around yt-dlp and added a **`system` yt-dlp source**: instead of vendoring yt-dlp, the add-on can now import a distribution-provided `yt_dlp`. This PR wires the packaged yt-dlp into that source.

The packaged 0.9.924 predates this rework: its patches no longer apply and it can no longer resolve many sites.

### Changes

- Bump to v0.10.0; drop the obsolete `use-yt-dlp-only.patch`.
- Wire the `system` source: expose the packaged yt-dlp and its challenge-solver scripts (`yt-dlp-ejs`) as `lib/yt_dlp` / `lib/yt_dlp_ejs` with `passthru.pythonPath = "lib"` (the `script.module.*` mechanism).
- Default `ytdlp_source = "system"` and `deno_autodownload = false` so the defaults work with no runtime downloads (the packaged yt-dlp carries the solver scripts and a baked-in Deno path, see #466381). Both are plain `settings` values, easy to flip if you prefer the upstream defaults.
- Add `passthru.updateScript` via nix-update (`addonUpdateScript` does not apply: the add-on is not distributed through mirrors.kodi.tv).

### Testing (x86_64-linux)

- `kodiPackages.sendtokodi` builds; `lib/yt_dlp` / `lib/yt_dlp_ejs` point at the packaged yt-dlp / solver.
- `kodi.withPackages (p: [ p.sendtokodi p.inputstream-adaptive ])`, headless end-to-end (no Deno on `PATH`; the packaged yt-dlp provides its own Deno): resolves with the packaged yt-dlp — `Using system yt-dlp 2026.08.19` — and plays (DASH 1080p, streams 137+140), with no runtime downloads.
- For DASH streams, install `kodiPackages.inputstream-adaptive` alongside.
- Also exercised interactively on a live desktop session (windowed Kodi 21.3, same package, PipeWire audio): the settings dialog shows the new defaults (`yt-dlp source: system`; Deno auto-update off, "Installed Deno version: not installed"), and playback works end-to-end with audio, including a full play-through to end-of-stream.
- `nixpkgs-review pr 570301` (x86_64-linux): 1 package built — `kodiPackages.sendtokodi` (evaluated via the PR's CI eval, built against the PR head `6215159`).

### References

- Upstream `system` source: sendtokodi [PR #185](https://github.com/firsttris/plugin.video.sendtokodi/pull/185) / [PR #186](https://github.com/firsttris/plugin.video.sendtokodi/pull/186) (by @zibaone).
- Deno was resolved centrally in yt-dlp: #466006 → #466381 (baked-in Deno path; #466014 rejected).
- Upstream changes since 0.9.924: [compare v0.9.924...v0.10.0](https://github.com/firsttris/plugin.video.sendtokodi/compare/v0.9.924...v0.10.0).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`. (Kodi add-on: no such binary files; runtime was exercised by the end-to-end tests above.)
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

## Automation/AI disclosure

Per the [automation/AI policy]: this change — package file, commit message and this description — was developed with the assistance of an LLM-based tool (**Hermes Agent**, primary model `deepseek-v4.1-flash`). It was reviewed, tested and is submitted by me (@zibaone), who is responsible for it and can answer questions about it. Testing was scripted (headless Kodi, driven over JSON-RPC) and reproducible; scripts available on request. The commit carries an `Assisted-by:` trailer.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/570301
base-commit: ff1829b38c005d0f164f535232efbe7f96631f31
