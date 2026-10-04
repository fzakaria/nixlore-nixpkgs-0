From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octopus: modernize
Date: Sun, 04 Oct 2026 19:06:20 +0000
Message-ID: <570086.rc4178914705@nixpkgs.nixlore.dev>
In-Reply-To: <570086.rc4176985061@nixpkgs.nixlore.dev>
References: <570086@nixpkgs.nixlore.dev> <570086.rc4176985061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570086#discussion_r4178914705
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

ok, leave it as is in this PR. 

(4230 occurrences of `lib.optional` in `pkgs/` are hardly "every other call").
