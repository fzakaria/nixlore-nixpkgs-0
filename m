From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/repart-verity-store: use nix-store-veritysetup
Date: Mon, 04 Aug 2025 21:08:27 +0000
Message-ID: <431027.rc2252584684@nixpkgs.nixlore.dev>
In-Reply-To: <431027.patch.84a86230a414@nixpkgs.nixlore.dev>
References: <431027@nixpkgs.nixlore.dev> <431027.patch.84a86230a414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431027#discussion_r2252584684
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart-verity-store.nix b/nixos/modules/image/repart-verity-store.nix
> @@ -92,25 +93,36 @@ in
> [...]
> +      "/nix/store" = lib.mkImageMediaOverride {
> +        device = "/dev/mapper/nix-store";
> +        fsType = "erofs";
> +      };
> +    };
>      system.build = {
>  
>        # intermediate system image without ESP

this `image/intermediateImage/finalImage` stuff remains extremely awkward in my opinion.

Especially because `nixos-rebuild build-image` insists on the final output to be `config.system.build.image` which makes this module incompatible with it.

I'm wondering if we should do this stuff in one derivation. Then we don't need the whole `assert_uki_repart_match.py` hack either.
