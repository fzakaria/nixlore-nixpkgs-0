From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian-headless: init at 0.0.14
Date: Sat, 18 Jul 2026 18:33:49 +0000
Message-ID: <537074.rc3608942439@nixpkgs.nixlore.dev>
In-Reply-To: <537074.rc3513000308@nixpkgs.nixlore.dev>
References: <537074@nixpkgs.nixlore.dev> <537074.rc3513000308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537074#discussion_r3608942439
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obsidian-headless/package.nix b/pkgs/by-name/ob/obsidian-headless/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/lib/obsidian-headless
> +    cp -r cli.js btime node_modules package.json $out/lib/obsidian-headless/

Ah,  according to the docs `prune --prod`[ removes packages](https://pnpm.io/cli/install)   listed under devDependencies in package.json, but there aren't any listed, so it wouldn't do anything, right? Wouldn't harm anything I guess, either.

`--ignore-scripts` is already part of the [pnpmConfigHook](https://github.com/NixOS/nixpkgs/blob/9740540cc167ac0f511b99094a69a8dc3c32dcbd/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh#L90).

Honestly don't know about `CI=true`
