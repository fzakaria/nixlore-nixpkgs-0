From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kiwix-serve: init module
Date: Thu, 05 Mar 2026 04:44:16 +0000
Message-ID: <496047.rc2887566051@nixpkgs.nixlore.dev>
In-Reply-To: <496047.rc2887465421@nixpkgs.nixlore.dev>
References: <496047@nixpkgs.nixlore.dev> <496047.rc2887465421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496047#discussion_r2887566051
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/kiwix-serve.nix b/nixos/modules/services/misc/kiwix-serve.nix
> @@ -0,0 +1,173 @@
> [...]
> +        type = types.bool;
> +        default = false;
> +        description = "Whether to open the firewall for the configured port.";
> +      };
> +
> +      library = lib.mkOption {
> +        type = types.nullOr (types.attrsOf types.path);
> +        default = null;

I think I had just copied and modified the type from `zimPaths`, which was `nullOr (nonEmptyListOf path)`. But here I'd agree it makes more sense to just use `{ }`

Assertion has also been updated accordingly
