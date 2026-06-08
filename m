From: "hfxbse" <hfxbse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: ensure the VM Nix store supports `idmap` for nixos-containers
Date: Mon, 08 Jun 2026 22:27:38 +0000
Message-ID: <454484.rc3376716152@nixpkgs.nixlore.dev>
In-Reply-To: <454484.rc3372957922@nixpkgs.nixlore.dev>
References: <454484@nixpkgs.nixlore.dev> <454484.rc3372957922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454484#discussion_r3376716152
X-GitHub-Login: hfxbse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -1209,6 +1160,28 @@ in
> [...]
> +                  "identity"
> +                ])
> +              ) (builtins.attrValues config.containers)
> +            );
> +          in
> +          lib.mkIf privateUserNamespaces {
> +            writableStore = false;
> +            useNixStoreImage = true;

Done. 9p mounts do not support idmap either. Funnily enough, a possible workaround might be an OverlayFS, if only Systemd would support it 🫠
