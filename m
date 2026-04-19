From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.jax: 0.9.2 -> 0.10.0
Date: Sun, 19 Apr 2026 22:28:54 +0000
Message-ID: <511567.rc3107607292@nixpkgs.nixlore.dev>
In-Reply-To: <511567.patch.25f652d97518@nixpkgs.nixlore.dev>
References: <511567@nixpkgs.nixlore.dev> <511567.patch.25f652d97518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511567#discussion_r3107607292
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chex/default.nix b/pkgs/development/python-modules/chex/default.nix
> @@ -20,25 +20,29 @@
> [...]
> +    tag = "v${finalAttrs.version}";
>      hash = "sha256-lJ9+kvG7dRtfDVgvkcJ9/jtnX0lMfxY4mmZ290y/74U=";
>    };
>  
> +  patches = [
> +    # jax.device_put_replicated is removed in jax 0.10.0
> +    # Use the drop-in replacement from https://docs.jax.dev/en/latest/migrate_pmap.html#drop-in-replacements
> +    ./fix-jax-0-10-compat.patch

is there an upstream PR for this we could make/reference instead?
