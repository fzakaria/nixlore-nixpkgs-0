From: "Swarsel" <Swarsel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homebox: 0.25.0 -> 0.26.2
Date: Wed, 15 Jul 2026 22:17:16 +0000
Message-ID: <532071.rc3591117017@nixpkgs.nixlore.dev>
In-Reply-To: <532071.patch.cdb300c9a34d@nixpkgs.nixlore.dev>
References: <532071@nixpkgs.nixlore.dev> <532071.patch.cdb300c9a34d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532071#discussion_r3591117017
X-GitHub-Login: Swarsel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
> @@ -61,6 +68,37 @@ in
>          '';
>        };
>      };
> +    secrets = mkOption {
> +      type = types.submodule {
> +        options = {
> +          HBOX_AUTH_API_KEY_PEPPER = mkOption {

I really just meant to move the previously defaulted value directly to config without any further changes; however, I think I actually like this more even though it is less slim, considering that this is a required value (even if we set it for the user).
