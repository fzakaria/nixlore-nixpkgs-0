From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rime-wanxiang: remove buildPhase and close to upstream
Date: Tue, 26 Aug 2025 22:19:11 +0000
Message-ID: <437189.rc2302265181@nixpkgs.nixlore.dev>
In-Reply-To: <437189.rc2302254835@nixpkgs.nixlore.dev>
References: <437189@nixpkgs.nixlore.dev> <437189.rc2302254835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437189#discussion_r2302265181
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-wanxiang/package.nix b/pkgs/by-name/ri/rime-wanxiang/package.nix
> @@ -1,60 +1,35 @@
> [...]
> +    mkdir -p $out/share
> +    cp -r . $out/share/rime-data
>  
>      runHook postInstall
>    '';
>  
> -  passthru.updateScript = nix-update-script { };
> +  passthru.updateScript = gitUpdater { };

It's probably better to use `--version-regex 'v(.*)'` with `nix-update-script` here.
