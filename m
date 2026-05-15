From: "Confused-Engineer" <Confused-Engineer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] apps2samsung: init at 2.8.2
Date: Fri, 15 May 2026 00:57:16 +0000
Message-ID: <520288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520288
X-GitHub-Login: Confused-Engineer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [Apps2Samsung](https://github.com/Apps2Samsung/Apps2Samsung), which side-loads applications onto Samsung devices running Tizen OS — Jellyfin, Moonlight, Moonfin, Litefin, the community package catalogue and arbitrary `.wgt` files. It handles device discovery and Samsung developer certificate provisioning, so Tizen Studio or manual sideloading is not needed.

This PR previously proposed the same application under its old name, `jellyfin2samsung`, and later as a binary repackage of 2.7.1. Following review feedback it is now built from source and on 2.8.2.

## Packaging notes

- **Built from source** with `buildDotnetModule` against .NET 10; NuGet dependencies are locked in `deps.json` (regenerate with `nix-build -A apps2samsung.fetch-deps`).
- **No FHS environment.** Earlier versions downloaded and executed a prebuilt Tizen `sdb` binary at runtime, which required one. Since upstream #549 the SDB protocol runs in-process via `TizenSdb.Core`, and logs and downloads go to `$XDG_STATE_HOME` / `$XDG_CACHE_HOME`, so the app runs fine from the read-only store.
- **Auto-updater disabled.** Upstream only disables its self-updater for installs under `/usr` or `/opt`; `postPatch` adds `/nix/store` to that check so it doesn't try to replace the store path.
- **esbuild from nixpkgs.** The bundled prebuilt esbuild is linux-x64 only and ships without the executable bit; it is replaced with a symlink to nixpkgs' `esbuild`, which also makes it work on aarch64.
- `arp` (`net-tools`) and `xdg-open` (`xdg-utils`) are added to the wrapper's `PATH`.

## Testing

Built and run on x86_64-linux against master: the GUI launches, a network scan finds the TV, and Jellyfin was installed successfully onto a Samsung TV (signed with a Samsung account certificate). aarch64-linux evaluates but I have no hardware to test it on.

  nixpkgs-review: ✅ 1 package built on x86_64-linux

- apps2samsung

Thanks to @schembriaiden for the from-source suggestion; they are added as a co-maintainer.

## Disclosure

Per the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy): the packaging expression was written with the assistance of Claude Code, as disclosed by the `Assisted-by:` trailer on the package commit. This description was also partially drafted with it. I have reviewed both, and have built, run and used the resulting package myself. Thank you again Schembri.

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
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/520288
base-commit: c43c24bafdd1c53fb02113138c33530ef2ab0a1d
