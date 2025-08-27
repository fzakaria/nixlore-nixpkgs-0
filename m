From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vivify: init at 0.8.2
Date: Wed, 27 Aug 2025 15:43:55 +0000
Message-ID: <437546.rc2304413092@nixpkgs.nixlore.dev>
In-Reply-To: <437546.patch.4393259b5a63@nixpkgs.nixlore.dev>
References: <437546@nixpkgs.nixlore.dev> <437546.patch.4393259b5a63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437546#discussion_r2304413092
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vivify/package.nix b/pkgs/by-name/vi/vivify/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    file
> +  ];
> +
> +  # Stripping 'unneeded symbols' causes vivify-server executable to break
> +  # (segmentation fault)
> +  dontStrip = 1;
> +
> +  meta = with lib; {

Lets avoid `with lib;` on meta, as it has some pitfall and slowdown eval on large scale
