From: "darkone-linux" <darkone-linux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] pypilot: init at 0.70
Date: Sat, 27 Jun 2026 11:01:59 +0000
Message-ID: <535993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535993
X-GitHub-Login: darkone-linux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [pypilot](http://pypilot.org/), a free autopilot for sailboats (SignalK +
NMEA), together with its two new Python dependencies that are not yet in
nixpkgs.

New packages:
- `pypilot` (`pkgs/by-name/py/pypilot`) — the autopilot application (daemon, web
  UI, HAT control head and wx GUI tools). Builds the SWIG C/C++ extensions
  (linebuffer / arduino_servo / ugfx / spireader).
- `python3Packages.rtimulib2` — IMU sensor-fusion `RTIMU` binding (pypilot fork).
- `python3Packages.pypilot-data` — shared data files pulled by pypilot as a git
  dependency upstream; split out so the build needs no network access.

Notes:
- Two small downstream patches are carried on pypilot (with comments): keep the
  control head idle when the LCD is disabled, and use the HTTP status code in the
  SignalK `request_access` flow.
- The git+https direct references in `pyproject.toml` are rewritten to plain
  names so they resolve to the nixpkgs Python packages.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux (via QEMU user-mode emulation)
  - [ ] aarch64-darwin
  - [ ] x86_64-darwin
- Tested, as applicable:
  - [ ] NixOS tests in nixos/tests.
  - [ ] Package tests at `passthru.tests`.
  - [ ] Tests in lib/tests or pkgs/test for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.
- [x] Follows the automation/AI policy.

Disclosure: drafted with AI assistance, reviewed/built/tested by the maintainer,
who takes responsibility for the change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/535993
base-commit: f45c706cd74b36e26e0bbbcf4b9926378b84ebbd
