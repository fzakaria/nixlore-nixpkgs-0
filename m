From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Thu, 02 Jul 2026 15:39:54 +0000
Message-ID: <536489.rc3514326258@nixpkgs.nixlore.dev>
In-Reply-To: <536489.rc3511227908@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev> <536489.rc3511227908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#discussion_r3514326258
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2672,6 +2672,8 @@ with pkgs;
>      openrgb-plugin-hardwaresync
>    ];
>  
> +  openscadPackages = dontRecurseIntoAttrs (callPackage ../top-level/openscad-packages.nix { });

`lib.dontRecurseIntoAttrs` is the opposite of `lib.recurseIntoAttrs`.

If a package set is marked with `lib.recurseIntoAttrs` and its parent set is already recursed into, the following will happen:
1. They will appear in the `nix search` search result.
2. They will be checked during the CI and nixpkgs-review evaluation check.
3. Hydra will decide whether to build them based on the `meta` attributes of each such package. (Hydra will simply skip package sets that are not recursed into.)

> but then I saw that `python3Packages` had it so I thought "well, it must do something".

We already added `lib.recurseIntoAttrs` to currently-supported `python3[0-9]+Packages` sets. Since packages in `python3Packages` always point to one of the supported sets, maybe the Python package maintainers would like to avoid repetition in the search result.
