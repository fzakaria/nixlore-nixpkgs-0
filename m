From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octopus: modernize
Date: Sun, 04 Oct 2026 17:21:13 +0000
Message-ID: <570086.rc4178593013@nixpkgs.nixlore.dev>
In-Reply-To: <570086.rc4176985061@nixpkgs.nixlore.dev>
References: <570086@nixpkgs.nixlore.dev> <570086.rc4176985061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570086#discussion_r4178593013
X-GitHub-Login: markuskowa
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

The cited issues fix nested lists in the form of `optional cond [ elem ]` to avoid nested lists. However, `optional cond elem`, as used here, is perfectly fine and used as intended.
Getting rid of `optional` is rather a matter of taste.
My opinion: such purely stylistic/trivial changes should be done treewide.
