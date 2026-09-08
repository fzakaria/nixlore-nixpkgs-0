From: "larry0x" <larry0x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] discord: fix macOS "app is damaged" issue
Date: Tue, 08 Sep 2026 19:18:08 +0000
Message-ID: <561388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561388
X-GitHub-Login: larry0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #544338

### Root cause

Discord's `.app` carries a notarized Developer ID signature from Discord, Inc. Its sealed resource envelope covers everything below `Contents/`. However, currently the nixpkgs package extracts the native modules into `Contents/Resources/modules`, which invalidates the signature:
```console
$ codesign --verify --deep --strict Discord.app
Discord.app: a sealed resource is missing or invalid
file added: .../Contents/Resources/modules/discord_rpc/index.js
file added: .../Contents/Resources/modules/discord_arborium/index.js
[...]
```
### The fix

Extract the modules to `$out/share/<pname>/modules` instead of into the bundle.

With this, the signature verifies again, untouched:
```console
$ codesign --verify --deep --strict Discord.app
Discord.app: valid on disk
Discord.app: satisfies its Designated Requirement

$ spctl -a -t exec -vvv Discord.app
Discord.app: accepted
source=Notarized Developer ID
origin=Developer ID Application: Discord, Inc. (53Q6R32WPB)
```
## AI disclosure

The code change is written by Claude Opus 5. I reproduced the failure on my own machine, verified the fix works, and reviewed the diff and the reasoning. I have been running the patched package as my daily Discord.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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

`nixpkgs-review` on `aarch64-darwin`, 4 packages built: `discord`, `discord-canary`, `discord-development`, `discord-ptb`. Each places its modules under its own `share/<pname>/modules`, and each is accepted by `spctl`. Only `darwin.nix` changes, so Linux is unaffected.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/561388
base-commit: 92b25956429c167b7843d627dad5c02e016b9c8b
