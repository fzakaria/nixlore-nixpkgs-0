From: "helgeu" <helgeu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bicep: fix build on aarch64-darwin
Date: Wed, 28 Oct 2026 07:25:47 +0000
Message-ID: <579953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579953
X-GitHub-Login: helgeu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the `bicep` build on aarch64-darwin. Resolves #565350.

Two independent problems, both darwin-only:

1. **protoc is x86_64-only.** `Grpc.Tools` (2.83.0 in the current lock) only ships `tools/macosx_x64/protoc` and `grpc_csharp_plugin`, so without Rosetta the build stops with `error MSB6003 ... Bad CPU type in executable`. `Grpc.Tools` reads `PROTOBUF_PROTOC` and `GRPC_PROTOC_PLUGIN` before it uses its bundled binaries, so point them at the nixpkgs `protobuf` and `grpc` builds.
2. **Culture-dependent test.** On macOS, .NET reads the culture from the system region (via Core Foundation) and ignores `LANG`/`LC_ALL`. On a host with a comma decimal separator, `DeploymentRendererTests.Basic_formatting_works` renders `0,3s` and fails against the expected `0.3s`. The same failure shows in the aarch64-darwin `nixpkgs-review` on #579239. Set `DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=1` in `preCheck` only. Setting it for the whole build makes the `GeneratedRegex` source generator fail (SYSLIB1042).

Both changes are guarded by `stdenv.hostPlatform.isDarwin`. On Linux both are empty, so `bicep` rebuilds there once with no change in behaviour.

Results on aarch64-darwin (sandbox off, no Rosetta):

| Build | Result |
|---|---|
| master | fails: MSB6003 Bad CPU type (protoc) |
| protoc fix only | fails: `0,3s` vs `0.3s` |
| this PR | builds, `Bicep.Cli.UnitTests` 74/74 pass, `bicep --version` runs; `bicep-lsp` also builds |

**AI disclosure:** I used OpenCode (claude-opus-5.5) to investigate the failures, run the test builds, and draft the change, commit message and this description. The commit carries an `Assisted-by:` trailer. The fix is the same as an overlay I have used on my own machine for some time. I have reviewed the change and the test results myself.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/579953
base-commit: 81fb2882a02c6c6afcda52943679d21f6ab32479
