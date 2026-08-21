From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/papra: Improve module definition; Harden systemd service
Date: Fri, 21 Aug 2026 17:54:56 +0000
Message-ID: <550771.rc3832484767@nixpkgs.nixlore.dev>
In-Reply-To: <550771.patch.993da1330864@nixpkgs.nixlore.dev>
References: <550771@nixpkgs.nixlore.dev> <550771.patch.993da1330864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550771#discussion_r3832484767
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/papra.nix b/nixos/modules/services/web-apps/papra.nix
> @@ -38,30 +51,95 @@ in
> [...]
> +              '';
> +            };
> +          };
>          };
> -        description = "Environment variables to set for the service.";
> +        apply = lib.mapAttrs (
> +          _: value: if lib.isBool value then lib.boolToString value else toString value
> +        );

It can be useful to refer to these configuration options via `config` before they get stringified (e.g. the comment about `openFirewall`), maybe this can be moved to where the `environment` is set in the unit?
