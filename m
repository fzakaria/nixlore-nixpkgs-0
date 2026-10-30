From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.10.0 -> 2.12.0
Date: Fri, 30 Oct 2026 16:54:53 +0000
Message-ID: <580569.rc4426205925@nixpkgs.nixlore.dev>
In-Reply-To: <580569.rc4419433935@nixpkgs.nixlore.dev>
References: <580569@nixpkgs.nixlore.dev> <580569.rc4419433935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580569#discussion_r4426205925
X-GitHub-Login: staticdev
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

I added an offline production-only reinstall for the root and backend workspaces after testing. Installation now includes the backend, shared library, production dependencies, and built frontend assets. The resulting output is 108 MiB.
