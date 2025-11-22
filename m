From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud-spreed-signaling: init module
Date: Sat, 22 Nov 2025 13:19:11 +0000
Message-ID: <458884.rc2553136348@nixpkgs.nixlore.dev>
In-Reply-To: <458884.rc2553131698@nixpkgs.nixlore.dev>
References: <458884@nixpkgs.nixlore.dev> <458884.rc2553131698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458884#discussion_r2553136348
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nextcloud-spreed-signaling.nix b/nixos/modules/services/networking/nextcloud-spreed-signaling.nix
> @@ -0,0 +1,517 @@
> [...]
> +                "hashkey" = ''
> +                  Secret value used to generate the checksums of sessions.
> +                  This should be a random string of 32 or 64 bytes.
> +                '';
> +                "blockkey" = ''
> +                  Optional key for encrypting data in the sessions. Must be either 16, 24, or 32 bytes.
> +
> +                  If no key is specified, data will NOT be encrypted (not recommended).

I think I prefer the current logic; I've adjusted the description to match.

The reasoning behind this is that I don't want users to accidentally enable this module with insecure defaults. Removing `default` would work, requiring users to either explicitly set `null` or provide a path, but I think `pkgs.writeText` is already a better alternative than sending _completely_ unencrypted traffic.
