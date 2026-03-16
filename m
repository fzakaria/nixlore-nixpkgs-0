From: "josephst" <josephst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] recyclarr: 7.4.1 -> 8.5.1
Date: Mon, 16 Mar 2026 16:22:44 +0000
Message-ID: <493140.rc2941487916@nixpkgs.nixlore.dev>
In-Reply-To: <493140.rc2936637682@nixpkgs.nixlore.dev>
References: <493140@nixpkgs.nixlore.dev> <493140.rc2936637682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493140#discussion_r2941487916
X-GitHub-Login: josephst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recyclarr/package.nix b/pkgs/by-name/re/recyclarr/package.nix
> @@ -9,39 +9,42 @@
> [...]
> 
> -    substituteInPlace src/Recyclarr.Cli/Console/Setup/ProgramInformationDisplayTask.cs \
> -      --replace-fail 'GitVersionInformation.InformationalVersion' '"${finalAttrs.version}-nixpkgs"'
> -
> -    substituteInPlace Recyclarr.sln \
> -      --replace-fail ".config\dotnet-tools.json = .config\dotnet-tools.json" ""
> +    substituteInPlace Recyclarr.slnx \
> +      --replace-fail "<File Path=\".config/dotnet-tools.json\" />" ""

Without this line (and the following line `rm .config/dotnet-tools.json`), building the package produces an error:
```
> Executing dotnetConfigureHook
       > =Version 1.2.6 of package csharpier is not found in NuGet feeds /nix/var/nix/builds/nix-71501-2891326944/nuget.4cfpOS/source.
```
