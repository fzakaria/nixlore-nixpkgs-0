From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ilspycmd: 9.1 -> 11.2
Date: Thu, 29 Oct 2026 21:48:53 +0000
Message-ID: <580697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580697
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updated to the latest release

dotnet updated from 8 to `combinedPackages` of 10 and 11

added git to build deps and made a deep clone with `.git` left so that the version is set properly, otherwise it warns you that there's a newer one:
```
You are not using the latest version of the tool, please update.
Latest version is '11.2.0.10050' (yours is '11.2.0.0')
```
added `--force-evaluate` to `dotnetRestoreFlags` as without it I was getting this error:
```
Running phase: configurePhase
Executing dotnetConfigureHook
  Determining projects to restore...
/build/source/ICSharpCode.Decompiler/ICSharpCode.Decompiler.csproj : error NU1004: The project's runtime identifiers have changed from. Project's runtime identifiers: linux-x64, lock file's runtime identifiers any;linux-x64;osx-arm64;win-arm64;win-x64.The packages lock file is inconsistent with the project dependencies so restore can't be run in locked mode. Disable the RestoreLockedMode MSBuild property or pass an explicit --force-evaluate option to run restore to update the lock file. [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj : error NU1004: The project's runtime identifiers have changed from. Project's runtime identifiers: linux-x64, lock file's runtime identifiers .The packages lock file is inconsistent with the project dependencies so restore can't be run in locked mode. Disable the RestoreLockedMode MSBuild property or pass an explicit --force-evaluate option to run restore to update the lock file.
/build/source/ICSharpCode.ILSpyX/ICSharpCode.ILSpyX.csproj : error NU1004: The project's runtime identifiers have changed from. Project's runtime identifiers: linux-x64, lock file's runtime identifiers any;linux-x64;osx-arm64;win-arm64;win-x64.The packages lock file is inconsistent with the project dependencies so restore can't be run in locked mode. Disable the RestoreLockedMode MSBuild property or pass an explicit --force-evaluate option to run restore to update the lock file. [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.BamlDecompiler/ICSharpCode.BamlDecompiler.csproj : error NU1004: The project's runtime identifiers have changed from. Project's runtime identifiers: linux-x64, lock file's runtime identifiers any;linux-x64;osx-arm64;win-arm64;win-x64.The packages lock file is inconsistent with the project dependencies so restore can't be run in locked mode. Disable the RestoreLockedMode MSBuild property or pass an explicit --force-evaluate option to run restore to update the lock file. [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
  Failed to restore /build/source/ICSharpCode.Decompiler/ICSharpCode.Decompiler.csproj (in 87 ms).
  Failed to restore /build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj (in 87 ms).
  Failed to restore /build/source/ICSharpCode.BamlDecompiler/ICSharpCode.BamlDecompiler.csproj (in 87 ms).
  Failed to restore /build/source/ICSharpCode.ILSpyX/ICSharpCode.ILSpyX.csproj (in 87 ms).
  Restored /build/source/ICSharpCode.Decompiler.Generators/ICSharpCode.Decompiler.Generators.csproj (in 233 ms).
```
also found this issue from grepping for the flag in nixpkgs, found it used in `everest`: https://github.com/NixOS/nixpkgs/issues/454432

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/580697
base-commit: 0b9285242ba3763f8efee31a4c4ca0af3452e86d
