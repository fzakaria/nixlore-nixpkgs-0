From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ilspycmd: 9.1 -> 11.2
Date: Sat, 31 Oct 2026 16:20:20 +0000
Message-ID: <580697.rc4432397130@nixpkgs.nixlore.dev>
In-Reply-To: <580697.rc4432272170@nixpkgs.nixlore.dev>
References: <580697@nixpkgs.nixlore.dev> <580697.rc4432272170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580697#discussion_r4432397130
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

just tested with the same versions as in that PR: sdk 11, runtime 10
```
Executing dotnetConfigureHook
  Determining projects to restore...
/nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/sdk/11.0.100-rc.3.26522.148/NuGet.targets(200,5): warning NU1512: RestoreForceEvaluate overrides RestoreLockedMode; the packages lock file will be re-evaluated and regenerated, and locked mode is ignored. [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/sdk/11.0.100-rc.3.26522.148/NuGet.targets(200,5): warning NU1512: RestoreForceEvaluate overrides RestoreLockedMode; the packages lock file will be re-evaluated and regenerated, and locked mode is ignored. [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/sdk/11.0.100-rc.3.26522.148/NuGet.targets(200,5): warning NU1512: RestoreForceEvaluate overrides RestoreLockedMode; the packages lock file will be re-evaluated and regenerated, and locked mode is ignored. [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/sdk/11.0.100-rc.3.26522.148/NuGet.targets(200,5): warning NU1512: RestoreForceEvaluate overrides RestoreLockedMode; the packages lock file will be re-evaluated and regenerated, and locked mode is ignored. [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.ILSpyX/ICSharpCode.ILSpyX.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Ref with version (= 10.0.14) [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.ILSpyX/ICSharpCode.ILSpyX.csproj : error NU1102:   - Found 3 version(s) in _nix [ Nearest version: 11.0.0-rc.3.26522.148 ] [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.ILSpyX/ICSharpCode.ILSpyX.csproj : error NU1102:   - Found 0 version(s) in /nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/library-packs [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Ref with version (= 10.0.14)
/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj : error NU1102:   - Found 3 version(s) in _nix [ Nearest version: 11.0.0-rc.3.26522.148 ]
/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj : error NU1102:   - Found 0 version(s) in /nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/library-packs
/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Runtime.linux-arm64 with version (= 10.0.14)
/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 11.0.0-rc.3.26522.148 ]
/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj : error NU1102:   - Found 0 version(s) in /nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/library-packs
/build/source/ICSharpCode.ILSpyX/ICSharpCode.ILSpyX.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Runtime.linux-arm64 with version (= 10.0.14) [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.ILSpyX/ICSharpCode.ILSpyX.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 11.0.0-rc.3.26522.148 ] [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.ILSpyX/ICSharpCode.ILSpyX.csproj : error NU1102:   - Found 0 version(s) in /nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/library-packs [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Ref with version (= 10.0.14)
/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 11.0.0-rc.3.26522.148 ]
/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj : error NU1102:   - Found 0 version(s) in /nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/library-packs
/build/source/ICSharpCode.ILSpyX/ICSharpCode.ILSpyX.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Ref with version (= 10.0.14) [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.ILSpyX/ICSharpCode.ILSpyX.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 11.0.0-rc.3.26522.148 ] [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.ILSpyX/ICSharpCode.ILSpyX.csproj : error NU1102:   - Found 0 version(s) in /nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/library-packs [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Runtime.linux-arm64 with version (= 10.0.14)
/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 11.0.0-rc.3.26522.148 ]
/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj : error NU1102:   - Found 0 version(s) in /nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/library-packs
/build/source/ICSharpCode.ILSpyX/ICSharpCode.ILSpyX.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Runtime.linux-arm64 with version (= 10.0.14) [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.ILSpyX/ICSharpCode.ILSpyX.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 11.0.0-rc.3.26522.148 ] [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.ILSpyX/ICSharpCode.ILSpyX.csproj : error NU1102:   - Found 0 version(s) in /nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/library-packs [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Host.linux-arm64 with version (= 10.0.14)
/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 11.0.0-rc.3.26522.148 ]
/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj : error NU1102:   - Found 0 version(s) in /nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/library-packs
/build/source/ICSharpCode.ILSpyX/ICSharpCode.ILSpyX.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Host.linux-arm64 with version (= 10.0.14) [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.ILSpyX/ICSharpCode.ILSpyX.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 11.0.0-rc.3.26522.148 ] [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.ILSpyX/ICSharpCode.ILSpyX.csproj : error NU1102:   - Found 0 version(s) in /nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/library-packs [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.BamlDecompiler/ICSharpCode.BamlDecompiler.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Ref with version (= 10.0.14) [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.BamlDecompiler/ICSharpCode.BamlDecompiler.csproj : error NU1102:   - Found 3 version(s) in _nix [ Nearest version: 11.0.0-rc.3.26522.148 ] [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.BamlDecompiler/ICSharpCode.BamlDecompiler.csproj : error NU1102:   - Found 0 version(s) in /nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/library-packs [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.BamlDecompiler/ICSharpCode.BamlDecompiler.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Runtime.linux-arm64 with version (= 10.0.14) [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.BamlDecompiler/ICSharpCode.BamlDecompiler.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 11.0.0-rc.3.26522.148 ] [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.BamlDecompiler/ICSharpCode.BamlDecompiler.csproj : error NU1102:   - Found 0 version(s) in /nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/library-packs [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.BamlDecompiler/ICSharpCode.BamlDecompiler.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Ref with version (= 10.0.14) [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.BamlDecompiler/ICSharpCode.BamlDecompiler.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 11.0.0-rc.3.26522.148 ] [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.BamlDecompiler/ICSharpCode.BamlDecompiler.csproj : error NU1102:   - Found 0 version(s) in /nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/library-packs [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.BamlDecompiler/ICSharpCode.BamlDecompiler.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Runtime.linux-arm64 with version (= 10.0.14) [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.BamlDecompiler/ICSharpCode.BamlDecompiler.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 11.0.0-rc.3.26522.148 ] [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.BamlDecompiler/ICSharpCode.BamlDecompiler.csproj : error NU1102:   - Found 0 version(s) in /nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/library-packs [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.BamlDecompiler/ICSharpCode.BamlDecompiler.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Host.linux-arm64 with version (= 10.0.14) [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.BamlDecompiler/ICSharpCode.BamlDecompiler.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 11.0.0-rc.3.26522.148 ] [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
/build/source/ICSharpCode.BamlDecompiler/ICSharpCode.BamlDecompiler.csproj : error NU1102:   - Found 0 version(s) in /nix/store/68dm2bz3w8y5mrbnyfpxr9rhyysnz80b-dotnet-sdk-11.0.100-rc.3.26522.148/share/dotnet/library-packs [/build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj]
  Restored /build/source/ICSharpCode.Decompiler/ICSharpCode.Decompiler.csproj (in 190 ms).
  Restored /build/source/ICSharpCode.Decompiler.Generators/ICSharpCode.Decompiler.Generators.csproj (in 198 ms).
  Failed to restore /build/source/ICSharpCode.BamlDecompiler/ICSharpCode.BamlDecompiler.csproj (in 181 ms).
  Failed to restore /build/source/ICSharpCode.ILSpyX/ICSharpCode.ILSpyX.csproj (in 183 ms).
  Failed to restore /build/source/ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj (in 214 ms).
```
