From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix-db: init at 2.0.5
Date: Thu, 06 Nov 2025 13:57:28 +0000
Message-ID: <459144.rc2499063759@nixpkgs.nixlore.dev>
In-Reply-To: <459144.patch.02dad28fe83d@nixpkgs.nixlore.dev>
References: <459144@nixpkgs.nixlore.dev> <459144.patch.02dad28fe83d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459144#discussion_r2499063759
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix-db/package.nix b/pkgs/by-name/he/helix-db/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  patches = [
> +    #There are no feature yet
> +    ./disable-updates.patch
> +  ];
> +
> +  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ openssl ];

Don't we need `env.OPENSSL_NO_VENDOR = true;`?
