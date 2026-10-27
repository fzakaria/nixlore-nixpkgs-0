From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation.containers: use stable symlink for catatonit init_path
Date: Tue, 27 Oct 2026 12:50:35 +0000
Message-ID: <535528.rc4388855483@nixpkgs.nixlore.dev>
In-Reply-To: <535528.rc4388805934@nixpkgs.nixlore.dev>
References: <535528@nixpkgs.nixlore.dev> <535528.rc4388805934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535528#discussion_r4388855483
X-GitHub-Login: yajo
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

I thought that maybe somebody doesn't use `--init` and wants to keep their system closure smaller, but indeed it makes sense to just enable it always. Let me change that.
