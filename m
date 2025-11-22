From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.0.78 -> 1.0.104
Date: Sat, 22 Nov 2025 13:43:32 +0000
Message-ID: <460710.rc2553145816@nixpkgs.nixlore.dev>
In-Reply-To: <460710.rc2552900963@nixpkgs.nixlore.dev>
References: <460710@nixpkgs.nixlore.dev> <460710.rc2552900963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460710#discussion_r2553145816
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -112,10 +111,30 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>    buildPhase = ''
>      runHook preBuild
>  
> -    bun run ./script/build.ts --single
> +
> +    cd ./packages/opencode
> +    cp ${./bundle.ts} ./bundle.ts
> +    bun run ./bundle.ts

Ok makes sense!
