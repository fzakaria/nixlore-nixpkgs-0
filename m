From: "erics118" <erics118@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-sbx: init at 0.34.0
Date: Wed, 17 Jun 2026 21:50:44 +0000
Message-ID: <524195.rc3431678844@nixpkgs.nixlore.dev>
In-Reply-To: <524195.patch.d8dbd33a5ef0@nixpkgs.nixlore.dev>
References: <524195@nixpkgs.nixlore.dev> <524195.patch.d8dbd33a5ef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524195#discussion_r3431678844
X-GitHub-Login: erics118
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-sbx/package.nix b/pkgs/by-name/do/docker-sbx/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    lz4
> +    zlib
> +    zstd
> +    xxhash
> +    gccForLibs
> +  ];
> +
> +  env.HOME = "/build";

`/build` doesn't exist on darwin, so this fails. We have to go back to using either $TMPDIR or `mktemp -d`
