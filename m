From: "ekhh" <ekhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad: fix auto_connect failures
Date: Thu, 24 Sep 2026 04:23:57 +0000
Message-ID: <564824.rc4089921602@nixpkgs.nixlore.dev>
In-Reply-To: <564824.rc4083468581@nixpkgs.nixlore.dev>
References: <564824@nixpkgs.nixlore.dev> <564824.rc4083468581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564824#discussion_r4089921602
X-GitHub-Login: ekhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mullvad/package.nix b/pkgs/by-name/mu/mullvad/package.nix
> @@ -83,7 +85,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      darwin.libpcap
>    ];
>  
> -  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +  postInstall = ''
> +    export MULLVAD_RESOURCE_DIR=$out/share/mullvad/resources/

> Use `env` instead.

I tried accessing the environment variable in `postInstall` after placing it in `env`; it did not work as expected. I suspect that either the variable could not be parsed properly due to the use of `$out` or it is only passed to and accessible by the builder.
