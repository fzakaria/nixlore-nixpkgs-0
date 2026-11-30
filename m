From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] martin: adding darwin support
Date: Mon, 30 Nov 2026 21:28:24 +0000
Message-ID: <594959.rc4745754872@nixpkgs.nixlore.dev>
In-Reply-To: <594959.patch.0c01904e411d@nixpkgs.nixlore.dev>
References: <594959@nixpkgs.nixlore.dev> <594959.patch.0c01904e411d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594959#discussion_r4745754872
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/martin/package.nix b/pkgs/by-name/ma/martin/package.nix
> @@ -93,6 +93,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      postgresqlTestHook
>    ];
>  
> +  preCheck = ''
> +    export MARTIN_BIN="$PWD/target/${stdenv.hostPlatform.rust.rustcTarget}/release/martin"

Use `$cargoCheckType` instead of hardcoding `release`?
