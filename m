From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.10.0 -> 2.12.0
Date: Fri, 30 Oct 2026 00:54:16 +0000
Message-ID: <580569.rc4419433935@nixpkgs.nixlore.dev>
In-Reply-To: <580569.patch.3815901c1aa4@nixpkgs.nixlore.dev>
References: <580569@nixpkgs.nixlore.dev> <580569.patch.3815901c1aa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580569#discussion_r4419433935
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
> @@ -67,34 +79,26 @@ buildNpmPackage (finalAttrs: {
> [...]
> -    npm run test:integration
> -
> +    pnpm test
> +    pnpm run test:integration
>      runHook postCheck
>    '';
>  
> -  npmPruneFlags = [

I understand pnpm can't support these options, but now we don't prune at all. Which makes the aurral output grow by more than 70% and include unnecessary dev-only files. Can we replicate pruning with pnpm?
