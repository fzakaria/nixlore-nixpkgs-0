From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comfyui: compose python packageOverrides with the caller's
Date: Sat, 03 Oct 2026 21:09:07 +0000
Message-ID: <564687.rc4174868074@nixpkgs.nixlore.dev>
In-Reply-To: <564687.patch.d94ac82717d1@nixpkgs.nixlore.dev>
References: <564687@nixpkgs.nixlore.dev> <564687.patch.d94ac82717d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564687#discussion_r4174868074
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
> @@ -6,25 +6,37 @@
> [...]
> -    };
> -  };
> +    # Compose with the caller's overrides rather than replacing them, so a
> +    # `python3` passed in from outside (one providing torch-bin, say) survives.
> +    # The caller runs first and supplies the base package; the CUDA pin below
> +    # is applied on top of it and stays in effect unless torchCudaPackages is
> +    # overridden too.
> +    packageOverrides = lib.composeExtensions (old.packageOverrides or (_: _: { })) (

You are sure packageOverrides is not always defined?
