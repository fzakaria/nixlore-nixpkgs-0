From: "ralichkov" <ralichkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glance: add `configFile` option
Date: Sat, 27 Dec 2025 16:25:41 +0000
Message-ID: <473922.rc2649212825@nixpkgs.nixlore.dev>
In-Reply-To: <473922.rc2646756560@nixpkgs.nixlore.dev>
References: <473922@nixpkgs.nixlore.dev> <473922.rc2646756560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473922#discussion_r2649212825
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

Yes, I think so too. What I had in mind is make it nullable, then bring out the default settings into a variable which we could then conditionally apply (if settings are null). But I'm not sure if we can move the current defaults to a variable as-is.

I can experiment with that and see how other modules do this type of thing. :)
