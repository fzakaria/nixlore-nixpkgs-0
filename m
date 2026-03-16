From: "LyonSyonII" <LyonSyonII@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] recyclarr: 7.4.1 -> 8.5.1
Date: Mon, 16 Mar 2026 19:32:49 +0000
Message-ID: <493140.rc2942482142@nixpkgs.nixlore.dev>
In-Reply-To: <493140.rc2936637682@nixpkgs.nixlore.dev>
References: <493140@nixpkgs.nixlore.dev> <493140.rc2936637682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493140#discussion_r2942482142
X-GitHub-Login: LyonSyonII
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

I'm trying to build the package locally, but it fails with a very strange error `The process cannot access the file '/build/source/src/Recyclarr.Api.Sonarr/bin/Release/net10.0/Recyclarr.Api.Sonarr.deps.json' because it is being used by another process. [/build/source/src/Recyclarr.Api.Sonarr/Recyclarr.Api.Sonarr.csproj]`.  

Seems like it also fails to get all the other "XXX.deps.json".  

I have the `deps.json` file present in the same directory as `package.nix`.  
Am I missing something?
