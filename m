From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eas-cli: 18.7.0 -> 20.4.0
Date: Mon, 29 Jun 2026 14:39:16 +0000
Message-ID: <536184.rc3492511886@nixpkgs.nixlore.dev>
In-Reply-To: <536184.rc3487904684@nixpkgs.nixlore.dev>
References: <536184@nixpkgs.nixlore.dev> <536184.rc3487904684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536184#discussion_r3492511886
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/eas-cli/package.nix b/pkgs/by-name/ea/eas-cli/package.nix
> @@ -64,6 +64,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    yarn build
> +
> +    runHook postBuild
> +  '';

  I tested this, but `yarnBuildHook` does not work here.
 It calls `yarn --offline build`, and Yarn Berry 4 rejects the global `--offline` option with:

   `Unknown Syntax Error: Unsupported option name ("--offline").`

`yarn-berry_4` provides `yarnBerryConfigHook` for the offline setup, but no corresponding build hook, so the explicit `buildPhase` keeps this as the smallest working form.
