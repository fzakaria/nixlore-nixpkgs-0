From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad: fix auto_connect failures
Date: Sun, 20 Sep 2026 11:21:15 +0000
Message-ID: <564824.rc4056819660@nixpkgs.nixlore.dev>
In-Reply-To: <564824.patch.08db0d94eca8@nixpkgs.nixlore.dev>
References: <564824@nixpkgs.nixlore.dev> <564824.patch.08db0d94eca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564824#discussion_r4056819660
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mullvad/package.nix b/pkgs/by-name/mu/mullvad/package.nix
> @@ -83,7 +83,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      darwin.libpcap
>    ];
>  
> -  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +  env.MULLVAD_RESOURCE_DIR = "$out/share/mullvad/resources/";
> +  postInstall = ''
> +    mkdir -p ${env.MULLVAD_RESOURCE_DIR}
> +    cp --no-preserve=mode ${src.outPath}/dist-assets/relays/relays.json ${env.MULLVAD_RESOURCE_DIR}/relays.json

```suggestion
    cp --no-preserve=mode dist-assets/relays/relays.json ${finalAttrs.env.MULLVAD_RESOURCE_DIR}/relays.json
```
