From: "RadxaYuntian" <RadxaYuntian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/image/repart: add option for passing env
Date: Mon, 06 Jul 2026 08:26:29 +0000
Message-ID: <538774.rc3527406959@nixpkgs.nixlore.dev>
In-Reply-To: <538774.patch.4c8e1014884c@nixpkgs.nixlore.dev>
References: <538774@nixpkgs.nixlore.dev> <538774.patch.4c8e1014884c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538774#discussion_r3527406959
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart.nix b/nixos/modules/image/repart.nix
> @@ -390,6 +397,7 @@ in
>                  imageSize
>                  sectorSize
>                  finalPartitions
> +                env
>                  ;
>                inherit fileSystems definitionsDirectory mkfsEnv;

After this change `repart-image.nix` no longer directly use `mkfsEnv`. Do we have any external consumer of `repart-image.nix` that depends on this ABI? Otherwise we could just pass our merged `env` and drop `mkfsEnv` from its inputs..
