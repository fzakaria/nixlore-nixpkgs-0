From: "l3n4k4" <l3n4k4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dotbrowser: init at 0.5.0
Date: Mon, 27 Apr 2026 09:19:32 +0000
Message-ID: <513945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513945
X-GitHub-Login: l3n4k4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [dotbrowser](https://github.com/xom11/dotbrowser), a small CLI that manages browser settings (Brave, Vivaldi, Microsoft Edge) as TOML dotfiles — keyboard shortcuts, general Preferences, and force-installed PWAs. Stdlib-only, no runtime dependencies.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Upstream pytest suite runs in the sandbox via `pytestCheckHook` (184 passed, 3 skipped, 2 deselected — the deselected pair touches the user's real on-disk Brave profile).
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of `./result/bin/dotbrowser` (`--version`, `--help`, `brave init`).
- [x] `nixpkgs-vet --base . .` validates successfully.
- [x] `nixfmt --check` clean.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md).

## Notes

- Upstream is stdlib-only, so the only build-system input is `hatchling`.
- `meta.platforms = unix ++ windows` because dotbrowser supports Linux, macOS, and Windows; `winreg` (Windows-only) is imported conditionally.
- Adding myself (`l3n4k4`) as the package maintainer.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/513945
base-commit: 25fa181e66ea4becdebde241717ddc8088760909
