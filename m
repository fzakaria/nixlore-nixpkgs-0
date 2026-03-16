From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] recyclarr: 7.4.1 -> 8.5.1
Date: Mon, 16 Mar 2026 21:59:49 +0000
Message-ID: <493140.rc2943197059@nixpkgs.nixlore.dev>
In-Reply-To: <493140.rc2936637682@nixpkgs.nixlore.dev>
References: <493140@nixpkgs.nixlore.dev> <493140.rc2936637682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493140#discussion_r2943197059
X-GitHub-Login: js6pak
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

> Looks like a concurrency issue came up with some of the recent recyclarr updates

I've done some digging on this with msbuild-structured-log-viewer.
Turns out the issue is that nixpkgs passes `-p:SelfContained=false` in by default, so all the initial projects built have it set, but msbuild strips `SelfContained`[^1] from `ProjectReference`s which leads to `MSBuild` task calls on the projects with different inputs, causing them to get build multiple times.

You can clearly see the duplicated builds in build output when you do or don't specify the SelfContained property:
https://github.com/user-attachments/assets/8433c023-ff8a-46ef-90fa-7da627ffabb6

The simplest workaround for recyclarr would be to build just `src/Recyclarr.Cli/Recyclarr.Cli.csproj` instead of `Recyclarr.slnx`. But I'm not sure if there is a proper solution? It seems like setting `SelfContained` as a global property is just fundamentally broken in msbuild.

@corngood I have no clue how no other package that builds a solution hit this before?

[^1]: https://github.com/dotnet/msbuild/blob/72d89ab5c80b2154eb8985f542cde6a690d64fb1/src/Tasks/Microsoft.Common.CurrentVersion.targets#L1965
