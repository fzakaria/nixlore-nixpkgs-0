From: "Allsimon" <Allsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fracjson: init at cli-v1.0.1
Date: Mon, 29 Jun 2026 20:15:46 +0000
Message-ID: <508724.rc3494458618@nixpkgs.nixlore.dev>
In-Reply-To: <508724.rc3473092830@nixpkgs.nixlore.dev>
References: <508724@nixpkgs.nixlore.dev> <508724.rc3473092830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508724#discussion_r3494458618
X-GitHub-Login: Allsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/fracjson/package.nix b/pkgs/by-name/fr/fracjson/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    rev = finalAttrs.version;
> +    sha256 = "sha256-JdCDL6kTGUT2bgKLXw9aHThuSNxeSOtFm2besvFw814=";
> +  };
> +
> +  projectFile = "Cli/Cli.csproj";
> +  nugetDeps = ./deps.json;
> +
> +  dotnet-sdk = dotnetCorePackages.sdk_8_0;

we can't because of https://github.com/j-brooke/FracturedJson/blob/cli-v1.0.1/Cli/Cli.csproj#L5

It will throw this with a newer version:

```
Executing dotnetConfigureHook
  Determining projects to restore...
/build/source/Cli/Cli.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Ref with version (= 8.0.24)
/build/source/Cli/Cli.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 11.0.0-preview.2.26159.112 ]
/build/source/Cli/Cli.csproj : error NU1102:   - Found 0 version(s) in /nix/store/7hma13sq6h76q44zvhy22vriyg89js69-dotnet-sdk-11.0.100-preview.2.26159.112/share/dotnet/library-packs
/build/source/Cli/Cli.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Runtime.linux-x64 with version (= 8.0.24)
/build/source/Cli/Cli.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 11.0.0-preview.2.26159.112 ]
/build/source/Cli/Cli.csproj : error NU1102:   - Found 0 version(s) in /nix/store/7hma13sq6h76q44zvhy22vriyg89js69-dotnet-sdk-11.0.100-preview.2.26159.112/share/dotnet/library-packs
/build/source/Cli/Cli.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Ref with version (= 8.0.24)
/build/source/Cli/Cli.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 11.0.0-preview.2.26159.112 ]
/build/source/Cli/Cli.csproj : error NU1102:   - Found 0 version(s) in /nix/store/7hma13sq6h76q44zvhy22vriyg89js69-dotnet-sdk-11.0.100-preview.2.26159.112/share/dotnet/library-packs
/build/source/Cli/Cli.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Runtime.linux-x64 with version (= 8.0.24)
/build/source/Cli/Cli.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 11.0.0-preview.2.26159.112 ]
/build/source/Cli/Cli.csproj : error NU1102:   - Found 0 version(s) in /nix/store/7hma13sq6h76q44zvhy22vriyg89js69-dotnet-sdk-11.0.100-preview.2.26159.112/share/dotnet/library-packs
/build/source/Cli/Cli.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Host.linux-x64 with version (= 8.0.24)
/build/source/Cli/Cli.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 11.0.0-preview.2.26159.112 ]
/build/source/Cli/Cli.csproj : error NU1102:   - Found 0 version(s) in /nix/store/7hma13sq6h76q44zvhy22vriyg89js69-dotnet-sdk-11.0.100-preview.2.26159.112/share/dotnet/library-packs
  Restored /build/source/FracturedJson/FracturedJson.csproj (in 286 ms).
  Failed to restore /build/source/Cli/Cli.csproj (in 286 ms).
  ```
