From: "josephst" <josephst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] recyclarr: 7.4.1 -> 8.5.1
Date: Mon, 16 Mar 2026 20:21:40 +0000
Message-ID: <493140.rc2942774813@nixpkgs.nixlore.dev>
In-Reply-To: <493140.rc2936637682@nixpkgs.nixlore.dev>
References: <493140@nixpkgs.nixlore.dev> <493140.rc2936637682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493140#discussion_r2942774813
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

Looks like a concurrency issue came up with some of the recent recyclarr updates. I tested 8.2.1 previously on macOS (ARM) and Linux x86_64 without issue but was able to reproduce that error message with 8.5.0 on x86_64. I think easiest way to fix is to disable concurrency in the build - new commit does this. Let me know if this has fixed the problem; it seems fixed to me but always hard to be sure with these concurrency bugs.
