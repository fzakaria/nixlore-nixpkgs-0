From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octopus: modernize
Date: Sun, 04 Oct 2026 17:37:08 +0000
Message-ID: <570086.rc4178642941@nixpkgs.nixlore.dev>
In-Reply-To: <570086.rc4176985061@nixpkgs.nixlore.dev>
References: <570086@nixpkgs.nixlore.dev> <570086.rc4176985061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570086#discussion_r4178642941
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/octopus/package.nix b/pkgs/by-name/oc/octopus/package.nix
> @@ -89,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
>      metis
>      (python3.withPackages (ps: [ ps.pyyaml ]))
>    ]
> -  ++ lib.optional enableMpi scalapack
> +  ++ lib.optionals enableMpi [ scalapack ]

I don't prefer to argue over this, but every other call in buildInputs uses `optionals`. mixing and matching between the two makes things confusing and hard to read.
