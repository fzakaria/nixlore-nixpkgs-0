From: "conao3" <conao3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] webwright: init at 0.1.0-unstable-2026-05-12
Date: Tue, 26 May 2026 04:51:29 +0000
Message-ID: <524310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524310
X-GitHub-Login: conao3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


[Webwright](https://github.com/microsoft/Webwright) is a small, MIT-licensed SWE-style web agent harness from Microsoft. It hands an LLM a terminal in which it can launch and inspect Playwright-controlled browser sessions to complete long-horizon web tasks. The agent loop is intentionally minimal (~1.5k LoC across the core, the Playwright environment, and the CLI), and the model backend layer is pluggable — OpenAI, Anthropic, and OpenRouter ship in tree, each in ~150–200 lines.

Upstream landed its initial public release on 2026-05-04 (per `README.md` § News) but does not yet cut tagged GitHub releases, so this PR pins the latest `main` commit (`1236f4d`, 2026-05-12). I went with the `<version>-unstable-<date>` form `0.1.0-unstable-2026-05-12` — `0.1.0` is the version field declared in upstream's `pyproject.toml`, and the date is the commit date of the pinned revision.

The packaging is a straightforward `buildPythonApplication` (pyproject, setuptools build backend) over the dependencies declared in upstream's `pyproject.toml`. All of them are already in nixpkgs (`httpx`, `jinja2`, `pydantic`, `pyyaml`, `rich`, `typer`, `playwright`, `python-dotenv`, `platformdirs`), no new Python modules needed.

One quirk worth flagging: `webwright/__init__.py` creates a global config directory at import time (`platformdirs.user_config_dir("mini-swe-webagent")` by default), which fails in the Nix sandbox where `HOME=/homeless-shelter`. Upstream exposes `MSWEBA_GLOBAL_CONFIG_DIR` as an override; I point it at `$TMPDIR/webwright-config` in `preInstallCheck` so that `pythonImportsCheck` can import the module. End users hitting writable HOMEs are unaffected.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] `pythonImportsCheck = [ "webwright" ]` runs during the build and passes.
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

## Functional verification (x86_64-linux)

Beyond `pythonImportsCheck`:

- `./result/bin/webwright --help` prints the typer-rendered help with the expected `--task` / `--start-url` / `--config` / `--debug` flags.
- Running the agent end-to-end requires both a Playwright browser binary on the host and an LLM API key (OpenAI / Anthropic / OpenRouter); this is not exercised in CI for the same reason `playwright` itself ships browser binaries out-of-band.

## Notes for reviewers

- Source pinned to `1236f4d` on `main`. Upstream has not produced GitHub releases yet; once they do, I will switch to the tagged ref in a follow-up.
- `meta.platforms = lib.platforms.unix`. The package is pure Python and should build on darwin too, but I do not have a Darwin host to verify.
- `meta.sourceProvenance` is intentionally left at its default (`fromSource`); no prebuilt artifacts are shipped.

---
Assisted-by: Claude Code:claude-opus-4-7[1m]

---
GitHub: https://github.com/NixOS/nixpkgs/pull/524310
base-commit: 11a439e687b9e1990cafb901367d0e7da150a730
