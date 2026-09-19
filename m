From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad: fix auto_connect failures
Date: Sat, 19 Sep 2026 10:43:35 +0000
Message-ID: <564824.rc4052935865@nixpkgs.nixlore.dev>
In-Reply-To: <564824.patch.08db0d94eca8@nixpkgs.nixlore.dev>
References: <564824@nixpkgs.nixlore.dev> <564824.patch.08db0d94eca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564824#discussion_r4052935865
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mullvad/package.nix b/pkgs/by-name/mu/mullvad/package.nix
> @@ -83,7 +95,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      darwin.libpcap
>    ];
>  
> +  env.MULLVAD_RESOURCE_DIR = relaysList.directory;
>    postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    mkdir -p ${relaysList.directory}
> +    cp ${relaysList.file} ${relaysList.directory}/relays.json

This should be outside the `canExecute` cross check.
