From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qemu-vm: 9p -> virtiofs
Date: Fri, 21 Aug 2026 13:58:18 +0000
Message-ID: <552774.rc3830804166@nixpkgs.nixlore.dev>
In-Reply-To: <552774.rc3794622607@nixpkgs.nixlore.dev>
References: <552774@nixpkgs.nixlore.dev> <552774.rc3794622607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552774#discussion_r3830804166
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -424,6 +434,14 @@ in
> [...]
> +      "virtualisation"
> +      "msize"
> +    ] "9p was replaced with virtiofs and thus this option is obsolete.")
> +    (mkRemovedOptionModule [
> +      "virtualisation"
> +      "nixStore9pCache"
> +    ] "9p was replaced with virtiofs and thus this option is obsolete.")
>    ];

I would honestly vote for just removing the option without mkRemovedOption and accepting that the error message might be supoptimal for the very few users who set this option.
