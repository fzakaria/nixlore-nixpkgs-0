From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glance: add `configFile` option
Date: Tue, 30 Dec 2025 12:30:35 +0000
Message-ID: <473922.rc2652911840@nixpkgs.nixlore.dev>
In-Reply-To: <473922.patch.5f593153dce6@nixpkgs.nixlore.dev>
References: <473922@nixpkgs.nixlore.dev> <473922.patch.5f593153dce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473922#discussion_r2652911840
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/glance.nix b/nixos/modules/services/web-apps/glance.nix
> @@ -99,6 +99,16 @@ in
> [...]
> +    configFile = mkOption {
> +      type = types.nullOr types.path;
> +      default = null;
> +      example = lib.literalExpression "./glance.yaml";
> +      description = ''
> +        Path to a YAML configuration file for Glance.
> +        If set, `services.glance.settings` will be ignored.
> +      '';

Mentioning upstream docs here too would be nice:
```suggestion
      description = ''
        Path to a YAML configuration file for Glance.
        See <https://github.com/glanceapp/glance/blob/main/docs/configuration.md> for more.

        If set, `services.glance.settings` will be ignored.
      '';
```
