From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rlwrap: 0.46.2 -> 0.48
Date: Sun, 14 Dec 2025 00:37:07 +0000
Message-ID: <452874.rc2616617414@nixpkgs.nixlore.dev>
In-Reply-To: <452874.patch.7786d2133f93@nixpkgs.nixlore.dev>
References: <452874@nixpkgs.nixlore.dev> <452874.patch.7786d2133f93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452874#discussion_r2616617414
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rl/rlwrap/package.nix b/pkgs/by-name/rl/rlwrap/package.nix
> @@ -4,33 +4,42 @@
> [...]
> +  ];
>  
>    env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-error=implicit-function-declaration";
>  
> +  preBuild = ''
> +    touch src/completion.rb
> +    touch src/completion.c
> +  '';

Why that? We should probably add a comment here.
