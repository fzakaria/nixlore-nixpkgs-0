From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qemu-vm: 9p -> virtiofs
Date: Fri, 21 Aug 2026 12:41:06 +0000
Message-ID: <552774.rc3830255662@nixpkgs.nixlore.dev>
In-Reply-To: <552774.rc3794622607@nixpkgs.nixlore.dev>
References: <552774@nixpkgs.nixlore.dev> <552774.rc3794622607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552774#discussion_r3830255662
X-GitHub-Login: Ma27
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

All ways I know of suck, sadly. Either keep the option, set it to null by default and throw an error yourself or import the assertions module there, do mkRemovedOption and push the assertions up to the top-level assertions config.
