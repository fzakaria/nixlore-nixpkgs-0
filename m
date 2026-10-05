From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/comfyui: add an extraPackages option and drop withManager
Date: Mon, 05 Oct 2026 06:20:25 +0000
Message-ID: <570398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570398
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.comfyui` gains a generic `extraPackages` option. It replaces the `withManager` package argument, which is removed.
```nix
{
  services.comfyui.extraPackages = python3Packages: with python3Packages; [ comfyui-manager ];
}
```
The package `withManager` pulled in is now simply `python3Packages: [ comfyui-manager ]`.

Custom nodes that need extra Python dependencies can declare them here — any node whose runtime imports are not part of ComfyUI's own `appDependencies`.

## Why `withManager` is removed

It never did anything on its own: it appended `comfyui-manager` to ComfyUI's Python environment, but nothing passed `--enable-manager`, so the manager was never activated. It also hardcoded a single package.

It was added after the 26.05 release and never appeared in one, so no release note is needed.

## Modelled on existing modules

Both the option and its wording follow `services.home-assistant`: the same `functionTo (listOf package)` type, `_: [ ]` default and `python3Packages: with python3Packages; [ … ]` example form. `finalPackage` likewise takes the four attributes of `services.home-assistant.finalPackage` — `type`, `internal`, `readOnly`, `default = package`. (The `programs/*` modules use `visible = false` instead; both keep the option out of the manual, and `internal = true` better signals that it exists only for the module's own `ExecStart`/`preStart` and its test.)

## `finalPackage` and `ExecStart`

`extraPackages` is injected by overriding the package, so the service has to run that overridden package: `ExecStart` and the `preStart` data-directory copy used `cfg.package`, which would make the override a no-op. The overridden package is exposed as `services.comfyui.finalPackage` and used in both places.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/570398
base-commit: 0358848b79f325593805ded6f23ea1d5e9aea101
