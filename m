From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bentopdf: init at 1.11.2, nixos/bentopdf: init
Date: Thu, 23 Oct 2025 11:53:21 +0000
Message-ID: <454213.rc2454868338@nixpkgs.nixlore.dev>
In-Reply-To: <454213.patch.6661d2fcc798@nixpkgs.nixlore.dev>
References: <454213@nixpkgs.nixlore.dev> <454213.patch.6661d2fcc798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454213#discussion_r2454868338
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bentopdf.nix b/nixos/modules/services/web-apps/bentopdf.nix
> @@ -0,0 +1,83 @@
> [...]
> +        To use the "simple mode" variant of bentopdf, which removes all socials, marketing and explanatory texts, set this option to `pkgs.bentopdf.overrideAttrs { SIMPLE_MODE = true; }`.
> +      '';
> +    };
> +
> +    domain = lib.mkOption {
> +      type = lib.types.str;
> +      default = "_";
> +      description = "The nginx virtual host name to listen on. Set to `_` to forward all requests to bento.";

IMO this is a bad default and will eg: redirect Host header example.com also to here. Please encourage people to set this properly
