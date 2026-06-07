From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] navidrome: Use tinygo + wasm & zip shrinking to reduce output size
Date: Sun, 07 Jun 2026 21:22:47 +0000
Message-ID: <529095.rc3370107902@nixpkgs.nixlore.dev>
In-Reply-To: <529095.patch.1cc213c3cda4@nixpkgs.nixlore.dev>
References: <529095@nixpkgs.nixlore.dev> <529095.patch.1cc213c3cda4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529095#discussion_r3370107902
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/plugins/build-plugin.nix b/pkgs/by-name/na/navidrome/plugins/build-plugin.nix
> @@ -29,25 +33,58 @@ buildGoModule (
> [...]
> +    ];
> +
> +    buildPhase = ''
> +      runHook preBuild
> +
> +      export HOME=$(mktemp -d)
> +
> +      tinygo build \

I still don’t understand what we need to be the first project to use tinygo. We don’t strip any other program similarly to save space. Can you talk me through why this is necessary.
