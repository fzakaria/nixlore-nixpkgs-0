From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: ensure the VM Nix store supports `idmap` for nixos-containers
Date: Mon, 08 Jun 2026 11:52:12 +0000
Message-ID: <454484.rc3372957922@nixpkgs.nixlore.dev>
In-Reply-To: <454484.patch.ef0a11d03e5e@nixpkgs.nixlore.dev>
References: <454484@nixpkgs.nixlore.dev> <454484.patch.ef0a11d03e5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454484#discussion_r3372957922
X-GitHub-Login: jbgi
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

Could you add a note on why `useNixStoreImage = true` is necessary?
