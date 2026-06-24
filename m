From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic: sort and refactor package attrs, fix libcosmicAppHook wrapping
Date: Wed, 24 Jun 2026 06:38:24 +0000
Message-ID: <534694.rc3465040581@nixpkgs.nixlore.dev>
In-Reply-To: <534694.rc3463477355@nixpkgs.nixlore.dev>
References: <534694@nixpkgs.nixlore.dev> <534694.rc3463477355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534694#discussion_r3465040581
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-initial-setup/package.nix b/pkgs/by-name/co/cosmic-initial-setup/package.nix
> @@ -76,7 +68,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      "target/${stdenv.hostPlatform.rust.cargoShortTarget}"
>    ];
>  
> -  env.DISABLE_IF_EXISTS = "/iso/nix-store.squashfs";
> +  postPatch = ''

After some thinking I agree and will adjust accordingly. It makes sense to have any possible patching be done close to `src`
