From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ilspycmd: 9.1 -> 11.2
Date: Sat, 31 Oct 2026 15:51:54 +0000
Message-ID: <580697.rc4432313554@nixpkgs.nixlore.dev>
In-Reply-To: <580697.rc4432272170@nixpkgs.nixlore.dev>
References: <580697@nixpkgs.nixlore.dev> <580697.rc4432272170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580697#discussion_r4432313554
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/il/ilspycmd/package.nix b/pkgs/by-name/il/ilspycmd/package.nix
> @@ -7,37 +7,57 @@
> [...]
> +    ];
> +
> +  dotnet-runtime =
> +    with dotnetCorePackages;
> +    combinePackages [
> +      runtime_10_0
> +      runtime_11_0
> +    ];

only sdk 10
```
Executing dotnetConfigureHook
The command could not be loaded, possibly because:
  * You intended to execute a .NET application:
      The application 'restore' does not exist or is not a managed .dll or .exe.
  * You intended to execute a .NET SDK command:
      A compatible .NET SDK was not found.

Requested SDK version: 11.0.0
global.json file: /build/source/global.json

Installed SDKs:
10.0.403 [/nix/store/l4pzmpw9qgmcl2rfdnpc446bixqiil4r-dotnet-sdk-10.0.403/share/dotnet/sdk]

Install the [11.0.0] .NET SDK or update [/build/source/global.json] to match an installed SDK.

Learn about SDK resolution:
https://aka.ms/dotnet/sdk-not-found
```
only sdk 11
```
Executing dotnetConfigureHook
  Determining projects to restore...
/nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/sdk/11.0.100-rc.3.26522.148/NuGet.targets(200,5): warning NU1512: RestoreForceEvaluate overrides RestoreLockedMode; the packages lock file
 will be re-evaluated and regenerated, and locked mode is ignored. [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/sdk/11.0.100-rc.3.26522.148/NuGet.targets(200,5): warning NU1512: RestoreForceEvaluate overrides RestoreLockedMode; the packages lock file
 will be re-evaluated and regenerated, and locked mode is ignored. [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/sdk/11.0.100-rc.3.26522.148/NuGet.targets(200,5): warning NU1512: RestoreForceEvaluate overrides RestoreLockedMode; the packages lock file
 will be re-evaluated and regenerated, and locked mode is ignored. [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/sdk/11.0.100-rc.3.26522.148/NuGet.targets(200,5): warning NU1512: RestoreForceEvaluate overrides RestoreLockedMode; the packages lock file
 will be re-evaluated and regenerated, and locked mode is ignored. [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Ref with version (= 10.0.14)
/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj : error NU1102:   - Found 3 version(s) in _nix [ Nearest version: 11.0.0-rc.3.26522.148 ]
/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj : error NU1102:   - Found 0 version(s) in /nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/library-packs
/build/source/ICSharpCode.ILSpyX/ICSharpCode.ILSpyX.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Ref with version (= 10.0.14) [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.ILSpyX/ICSharpCode.ILSpyX.csproj : error NU1102:   - Found 3 version(s) in _nix [ Nearest version: 11.0.0-rc.3.26522.148 ] [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.ILSpyX/ICSharpCode.ILSpyX.csproj : error NU1102:   - Found 0 version(s) in /nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/library-packs [/build/source/ICSharpC
ode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Runtime.linux-arm64 with version (= 10.0.14)
/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 11.0.0-rc.3.26522.148 ]
/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj : error NU1102:   - Found 0 version(s) in /nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/library-packs
/build/source/ICSharpCode.BamlDecompiler/ICSharpCode.BamlDecompiler.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Ref with version (= 10.0.14) [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.BamlDecompiler/ICSharpCode.BamlDecompiler.csproj : error NU1102:   - Found 3 version(s) in _nix [ Nearest version: 11.0.0-rc.3.26522.148 ] [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.BamlDecompiler/ICSharpCode.BamlDecompiler.csproj : error NU1102:   - Found 0 version(s) in /nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/library-packs [/build
/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.ILSpyX/ICSharpCode.ILSpyX.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Runtime.linux-arm64 with version (= 10.0.14) [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.ILSpyX/ICSharpCode.ILSpyX.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 11.0.0-rc.3.26522.148 ] [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.ILSpyX/ICSharpCode.ILSpyX.csproj : error NU1102:   - Found 0 version(s) in /nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/library-packs [/build/source/ICSharpC
ode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.BamlDecompiler/ICSharpCode.BamlDecompiler.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Runtime.linux-arm64 with version (= 10.0.14) [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.I
LSpyCmd.csproj]
/build/source/ICSharpCode.BamlDecompiler/ICSharpCode.BamlDecompiler.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 11.0.0-rc.3.26522.148 ] [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.BamlDecompiler/ICSharpCode.BamlDecompiler.csproj : error NU1102:   - Found 0 version(s) in /nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/library-packs [/build
/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.ILSpyX/ICSharpCode.ILSpyX.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Ref with version (= 10.0.14) [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.ILSpyX/ICSharpCode.ILSpyX.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 11.0.0-rc.3.26522.148 ] [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.ILSpyX/ICSharpCode.ILSpyX.csproj : error NU1102:   - Found 0 version(s) in /nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/library-packs [/build/source/ICSharpC
ode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.BamlDecompiler/ICSharpCode.BamlDecompiler.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Ref with version (= 10.0.14) [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.cspro
j]
/build/source/ICSharpCode.BamlDecompiler/ICSharpCode.BamlDecompiler.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 11.0.0-rc.3.26522.148 ] [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.BamlDecompiler/ICSharpCode.BamlDecompiler.csproj : error NU1102:   - Found 0 version(s) in /nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/library-packs [/build
/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.ILSpyX/ICSharpCode.ILSpyX.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Runtime.linux-arm64 with version (= 10.0.14) [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.cspro
j]
/build/source/ICSharpCode.ILSpyX/ICSharpCode.ILSpyX.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 11.0.0-rc.3.26522.148 ] [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.ILSpyX/ICSharpCode.ILSpyX.csproj : error NU1102:   - Found 0 version(s) in /nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/library-packs [/build/source/ICSharpC
ode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Ref with version (= 10.0.14)
/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 11.0.0-rc.3.26522.148 ]
/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj : error NU1102:   - Found 0 version(s) in /nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/library-packs
/build/source/ICSharpCode.ILSpyX/ICSharpCode.ILSpyX.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Host.linux-arm64 with version (= 10.0.14) [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.ILSpyX/ICSharpCode.ILSpyX.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 11.0.0-rc.3.26522.148 ] [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.ILSpyX/ICSharpCode.ILSpyX.csproj : error NU1102:   - Found 0 version(s) in /nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/library-packs [/build/source/ICSharpC
ode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.BamlDecompiler/ICSharpCode.BamlDecompiler.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Runtime.linux-arm64 with version (= 10.0.14) [/build/source/ICSharpCode.ILSpyCmd/ICSharpCod
e.ILSpyCmd.csproj]
/build/source/ICSharpCode.BamlDecompiler/ICSharpCode.BamlDecompiler.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 11.0.0-rc.3.26522.148 ] [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.BamlDecompiler/ICSharpCode.BamlDecompiler.csproj : error NU1102:   - Found 0 version(s) in /nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/library-packs [/build
/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Runtime.linux-arm64 with version (= 10.0.14)
/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 11.0.0-rc.3.26522.148 ]
/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj : error NU1102:   - Found 0 version(s) in /nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/library-packs
/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Host.linux-arm64 with version (= 10.0.14)
/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 11.0.0-rc.3.26522.148 ]
/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj : error NU1102:   - Found 0 version(s) in /nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/library-packs
/build/source/ICSharpCode.BamlDecompiler/ICSharpCode.BamlDecompiler.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Host.linux-arm64 with version (= 10.0.14) [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSp
yCmd.csproj]
/build/source/ICSharpCode.BamlDecompiler/ICSharpCode.BamlDecompiler.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 11.0.0-rc.3.26522.148 ] [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.BamlDecompiler/ICSharpCode.BamlDecompiler.csproj : error NU1102:   - Found 0 version(s) in /nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/library-packs [/build
/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
  Restored /build/source/ICSharpCode.Decompiler.Generators/ICSharpCode.Decompiler.Generators.csproj (in 256 ms).
  Restored /build/source/ICSharpCode.Decompiler/ICSharpCode.Decompiler.csproj (in 241 ms).
  Failed to restore /build/source/ICSharpCode.BamlDecompiler/ICSharpCode.BamlDecompiler.csproj (in 240 ms).
  Failed to restore /build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj (in 263 ms).
  Failed to restore /build/source/ICSharpCode.ILSpyX/ICSharpCode.ILSpyX.csproj (in 253 ms).
```
and with both of them using `combinePackages` (without setting the runtime explicitly)
```
error:
       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:552:
       … while evaluating strict
         at «internal»:1:552:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'runtime' missing
       at /home/poz/Sync/Forks/nixpkgs/pkgs/build-support/dotnet/build-dotnet-module/default.nix:89:35:
           88|       # The dotnet runtime to use.
           89|       dotnet-runtime ? dotnet-sdk.runtime,
             |                                   ^
           90|       ...

       note: trace involved the following derivations:
       derivation 'ilspycmd-11.2'
       derivation 'dotnet-hook'
```
also added your piece of code from that comment, doesn't change any of these (but will still commit it)
