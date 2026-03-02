From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awk-language-server: move to `yarn*Hook`s and stdenv.mkDerivation
Date: Mon, 02 Mar 2026 18:10:45 +0000
Message-ID: <493009.rc2873936855@nixpkgs.nixlore.dev>
In-Reply-To: <493009.rc2873916578@nixpkgs.nixlore.dev>
References: <493009@nixpkgs.nixlore.dev> <493009.rc2873916578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493009#discussion_r2873936855
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awk-language-server/package.nix b/pkgs/by-name/aw/awk-language-server/package.nix
> @@ -32,30 +37,20 @@ mkYarnPackage rec {
> [...]
> +  nativeBuildInputs = [
> +    yarnConfigHook
> +    yarnBuildHook
> +    npmHooks.npmInstallHook
> +    nodejs
> +  ];
>  
> -  passthru.updateScript = ./update.sh;

> can there be a `passthru.updateScript` added back? You'd probably want to use nix-update-script.

After this reform to the expression, the package should be trivial for updates by both `nix-update` and [`nixpkgs-update`](https://github.com/nix-community/nixpkgs-update), and an `updateScript` won't be needed. Not to mention that this project hasn't had a single commit since November 9 2024, so I doubt an `updateScript` will have any use for it.
