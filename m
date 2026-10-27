From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation.containers: use stable symlink for catatonit init_path
Date: Tue, 27 Oct 2026 12:45:17 +0000
Message-ID: <535528.rc4388805934@nixpkgs.nixlore.dev>
In-Reply-To: <535528.patch.78ed8204fee7@nixpkgs.nixlore.dev>
References: <535528@nixpkgs.nixlore.dev> <535528.patch.78ed8204fee7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535528#discussion_r4388805934
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -79,6 +79,22 @@ in
> [...]
> +
> +        Disable it only if you never use `--init`: catatonit is needed just by
> +        containers created with `--init`. Podman then falls back to the catatonit
> +        bundled in its own package, whose store path changes with every podman
> +        upgrade, so those containers break again after a garbage collection
> +        removes the old podman.
> +      '';
> +    };

I don't see why this should be optional at all
