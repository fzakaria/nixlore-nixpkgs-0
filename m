From: "vollate" <vollate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gui-for-singbox: 1.21.0 -> 1.23.2
Date: Thu, 30 Apr 2026 14:25:25 +0000
Message-ID: <515082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515082
X-GitHub-Login: vollate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  Upstream changelog: https://github.com/GUI-for-Cores/GUI.for.SingBox/releases/tag/v1.23.2

  Also carries two patches on top of the upstream source:

  - `xdg-path-and-restart-patch.patch` — routes user config / kernel
    working dir under `$XDG_CONFIG_HOME/GUI.for.SingBox/` on Linux
    instead of `$out` (which is read-only), and makes RestartApp use
    `os.Executable()` so the wrapped nix-store path is respected.
  - `frontend-runtime-path.patch` — threads the XDG config path through
    to the frontend so the sing-box working directory and PID file
    resolve to a writable location at runtime.
  - Add `wrapGAppsHook3` and `glib-networking` to make sure the gtkwebkit handle network request correctly and fix the abnormal webview display due to missing gtk schema settings

  I have tested it on my `NixOS 26.05 (Yarara) x86_64` and it works perfectly.
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/515082
base-commit: 704ae05d3f16170cfce3438de69e3f6fd0371f3f
