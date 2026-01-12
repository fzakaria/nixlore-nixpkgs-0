From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libpqxx: enable tests, enable structuredAttrs
Date: Mon, 12 Jan 2026 20:26:32 +0000
Message-ID: <476936.rc2683803137@nixpkgs.nixlore.dev>
In-Reply-To: <476936.rc2682279628@nixpkgs.nixlore.dev>
References: <476936@nixpkgs.nixlore.dev> <476936.rc2682279628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476936#discussion_r2683803137
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpqxx/package.nix b/pkgs/by-name/li/libpqxx/package.nix
> @@ -23,22 +29,48 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      "--enable-shared"
>    ];
>  
> +  doCheck = true;
> +
> +  enableParallelBuilding = true;
> +
> +  __structuredAttrs = true;

I think it would be good to roll this out over nixpkgs, even if the package (currently) doesn't set any environment variables. It prevents regressions. But no strong opinions, either is ok.
