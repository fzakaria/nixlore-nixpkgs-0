From: "weriomat" <weriomat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/firefox-syncserver: add PostgreSQL backend support
Date: Thu, 23 Jul 2026 09:21:38 +0000
Message-ID: <501943.rc3636976679@nixpkgs.nixlore.dev>
In-Reply-To: <501943.rc3636097129@nixpkgs.nixlore.dev>
References: <501943@nixpkgs.nixlore.dev> <501943.rc3636097129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501943#discussion_r3636976679
X-GitHub-Login: weriomat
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

This is not possible. Based on the selected cargo feature the type (and implementation) is set [here](https://github.com/mozilla-services/syncstorage-rs/blob/master/syncstorage-db/src/lib.rs).
