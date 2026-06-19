From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.10
Date: Fri, 19 Jun 2026 16:44:58 +0000
Message-ID: <531887.rc3443691990@nixpkgs.nixlore.dev>
In-Reply-To: <531887.rc3442450680@nixpkgs.nixlore.dev>
References: <531887@nixpkgs.nixlore.dev> <531887.rc3442450680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531887#discussion_r3443691990
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart_0_16/webui.nix b/pkgs/by-name/st/stalwart_0_16/webui.nix
> @@ -0,0 +1,84 @@
> [...]
> +  preBuild = ''
> +    rm .env.development
> +  '';
> +  buildPhase = ''
> +    runHook preBuild
> +    cp ${writeText ".env" ''
> +      ${lib.strings.concatLines (lib.mapAttrsToList (k: v: "${lib.toUpper k}=${v}") env)}
> +    ''} ${envFile}

I mean because you have `envFile = if prod then ".env" else ".env.development";`
then you do
`cp /nix/store/something.env .env.development` right?
And `.env.development` would be ignored, why do you have this logic.

I suggest removing this, removing prod bool.
Keep env param, but instead of creating .env file just pass that env param into the `env` mkDerivation option like suggested here: https://github.com/NixOS/nixpkgs/pull/531887#discussion_r3442347432
