From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.137.0 -> 0.139.0
Date: Tue, 09 Jun 2026 14:10:52 +0000
Message-ID: <529828.rc3381300884@nixpkgs.nixlore.dev>
In-Reply-To: <529828.rc3380743807@nixpkgs.nixlore.dev>
References: <529828@nixpkgs.nixlore.dev> <529828.rc3380743807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529828#discussion_r3381300884
X-GitHub-Login: attilaolah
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

Ah you're right; this was from a previous change where I tried to reference it via the `$PATH`, but that didn't work. Let me clean this up.
