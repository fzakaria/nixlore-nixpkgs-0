From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/firefox-syncserver: add PostgreSQL backend support
Date: Thu, 23 Jul 2026 06:48:11 +0000
Message-ID: <501943.rc3636097129@nixpkgs.nixlore.dev>
In-Reply-To: <501943.patch.c2c2e67f864d@nixpkgs.nixlore.dev>
References: <501943@nixpkgs.nixlore.dev> <501943.patch.c2c2e67f864d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501943#discussion_r3636097129
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syncstorage-rs/package.nix b/pkgs/by-name/sy/syncstorage-rs/package.nix
> @@ -39,30 +51,54 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -    libmysqlclient
> -  ];
> +  buildInputs =
> +    lib.optional (dbBackend == "mysql") libmysqlclient
> +    ++ lib.optionals (dbBackend == "postgresql") [
> +      libpq
> +      openssl
> +    ];

I don't know if this was discussed already (there are a lot of comments on the PR), but is it not possible to just build the package with both backends enabled? If that is possible, that would be a lot easier to use.
