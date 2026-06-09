From: "stevecheckoway" <stevecheckoway@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yafc-ce: fails to launch on aarch64-darwin
Date: Tue, 09 Jun 2026 20:41:30 +0000
Message-ID: <530072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530072
X-GitHub-Login: stevecheckoway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

`yafc-ce` includes several libraries and these libraries link to other libraries which are expected to be in `/opt/homebrew`. This causes the executable, `yafc`, to fail to launch.
```console
$ yafc
Unhandled exception. System.DllNotFoundException: Unable to load shared library 'libSDL2_ttf.dylib' or one of its dependencies. In order to help diagnose loading problems, consider setting the DYLD_PRINT_LIBRARIES environment variable:
dlopen(/nix/store/n32qgvhfaqhhd1k34sk30cjmbsi5zpiz-yafc-ce-2.18.1/lib/yafc-ce/libSDL2_ttf.dylib, 0x0001): Library not loaded: /opt/homebrew/opt/freetype/lib/libfreetype.6.dylib
  Referenced from: <AC1AC555-6376-3883-B3D6-3CB546E43330> /nix/store/n32qgvhfaqhhd1k34sk30cjmbsi5zpiz-yafc-ce-2.18.1/lib/yafc-ce/libSDL2_ttf.dylib
  Reason: tried: '/opt/homebrew/opt/freetype/lib/libfreetype.6.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/opt/homebrew/opt/freetype/lib/libfreetype.6.dylib' (no such file), '/opt/homebrew/opt/freetype/lib/libfreetype.6.dylib' (no such file)
dlopen(/nix/store/mlcxfd2awbavf4x2x5i3jdxk6nsjslgi-dotnet-runtime-8.0.27/share/dotnet/shared/Microsoft.NETCore.App/8.0.27/libSDL2_ttf.dylib, 0x0001): tried: '/nix/store/mlcxfd2awbavf4x2x5i3jdxk6nsjslgi-dotnet-runtime-8.0.27/share/dotnet/shared/Microsoft.NETCore.App/8.0.27/libSDL2_ttf.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/mlcxfd2awbavf4x2x5i3jdxk6nsjslgi-dotnet-runtime-8.0.27/share/dotnet/shared/Microsoft.NETCore.App/8.0.27/libSDL2_ttf.dylib' (no such file), '/nix/store/mlcxfd2awbavf4x2x5i3jdxk6nsjslgi-dotnet-runtime-8.0.27/share/dotnet/shared/Microsoft.NETCore.App/8.0.27/libSDL2_ttf.dylib' (no such file)
dlopen(libSDL2_ttf.dylib, 0x0001): Library not loaded: /opt/homebrew/opt/freetype/lib/libfreetype.6.dylib
  Referenced from: <AC1AC555-6376-3883-B3D6-3CB546E43330> /nix/store/n32qgvhfaqhhd1k34sk30cjmbsi5zpiz-yafc-ce-2.18.1/lib/yafc-ce/libSDL2_ttf.dylib
  Reason: tried: '/opt/homebrew/opt/freetype/lib/libfreetype.6.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/opt/homebrew/opt/freetype/lib/libfreetype.6.dylib' (no such file), '/opt/homebrew/opt/freetype/lib/libfreetype.6.dylib' (no such file)
dlopen(/nix/store/n32qgvhfaqhhd1k34sk30cjmbsi5zpiz-yafc-ce-2.18.1/lib/yafc-ce/liblibSDL2_ttf.dylib, 0x0001): tried: '/nix/store/n32qgvhfaqhhd1k34sk30cjmbsi5zpiz-yafc-ce-2.18.1/lib/yafc-ce/liblibSDL2_ttf.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/n32qgvhfaqhhd1k34sk30cjmbsi5zpiz-yafc-ce-2.18.1/lib/yafc-ce/liblibSDL2_ttf.dylib' (no such file), '/nix/store/n32qgvhfaqhhd1k34sk30cjmbsi5zpiz-yafc-ce-2.18.1/lib/yafc-ce/liblibSDL2_ttf.dylib' (no such file)
dlopen(/nix/store/mlcxfd2awbavf4x2x5i3jdxk6nsjslgi-dotnet-runtime-8.0.27/share/dotnet/shared/Microsoft.NETCore.App/8.0.27/liblibSDL2_ttf.dylib, 0x0001): tried: '/nix/store/mlcxfd2awbavf4x2x5i3jdxk6nsjslgi-dotnet-runtime-8.0.27/share/dotnet/shared/Microsoft.NETCore.App/8.0.27/liblibSDL2_ttf.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/mlcxfd2awbavf4x2x5i3jdxk6nsjslgi-dotnet-runtime-8.0.27/share/dotnet/shared/Microsoft.NETCore.App/8.0.27/liblibSDL2_ttf.dylib' (no such file), '/nix/store/mlcxfd2awbavf4x2x5i3jdxk6nsjslgi-dotnet-runtime-8.0.27/share/dotnet/shared/Microsoft.NETCore.App/8.0.27/liblibSDL2_ttf.dylib' (no such file)
dlopen(liblibSDL2_ttf.dylib, 0x0001): tried: 'liblibSDL2_ttf.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OSliblibSDL2_ttf.dylib' (no such file), '/usr/lib/liblibSDL2_ttf.dylib' (no such file, not in dyld cache), 'liblibSDL2_ttf.dylib' (no such file)
dlopen(/nix/store/n32qgvhfaqhhd1k34sk30cjmbsi5zpiz-yafc-ce-2.18.1/lib/yafc-ce/libSDL2_ttf.dylib.dylib, 0x0001): tried: '/nix/store/n32qgvhfaqhhd1k34sk30cjmbsi5zpiz-yafc-ce-2.18.1/lib/yafc-ce/libSDL2_ttf.dylib.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/n32qgvhfaqhhd1k34sk30cjmbsi5zpiz-yafc-ce-2.18.1/lib/yafc-ce/libSDL2_ttf.dylib.dylib' (no such file), '/nix/store/n32qgvhfaqhhd1k34sk30cjmbsi5zpiz-yafc-ce-2.18.1/lib/yafc-ce/libSDL2_ttf.dylib.dylib' (no such file)
dlopen(/nix/store/mlcxfd2awbavf4x2x5i3jdxk6nsjslgi-dotnet-runtime-8.0.27/share/dotnet/shared/Microsoft.NETCore.App/8.0.27/libSDL2_ttf.dylib.dylib, 0x0001): tried: '/nix/store/mlcxfd2awbavf4x2x5i3jdxk6nsjslgi-dotnet-runtime-8.0.27/share/dotnet/shared/Microsoft.NETCore.App/8.0.27/libSDL2_ttf.dylib.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/mlcxfd2awbavf4x2x5i3jdxk6nsjslgi-dotnet-runtime-8.0.27/share/dotnet/shared/Microsoft.NETCore.App/8.0.27/libSDL2_ttf.dylib.dylib' (no such file), '/nix/store/mlcxfd2awbavf4x2x5i3jdxk6nsjslgi-dotnet-runtime-8.0.27/share/dotnet/shared/Microsoft.NETCore.App/8.0.27/libSDL2_ttf.dylib.dylib' (no such file)
dlopen(libSDL2_ttf.dylib.dylib, 0x0001): tried: 'libSDL2_ttf.dylib.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OSlibSDL2_ttf.dylib.dylib' (no such file), '/usr/lib/libSDL2_ttf.dylib.dylib' (no such file, not in dyld cache), 'libSDL2_ttf.dylib.dylib' (no such file)
dlopen(/nix/store/n32qgvhfaqhhd1k34sk30cjmbsi5zpiz-yafc-ce-2.18.1/lib/yafc-ce/liblibSDL2_ttf.dylib.dylib, 0x0001): tried: '/nix/store/n32qgvhfaqhhd1k34sk30cjmbsi5zpiz-yafc-ce-2.18.1/lib/yafc-ce/liblibSDL2_ttf.dylib.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/n32qgvhfaqhhd1k34sk30cjmbsi5zpiz-yafc-ce-2.18.1/lib/yafc-ce/liblibSDL2_ttf.dylib.dylib' (no such file), '/nix/store/n32qgvhfaqhhd1k34sk30cjmbsi5zpiz-yafc-ce-2.18.1/lib/yafc-ce/liblibSDL2_ttf.dylib.dylib' (no such file)
dlopen(/nix/store/mlcxfd2awbavf4x2x5i3jdxk6nsjslgi-dotnet-runtime-8.0.27/share/dotnet/shared/Microsoft.NETCore.App/8.0.27/liblibSDL2_ttf.dylib.dylib, 0x0001): tried: '/nix/store/mlcxfd2awbavf4x2x5i3jdxk6nsjslgi-dotnet-runtime-8.0.27/share/dotnet/shared/Microsoft.NETCore.App/8.0.27/liblibSDL2_ttf.dylib.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/mlcxfd2awbavf4x2x5i3jdxk6nsjslgi-dotnet-runtime-8.0.27/share/dotnet/shared/Microsoft.NETCore.App/8.0.27/liblibSDL2_ttf.dylib.dylib' (no such file), '/nix/store/mlcxfd2awbavf4x2x5i3jdxk6nsjslgi-dotnet-runtime-8.0.27/share/dotnet/shared/Microsoft.NETCore.App/8.0.27/liblibSDL2_ttf.dylib.dylib' (no such file)
dlopen(liblibSDL2_ttf.dylib.dylib, 0x0001): tried: 'liblibSDL2_ttf.dylib.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OSliblibSDL2_ttf.dylib.dylib' (no such file), '/usr/lib/liblibSDL2_ttf.dylib.dylib' (no such file, not in dyld cache), 'liblibSDL2_ttf.dylib.dylib' (no such file)

   at System.Runtime.InteropServices.NativeLibrary.LoadLibraryByName(String libraryName, Assembly assembly, Nullable`1 searchPath, Boolean throwOnError)
   at Yafc.YafcLib.DllResolver(String libraryName, Assembly assembly, Nullable`1 searchPath) in ./Yafc/YafcLib.cs:line 56
   at System.Runtime.InteropServices.NativeLibrary.LoadLibraryCallbackStub(String libraryName, Assembly assembly, Boolean hasDllImportSearchPathFlags, UInt32 dllImportSearchPathFlags)
   at SDL2.SDL_ttf.TTF_Init()
   at Yafc.UI.Ui.Start() in ./Yafc.UI/Core/Ui.cs:line 37
   at Yafc.Program.Main(String[] args) in ./Yafc/Program.cs:line 15
zsh: abort      yafc
```
Looking at the first library with `otool -L`, one can clearly see the links to `/opt`:
```console
$  otool -L /nix/store/n32qgvhfaqhhd1k34sk30cjmbsi5zpiz-yafc-ce-2.18.1/lib/yafc-ce/libSDL2_ttf.dylib
/nix/store/n32qgvhfaqhhd1k34sk30cjmbsi5zpiz-yafc-ce-2.18.1/lib/yafc-ce/libSDL2_ttf.dylib:
	/opt/homebrew/opt/sdl2_ttf/lib/libSDL2_ttf-2.0.0.dylib (compatibility version 2201.0.0, current version 2201.0.0)
	/opt/homebrew/opt/freetype/lib/libfreetype.6.dylib (compatibility version 27.0.0, current version 27.1.0)
	/opt/homebrew/opt/harfbuzz/lib/libharfbuzz.0.dylib (compatibility version 60830.0.0, current version 60830.0.0)
	/opt/homebrew/opt/sdl2/lib/libSDL2-2.0.0.dylib (compatibility version 2801.0.0, current version 2801.5.0)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1336.61.1)
```
### Steps to reproduce

1. Run `nix-shell -p yafc-ce --run yafc`

### Expected behaviour

I expected `yafc` to launch.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

The system metadata below shows that I'm using the nix channel `nixpkgs-22.05-darwin-22.05-darwin`. I'm not entirely sure where it's getting that information. I don't actually use nix channels (`nix-channel --list` prints nothing). Instead, I pin the revision of nixpkgs in `~/.nix-defexpr/default.nix` and I updated it to the `nixpkgs-26.05-darwin` a few minutes ago.

Here are the details of that:

The contents of `/Users/steve/.nix-defexpr/nixpkgs` is
```console
$ ls .nix-defexpr/nixpkgs
default.nix
$ cat .nix-defexpr/nixpkgs/default.nix
import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/20872773637de0b44f7ac04cde2098db1286e6d5.tar.gz")
```
Note that the revision number `20872773637de0b44f7ac04cde2098db1286e6d5` corresponds to revision for `nixpkgs-26.05-darwin` as of right now:
```console
$ curl --silent --show-error 'https://prometheus.nixos.org/api/v1/query?query=channel_revision' \
  | jq -r '.data.result[]|select(.metric.status == "stable" and .metric.variant == "darwin").metric.revision'
20872773637de0b44f7ac04cde2098db1286e6d5
```
### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.7+1`
 - channels(steve): `"nixpkgs-22.05-darwin-22.05-darwin"`
 - channels(root): `"nixpkgs-26.05-darwin"`
 - nixpkgs: `/Users/steve/.nix-defexpr/nixpkgs`

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

@diamond-deluxe @TheColorman

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/530072
