From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/firefox-syncserver: add PostgreSQL backend support
Date: Sun, 05 Jul 2026 16:15:37 +0000
Message-ID: <501943.rc3525208161@nixpkgs.nixlore.dev>
In-Reply-To: <501943.patch.c2c2e67f864d@nixpkgs.nixlore.dev>
References: <501943@nixpkgs.nixlore.dev> <501943.patch.c2c2e67f864d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501943#discussion_r3525208161
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syncstorage-rs/package.nix b/pkgs/by-name/sy/syncstorage-rs/package.nix
> @@ -70,7 +72,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        "py_verifier"
>      ];
>  
> -  SWAGGER_UI_DOWNLOAD_URL = "file://${swaggerUi}";
> +  env = {
> +    SWAGGER_UI_DOWNLOAD_URL = "file://${swaggerUi}";
> +  };

Pick that change into the commit that introduced the swagger ui download
