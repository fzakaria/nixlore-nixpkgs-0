From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.137.0 -> 0.139.0
Date: Tue, 09 Jun 2026 12:54:46 +0000
Message-ID: <529828.rc3380743807@nixpkgs.nixlore.dev>
In-Reply-To: <529828.patch.b502e8ddbf5e@nixpkgs.nixlore.dev>
References: <529828@nixpkgs.nixlore.dev> <529828.patch.b502e8ddbf5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529828#discussion_r3380743807
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -69,6 +70,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      installShellFiles
>      makeBinaryWrapper
>      pkg-config
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    lld
>    ];

Are you sure we need this? Further down you reference the linker directly.
