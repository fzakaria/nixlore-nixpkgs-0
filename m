From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Contracts rfc functions
Date: Thu, 05 Feb 2026 02:40:45 +0000
Message-ID: <485453.rc2766797650@nixpkgs.nixlore.dev>
In-Reply-To: <485453.patch.3fb7107833d5@nixpkgs.nixlore.dev>
References: <485453@nixpkgs.nixlore.dev> <485453.patch.3fb7107833d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485453#discussion_r2766797650
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation/contracts.nix b/nixos/modules/misc/documentation/contracts.nix
> @@ -0,0 +1,82 @@
> [...]
> +          ```nix
> +          {
> +            options.<consumer>.<option> = lib.mkOption {
> +              type = lib.types.submodule {
> +                options = lib.contracts.<contracts>.mkConsumer {
> +                  // Fill out consumer option definitions
> +                };
> +              };

I think it'd be easier to use, if `mkConsumer` and `mkProvider` returned a module directly:
```nix
lib.types.submodule (lib.contracts.<contracts>.mkConsumer { ... })
```
It'll also make it natural to do things like `imports = [ (mkConsumer { ... }) ]`, to extend it with additional options.
