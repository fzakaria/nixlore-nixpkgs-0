From: "krishnans2006" <krishnans2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zed-wakatime-ls: init at 0.1.10
Date: Tue, 21 Apr 2026 14:15:35 +0000
Message-ID: <512098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512098
X-GitHub-Login: krishnans2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This packages the `wakatime-ls` subfolder of [wakatime/zed-wakatime](https://github.com/wakatime/zed-wakatime), which provides the `wakatime-ls` binary. This allows the WakaTime extension in Zed to successfully start when `nix-ld` is not enabled, by giving Zed a locally-installed executable to use instead of trying to auto-download one.

The auto-download will fail with this error (as noted [here](https://github.com/wakatime/zed-wakatime/issues/55)):
```nix
Language server wakatime:

initializing server wakatime, id 4
-- stderr--
Could not start dynamically linked executable: /home/haruki/.local/share/zed/extensions/work/wakatime/wakatime-ls-v0.1.9/wakatime-ls
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```
This package follows a similar packaging style to [zed-discord-presence](https://github.com/bddvlpr/nixpkgs/blob/master/pkgs/by-name/ze/zed-discord-presence/package.nix), which also solves a similar problem.

A snippet of how this can be used can be found [here](https://github.com/krishnans2006/nixos-config/blob/cc30ed8023b22661caf9e4bbae388b3ae3b75f1d/modules/packages/zed-editor.nix#L24), and is also noted in the comments of the package source.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/512098
base-commit: 6934ea95fb3a14d3ae349d07809720c206405eb0
