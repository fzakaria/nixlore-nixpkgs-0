From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/forgejo-runner: init
Date: Thu, 02 Jul 2026 18:54:27 +0000
Message-ID: <529621.rc3515458289@nixpkgs.nixlore.dev>
In-Reply-To: <529621.patch.8572535e7349@nixpkgs.nixlore.dev>
References: <529621@nixpkgs.nixlore.dev> <529621.patch.8572535e7349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529621#discussion_r3515458289
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
> @@ -0,0 +1,476 @@
> [...]
> +  # pkgs.formats.yaml (serializableValueWith).
> +  # The alternative would be something like types.any, which is too weak, or a hard-coded
> +  # max-depth by chaining multiple types.oneOf and types.attrsOf together, which is both
> +  # longer in code and less future-proof.
> +  pathType = types.pathWith {
> +    inStore = false;
> +    absolute = true;
> +  };

saw today that this is the same as [`lib.types.externalPath`](https://github.com/NixOS/nixpkgs/blob/master/lib/types.nix#L652-L655)
