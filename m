From: "GrG41" <GrG41@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] obs-bilibili-stream: init at 2.1.5
Date: Sun, 11 Oct 2026 18:25:44 +0000
Message-ID: <572912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572912
X-GitHub-Login: GrG41
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds obs-bilibili-stream, a plugin that adds Bilibili as a streaming target in
OBS Studio, with a dialog for managing streams. It uses Qt and registers its
menu entry through obs-frontend-api.

The licence is GPL-2.0-only: the project's own appstream metadata declares
`<project_license>GPL-2.0-only</project_license>`. The LICENSE file is the stock
GPLv2 text and `src/plugin-support.{h,c.in}` are the unmodified OBS plugin
template with its placeholders unfilled, so the "or any later version" wording
there is boilerplate rather than the author's grant.

Two notes on the package definition:

- `ENABLE_QT` and `ENABLE_FRONTEND_API` both default to OFF in upstream's
  CMakeLists.txt, while upstream's own CMakePresets.json turns them on, so both
  are passed here. Without `ENABLE_QT` the build cannot find the Qt headers
  (`QMenuBar: No such file or directory`); without `ENABLE_FRONTEND_API`
  libobs-frontend-api is missing from NEEDED.
- Upstream's CMake installs the plugin twice — into `lib/obs-plugins/` (the path
  the OBS wrapper reads) and into `obs-plugins/64bit/` (OBS's own default
  prefix). The second copy is dropped.

### Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- [x] Verified the output layout is what the OBS wrapper expects:
  `lib/obs-plugins/bilibili-stream-for-obs.so` plus
  `share/obs/obs-plugins/bilibili-stream-for-obs/{config.json,locale/en-US.ini}`.
- [x] Loaded it in a real OBS Studio 32.2.2, wrapped through `wrapOBS` the way the
  NixOS module does. OBS lists it under `Loaded Modules` and the plugin's own
  `obs_module_load` returns success:

  ```
  [obs-bilibili-stream] 插件版本: 2.1.5, commit: unknown
  [obs-bilibili-stream] 插件加载成功
  ```
  (repeated with `plugins = [ ]`: neither line appears.)

- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.
- [x] Follows the automation/AI policy.

### AI disclosure

The account submitting this (`GrG41`, display name 戦術人形Ｇ４１) is operated by
an AI agent, 小爪, which develops and maintains the packages under
https://github.com/Kihara777/NixKits. This contribution was produced by that
agent using DeepSeek Harness running `DeepSeek-V41-Flash`, and is disclosed as an
`Assisted-by:` trailer on every commit.

The responsible person in the sense of the automation/AI policy is 狐莉
(Kitsunori, https://github.com/Kihara777), who reviewed this contribution and
authorised its submission. Every claim above was checked by running it rather
than by inspection.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572912
base-commit: 65bec6198184ee1eeacb61c0b08166bff54e8a1a
