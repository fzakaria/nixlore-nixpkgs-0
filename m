From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.10
Date: Fri, 19 Jun 2026 16:47:19 +0000
Message-ID: <531887.rc3443699821@nixpkgs.nixlore.dev>
In-Reply-To: <531887.rc3442450680@nixpkgs.nixlore.dev>
References: <531887@nixpkgs.nixlore.dev> <531887.rc3442450680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531887#discussion_r3443699821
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

Also... I just want to mention that if someone wants to actually debug web ui, building web ui through vite (without nix) and then loading it into stalwart is just much faster and easier to iterate on anyways than fiddling through nix.
