From: "BenRaz123" <BenRaz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Wed, 01 Jul 2026 21:57:55 +0000
Message-ID: <524127.rc3509262489@nixpkgs.nixlore.dev>
In-Reply-To: <524127.rc3488169843@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.rc3488169843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3509262489
X-GitHub-Login: BenRaz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -130,29 +240,83 @@ in
> [...]
> +            populatedClasses = lib.pipe cfg.ensureClasses [
> +              (lib.mapAttrsToList populateClass)
> +              concatNL
> +            ];
> +            enables = lib.pipe cfg.ensureClasses [
> +              (attrMap enableClass)
> +              concatNL
> +            ];

If we are doing this *per printer*, would that mean that empty classes would not be created? 

There's an argument that they should not be created because they are useless, but on the other hand, they are listed in the configuration.
