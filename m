From: "ncaq" <ncaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fsautocomplete: 0.83.0 -> 0.86.1
Date: Fri, 06 Nov 2026 12:41:50 +0000
Message-ID: <583998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583998
X-GitHub-Login: ncaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ionide/FsAutoComplete/compare/v0.83.0...v0.86.1

Changelog: https://github.com/ionide/FsAutoComplete/releases/tag/v0.86.1

Since 0.86.0 upstream targets `net10.0` only and requires the .NET 10 SDK,
because FSharp.Analyzers.SDK 0.38+ targets .NET 10 and analyzers are hosted in-process.
This PR switches `dotnet-sdk` and `dotnet-runtime` to `dotnetCorePackages.sdk_10_0` accordingly.
This also moves the package off .NET 8,
whose support ends on 2026-11-11.

The project file now declares a single `TargetFramework`,
so the `substituteInPlace` that collapsed `TargetFrameworks` is no longer needed and is removed.

Note for users: the wrapper keeps `useDotnetFromEnv = true`,
so the `dotnet` on `PATH` must provide the .NET 10 runtime for fsautocomplete to start.
Projects pinned to an older SDK via `global.json` still load as long as that SDK is installed too,
matching the upstream README.

LLM usage disclosure (per the automation/AI policy): Claude Code (claude-fable-5-1) assisted with
researching upstream SDK requirements, editing `package.nix`, and drafting the commit message and
this PR description. `deps.json` and the source hash were regenerated with `nix-update`.
I reviewed the changes and ran the build and `passthru.tests.version` locally myself.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583998
base-commit: c42e1cf4845d9b810e356b0c2bd1e6d49feb5a5a
