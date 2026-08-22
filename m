From: "AGuyMarc" <AGuyMarc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lsdisplay: init at 0.2.5; lsgpus: init at 0.2.6
Date: Sat, 22 Aug 2026 11:48:13 +0000
Message-ID: <555371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555371
X-GitHub-Login: AGuyMarc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds two small, self-contained CLI utilities by the same author (me, Guy-Marc Aprin, the maintainer):

- **lsdisplay** — lists connected displays (EDID make/model/serial, resolution,
  refresh rate, ASCII layout diagram). Works on X11 (`xrandr`) and Wayland
  (`kscreen-doctor`, `wlr-randr`), speaks `--json`. Like `lsusb`/`lspci`, but for
  screens.
- **lsgpus** — lists GPUs (vendor, model, driver, NVIDIA/AMD stats when available,
  monitor↔GPU mapping via EDID, a real-time `--watch` view). Like `lscpu`, but for
  graphics cards.

Both are single-file, pure-Python 3 programs with **no runtime dependencies** — they
only read external tools (`xrandr`, `nvidia-smi`, `rocm-smi`, sysfs…) when those are
present. They are already published on PyPI, Debian, Fedora (COPR), openSUSE (OBS) and
the AUR.

**Packaging notes**
- `buildPythonApplication` + `fetchPypi` (immutable sdists).
- For `lsgpus` the importable module is `lsgpu`, while the installed binary is `lsgpus`
  (the `lsgpu` name is already taken by `igt-gpu-tools`).
- The embedded `unittest` suite runs at build time; it is headless-safe (it self-invokes
  `--help`/`--version` and mocks the rest — no X server or GPU required).
- No man page: it is not shipped in the PyPI sdist. It can be added later via
  `fetchFromGitHub` if preferred.

> I don't currently have a Nix environment on my machine, so I could not run a local
> `nix-build` / `nixpkgs-review`. The derivations are trivial pure-Python apps; I'm
> relying on ofborg to evaluate and build, and I'll gladly iterate on any review feedback.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is sandboxing enabled in `nix.conf`?
- [ ] Tested, as applicable:
  - [ ] `nixpkgs-review` (no local Nix — see note above; relying on ofborg)
  - [x] Upstream test suite passes; packages already build on PyPI/Debian/Fedora/openSUSE/AUR
- [ ] Tested basic functionality of all binary files (in `./result/bin/`)
- [x] Added the packages under `pkgs/by-name/ls/` (auto-discovered)
- [x] Added myself to `maintainers/maintainer-list.nix`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/555371
base-commit: 6f0277a4d511a434576503077c6846e76389cda1
