From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: add secretSettings option
Date: Sat, 04 Oct 2025 14:08:54 +0000
Message-ID: <448238.rc2403989294@nixpkgs.nixlore.dev>
In-Reply-To: <448238.patch.c78079059a3e@nixpkgs.nixlore.dev>
References: <448238@nixpkgs.nixlore.dev> <448238.patch.c78079059a3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448238#discussion_r2403989294
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -147,6 +147,19 @@ in
> [...]
> +      default = { };
> +      description = ''
> +        Secrets to to be added to the JSON file generated from {option}`settings`.
> +        Each attribute name is a [jq object identifier-index](https://jqlang.org/manual/#object-identifier-index)
> +        and each attribute value a path to a file containing the secret to be written at that index.
> +      '';
> +      example = {
> +        ".oauth.clientSecret" = "/path/to/secret";

Should I rather make this
```suggestion
        oauth.clientSecret = "/path/to/secret";
```
and build the jq object indentifier-index from the Nix attribute path?
