From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.0.78 -> 1.0.104
Date: Sat, 22 Nov 2025 10:59:00 +0000
Message-ID: <460710.rc2552999194@nixpkgs.nixlore.dev>
In-Reply-To: <460710.rc2552900963@nixpkgs.nixlore.dev>
References: <460710@nixpkgs.nixlore.dev> <460710.rc2552900963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460710#discussion_r2552999194
X-GitHub-Login: delafthi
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

This doesn't work, since `bundle.ts` calculates paths and must be placed into the source directory. Else bun complains with

```
Cannot find module './node_modules/@opentui/solid/scripts/solid-plugin' from '/nix/store/i0g7pamyc83hl7n0k3vmfcn8ih35cdyk-bundle.ts'
```
