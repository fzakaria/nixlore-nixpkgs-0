From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dotnet: use brotli from nixpkgs instead of vendored copy
Date: Mon, 26 Oct 2026 14:30:55 +0000
Message-ID: <579247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579247
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #578375.

The .NET source build bundles a copy of the `brotli` decoder in `src/runtime/src/native/external/brotli`. After this change, an update of `brotli` in nixpkgs also updates the decoder of .NET. Thus the fix of `CVE-2026-111497` comes with `brotli` 1.2.1 (#577208), which is in `staging`.

This change fixes:
- crossmacro
- dotnetCorePackages.dotnet_10.vmr
- dotnetCorePackages.dotnet_10_0_4xx.vmr
- dotnetCorePackages.dotnet_11.vmr
- dotnetCorePackages.dotnet_9.vmr
- helion
- lumafly
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Host-linux-x64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Host-linux-x64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Host-linux-x64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Runtime-NativeAOT-linux-x64
- dotnetCorePackages.dotnet_10_0_4xx.packages.Microsoft-NETCore-App-Runtime-NativeAOT-linux-x64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Runtime-NativeAOT-linux-x64
- officecli
- rockstarlang
- dotnetCorePackages.dotnet_9.packages.runtime-linux-x64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10_0_4xx.packages.runtime-linux-x64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10.packages.runtime-linux-x64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_9.packages.runtime-linux-x64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_8.vmr
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Crossgen2-linux-x64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Host-linux-x64
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Host-linux-x64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Runtime-linux-x64
- dotnetCorePackages.dotnet_11.packages.runtime-linux-x64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_8.packages.runtime-linux-x64-Microsoft-NETCore-DotNetAppHost

Note, there are 7 more .NET packages that will likely need a separate fix:
- naps2: ships its own .NET Core 2.1 native library through deps.json
- melonloader-installer, pupdate, tkmm: single-file bundles; nothing visible to the scanner before or after, needs further examination
- powershell and the cwtools vscode extension: they do not rebuild with this change at all, their runtime does not come from the source SDK.
- slsk-batchdl: downloads older Microsoft runtime packs from NuGet, the copy comes from there.

> [!NOTE]
> **AI Disclosure**: Claude Code made the code change, the commit message and the first version of this pull request description, with [patchix](https://github.com/antimemes/patchix). Claude Code used Claude Opus 5.5. This pull request description is written in ASD-STE100 (Simplified Technical English), examined with [memelint](https://github.com/antimemes/memelint) in `strict` mode. As the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) requires, I established confidence in this output: by manual review of the code change and of this description, and with the verification tooling that this description discloses.

### Test

See https://gist.github.com/irgolic/1a4d2c41462be01a97a9765316bafb34 for the test outputs; they were too long to fit in the PR description.

Before the change, the scanner finds the bundled decoder in `libSystem.IO.Compression.Native.so` and `singlefilehost`. After the change, these files import `libbrotlidec.so` of nixpkgs.

After the change, the scanner shows two files as copies with an unknown version. `System.IO.Compression.Brotli.dll` is a .NET assembly with no native code: it has only the names of the native functions. `libSystem.IO.Compression.Native.a` of NativeAOT has only `pal_zlib.c.o` and `entrypoints.c.o`. `nm` shows references to the `brotli` functions, but no definition.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/579247
base-commit: 46337987f8fb15bc3b4a934b4ae2dc0af49fc2ad
