From: "ralichkov" <ralichkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glance: add `configFile` option
Date: Thu, 25 Dec 2025 14:24:24 +0000
Message-ID: <473922.rc2647081764@nixpkgs.nixlore.dev>
In-Reply-To: <473922.rc2646756560@nixpkgs.nixlore.dev>
References: <473922@nixpkgs.nixlore.dev> <473922.rc2646756560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473922#discussion_r2647081764
X-GitHub-Login: ralichkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/glance.nix b/nixos/modules/services/web-apps/glance.nix
> @@ -99,6 +99,16 @@ in
> [...]
>  
> +    configFile = mkOption {
> +      type = types.nullOr types.path;
> +      default = null;
> +      example = lib.literalExpression "./glance.yaml";
> +      description = ''
> +        Path to a YAML configuration file for Glance.
> +        If set, `services.glance.settings` will be ignored.

Hi @gaelj, thanks for reviewing! I gave it my best shot but couldn't get anything elegant to work.

Due to [services.glance.settings](https://github.com/NixOS/nixpkgs/blob/a6531044f6d0bef691ea18d4d4ce44d0daa6e816/nixos/modules/services/web-apps/glance.nix#L28-L100) being a freeform-submodule type thing, I couldn't get it's complete default value. I could do so for individual nodes like `settings.pages`, `settings.server.port`, etc., but it seems like it does some merging business to set the defaults, which I then can't compare to what the user sets themselves.

Do you have any suggestions I could try?
