From: "znaniye" <znaniye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renode: dotnet sdk 6 -> 9
Date: Sun, 14 Dec 2025 16:22:30 +0000
Message-ID: <470522.rc2617290619@nixpkgs.nixlore.dev>
In-Reply-To: <470522.rc2616582681@nixpkgs.nixlore.dev>
References: <470522@nixpkgs.nixlore.dev> <470522.rc2616582681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470522#discussion_r2617290619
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

The patch should have [dynamic version and commit rev](https://github.com/NixOS/nixpkgs/pull/470522/files#diff-6e91f99c400b14f01f2e898dfb725181ebd4599c83032c4cdb71a1a815f7a8abR92-R93), which isn’t possible if we introduce a new patch file..
