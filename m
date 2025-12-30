From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glance: add `configFile` option
Date: Tue, 30 Dec 2025 13:57:25 +0000
Message-ID: <473922.rc2653065660@nixpkgs.nixlore.dev>
In-Reply-To: <473922.rc2646756560@nixpkgs.nixlore.dev>
References: <473922@nixpkgs.nixlore.dev> <473922.rc2646756560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473922#discussion_r2653065660
X-GitHub-Login: gepbird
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

I agree that most likely no one uses the default glance options, it's only a nice touch for newcomers to quickly see something meaningful appear with minimal configuration. I'm not super against removing it, but if we decide that would be better, it should be a separate issue/PR.

We could check `options.services.glance.settings.highestPrio`. It returns `1500` (which is the [default option override value](https://github.com/NixOS/nixpkgs/blob/424793db7a7f714eef40e6b5bc9b92c840689971/lib/modules.nix#L1493)) when the user hasn't changed the settings, and `100` when they have.
