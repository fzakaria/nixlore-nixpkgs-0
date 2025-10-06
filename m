From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librespeed: init
Date: Mon, 06 Oct 2025 00:54:16 +0000
Message-ID: <448889.rc2404759412@nixpkgs.nixlore.dev>
In-Reply-To: <448889.patch.b17ca19e8fc1@nixpkgs.nixlore.dev>
References: <448889@nixpkgs.nixlore.dev> <448889.patch.b17ca19e8fc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448889#discussion_r2404759412
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librespeed.nix b/nixos/modules/services/web-apps/librespeed.nix
> @@ -0,0 +1,452 @@
> [...]
> +        Attribute set of filesystem paths.
> +        The contents of the specified paths will be read at service start time and merged with the attributes provided in `settings`.
> +      '';
> +      default = { };
> +      type = with lib.types; nullOr (attrsOf path);
> +    };
> +
> +    settings = lib.mkOption {

I think it would be better to use a freeform submodule here. AFAIK, setting the defaults in a single field like this will make it so that all defaults are cleared the moment you set any option in `settings`. Consider combining it with `pkgs.formats.toml`.
