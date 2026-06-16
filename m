From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homebox: 0.25.0 -> 0.26.2
Date: Tue, 16 Jun 2026 18:29:38 +0000
Message-ID: <532071.rc3423098089@nixpkgs.nixlore.dev>
In-Reply-To: <532071.rc3419043875@nixpkgs.nixlore.dev>
References: <532071@nixpkgs.nixlore.dev> <532071.rc3419043875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532071#discussion_r3423098089
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
> @@ -61,6 +61,14 @@ in
> [...]
>        };
>      };
> +    pepperFile = mkOption {
> +      type = lib.types.pathWith { inStore = false; };
> +      description = ''
> +        Server-side secret HMAC-keyed into stored API key hashes; the binary refuses to start if this is shorter
> +        than 32 bytes. Generate with `openssl rand -base64 48`. Must stay stable across restarts — rotating it
> +        invalidates every issued API key.

sure, guess that will get ahead of someone attempting to evaluate their derivation and getting the error that it was referenced but unset.
