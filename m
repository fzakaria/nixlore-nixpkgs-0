From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renode: dotnet sdk 6 -> 9
Date: Sun, 14 Dec 2025 18:10:25 +0000
Message-ID: <470522.rc2617373762@nixpkgs.nixlore.dev>
In-Reply-To: <470522.rc2616582681@nixpkgs.nixlore.dev>
References: <470522@nixpkgs.nixlore.dev> <470522.rc2616582681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470522#discussion_r2617373762
X-GitHub-Login: gepbird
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

That's fair, though you can create placeholders like `@VERSION@` in the patch and use `subsituteInPlace`/`replaceVars` to inject them. I'm not pushing too hard on it, feel free to leave it as is.
