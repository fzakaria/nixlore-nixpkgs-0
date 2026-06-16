From: "Swarsel" <Swarsel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homebox: 0.25.0 -> 0.26.2
Date: Tue, 16 Jun 2026 08:00:30 +0000
Message-ID: <532071.rc3419043875@nixpkgs.nixlore.dev>
In-Reply-To: <532071.patch.cdb300c9a34d@nixpkgs.nixlore.dev>
References: <532071@nixpkgs.nixlore.dev> <532071.patch.cdb300c9a34d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532071#discussion_r3419043875
X-GitHub-Login: Swarsel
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

Maybe also mention that this is required?
