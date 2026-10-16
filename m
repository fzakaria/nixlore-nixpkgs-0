From: "Kihara777" <Kihara777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] obs-bilibili-stream: init at 2.1.5
Date: Fri, 16 Oct 2026 06:37:11 +0000
Message-ID: <574725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574725
X-GitHub-Login: Kihara777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `obs-bilibili-stream`, a Bilibili streaming plugin for OBS Studio, with a
dialog for managing streams. It uses Qt and registers its menu entry through
`obs-frontend-api`. Upstream: https://github.com/Zarosmm/obs-bilibili-stream

The licence is GPL-2.0-only: the project's own appstream metadata declares
`<project_license>GPL-2.0-only</project_license>`. The `LICENSE` file is the
stock GPLv2 text and `src/plugin-support.{h,c.in}` are the unmodified OBS plugin
template with its placeholders unfilled, so the "or any later version" wording
there is boilerplate rather than the author's grant.

Two notes on the package definition:

- `ENABLE_QT` and `ENABLE_FRONTEND_API` both default to OFF in upstream's
  `CMakeLists.txt`, while upstream's own `CMakePresets.json` turns them on, so
  both are passed here. Without `ENABLE_QT` the build cannot find the Qt headers
  (`QMenuBar: No such file or directory`); without `ENABLE_FRONTEND_API`
  libobs-frontend-api is missing from `NEEDED`.
- Upstream's CMake installs the plugin twice — into `lib/obs-plugins/` (the path
  the OBS wrapper reads) and into `obs-plugins/64bit/` (OBS's own default
  prefix). The second copy is dropped.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
        — no binary files: the package installs only a shared object and data
        files, so this was verified by loading it in its host instead (below).
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
        — `nixos/tests/obs-studio.nix` exercises `obs-studio` itself and the
        `wlrobs` / `obs-vkcapture` plugins; adding a new attribute under
        `obs-studio-plugins` does not affect it. Nothing in `nixos/tests` covers
        this plugin.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

### How the plugin was verified

The output layout is what the OBS wrapper expects:
`lib/obs-plugins/bilibili-stream-for-obs.so` plus
`share/obs/obs-plugins/bilibili-stream-for-obs/{config.json,locale/en-US.ini}`.

It was loaded in a real OBS Studio 32.2.2, wrapped through `wrapOBS` the way the
NixOS module does. OBS lists it under `Loaded Modules` and the plugin's own
`obs_module_load` returns success:
```
[obs-bilibili-stream] 插件版本: 2.1.5, commit: unknown
[obs-bilibili-stream] 插件加载成功
```
Repeated with `plugins = [ ]`: neither line appears.

### AI assistance disclosure

This contribution was produced with accessibility assistance from an AI agent,
disclosed as an `Assisted-by:` trailer on every commit.

**The text of this pull request description was itself drafted with that AI
assistance**, for accessibility reasons, and I reviewed and approved every
statement in it before posting — the automation/AI policy requires pull request
summaries to be disclosed separately from commits, so it is declared here
separately.

The final content was verified in three stages before submission:

1. **Local `nixpkgs-review`** — `nixpkgs-review rev 7ad149d4953e` reports
   `1 package added` / `1 package built`:
   `obs-studio-plugins.obs-bilibili-stream`, with `failed`, `broken`,
   `non-existent` and `blacklisted` all empty.
2. **Automated criteria** — the maintainer entry's insertion point keeps
   `maintainer-list.nix` in order (5308 → 5309 entries, still sorted); the built
   plugin exports `obs_module_load` and has `libobs-frontend-api.so.30` in
   `NEEDED`; and the runtime check above includes a counterexample arm.
3. **Manual confirmation** — the responsible person reviewed this contribution
   and authorised its submission.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574725
base-commit: 52a12bfc679e1930f1a043407935b7eddf55b999
