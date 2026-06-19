From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.10
Date: Fri, 19 Jun 2026 19:22:49 +0000
Message-ID: <531887.rc3444249339@nixpkgs.nixlore.dev>
In-Reply-To: <531887.rc3442450680@nixpkgs.nixlore.dev>
References: <531887@nixpkgs.nixlore.dev> <531887.rc3442450680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531887#discussion_r3444249339
X-GitHub-Login: debtquity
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

fyi: removed this entirely. Now relying on `env` attr and will override upstream, if needed
