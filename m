From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] flet-client-flutter: 0.80.0 -> 0.85.3
Date: Sat, 11 Jul 2026 12:27:25 +0000
Message-ID: <540737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540737
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `flet-client-flutter` from 0.80.0 to 0.85.3 and unbreak the related Python packages.

- `dart.rive_native`: init package-source-builder (vendor Linux prebuilts offline; CMake previously ran `dart run rive_native:setup` over the network)
- `flet-client-flutter`: 0.80.0 → 0.85.3, Flutter 3.38 → 3.41, `updateScript` ignores prerelease tags via `allowedVersions`
- `python3Packages.flet{,-cli,-desktop,-web}`: unbreak — setuptools packaging, version pins, upstream-aligned deps, `uvicorn[standard]` for web, unit tests only

Changelog: https://github.com/flet-dev/flet/releases/tag/v0.85.3

Related: supersedes stale r-ryantm draft path in #421041 for a newer client version.

Assisted-by: Grok Build (xAI Grok) — also as commit trailers. Manually reviewed, built (`flet-client-flutter`, `python3Packages.flet{,-cli,-desktop,-web}`; flet pytest 210 passed), and exercised the upstream Trolli example (`flet run`, web on port 8000).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/540737
base-commit: 3dc3cf6e45044a6d88341cc4482f485c562a67a9
