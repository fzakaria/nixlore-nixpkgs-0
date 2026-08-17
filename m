From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qemu-vm: 9p -> virtiofs
Date: Mon, 17 Aug 2026 11:26:02 +0000
Message-ID: <552774.rc3795924428@nixpkgs.nixlore.dev>
In-Reply-To: <552774.rc3794622607@nixpkgs.nixlore.dev>
References: <552774@nixpkgs.nixlore.dev> <552774.rc3794622607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552774#discussion_r3795924428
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

You can't use mkRemovedOption for a nested option (in a submodule). That's why I didn't add it. How do you suggest we handle this?
