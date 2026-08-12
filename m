From: "mr-kitten25565" <mr-kitten25565@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/llama-swap: add declarative backends.llama-cpp option
Date: Wed, 12 Aug 2026 18:33:28 +0000
Message-ID: <549947.rc3769275575@nixpkgs.nixlore.dev>
In-Reply-To: <549947.rc3752098714@nixpkgs.nixlore.dev>
References: <549947@nixpkgs.nixlore.dev> <549947.rc3752098714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549947#discussion_r3769275575
X-GitHub-Login: mr-kitten25565
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/llama-swap.nix b/nixos/modules/services/networking/llama-swap.nix
> @@ -7,7 +7,110 @@
> [...]
>    settingsFormat = pkgs.formats.yaml { };
> -  configFile = settingsFormat.generate "config.yaml" cfg.settings;
> +
> +  generatedModels = lib.mapAttrs (
> +    _: modelCfg:
> +    let
> +      args = [
> +        "--port"

i looked into that and if you use the --models-preset flag in llama-cpp it is set to router mode and acts differently than standard llama-cpp.

I think llama-swap starts treating it like a proxy instead of like a model, health check point to the  router instead of the model so this is not an intended use case and could be considered by the llama-cpp module but we have to stick to generating flags sadly.
