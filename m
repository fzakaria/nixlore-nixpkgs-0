From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeroclaw: add nixos module
Date: Mon, 23 Mar 2026 16:54:20 +0000
Message-ID: <500045.rc2976303796@nixpkgs.nixlore.dev>
In-Reply-To: <500045.rc2969779967@nixpkgs.nixlore.dev>
References: <500045@nixpkgs.nixlore.dev> <500045.rc2969779967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500045#discussion_r2976303796
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/zeroclaw.nix b/nixos/modules/services/misc/zeroclaw.nix
> @@ -0,0 +1,359 @@
> [...]
> +      '';
> +    };
> +
> +    agents = mkOption {
> +      type = types.attrsOf (
> +        types.submodule {
> +          options.apiKeyFile = mkOption {
> +            type = types.nullOr types.path;

The reason we use path here is that one is supposed to use agenix/ sops-nix to handle proper secrets management. These tools only put encrypted secrets into the store and unencrypt them at runtime and put these secrets into a runtime directory with respective permissions. that is why i use path here, instead of string, as then you would literally commit the secret with the configuration
