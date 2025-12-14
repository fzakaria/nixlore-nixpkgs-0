From: "znaniye" <znaniye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renode: dotnet sdk 6 -> 9
Date: Sun, 14 Dec 2025 18:27:22 +0000
Message-ID: <470522.rc2617384362@nixpkgs.nixlore.dev>
In-Reply-To: <470522.rc2616582681@nixpkgs.nixlore.dev>
References: <470522@nixpkgs.nixlore.dev> <470522.rc2616582681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470522#discussion_r2617384362
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renode/package.nix b/pkgs/by-name/re/renode/package.nix
> @@ -79,18 +72,52 @@ buildDotnetModule rec {
> [...]
> +  dotnet-sdk = dotnetCorePackages.sdk_9_0;
>  
>    nugetDeps = ./deps.json;
>  
> -  patches = [ ./renode-test.patch ];
> +  patches = [
> +    ./renode-test.patch
> +    (writeText "generate-assemblyinfo.patch" ''

Thanks, that's a good alternative. Done with a simple inline `sed`.
