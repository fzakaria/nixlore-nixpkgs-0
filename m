From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos: allow core modules to be evaluated more independently.
Date: Wed, 08 Apr 2026 13:40:14 +0000
Message-ID: <507676.rc3051720606@nixpkgs.nixlore.dev>
In-Reply-To: <507676.rc3051374779@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev> <507676.rc3051374779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676#discussion_r3051720606
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -175,8 +175,10 @@ in
> [...]
>        let
>          hostnames = # Note: The FQDN (canonical hostname) has to come first:
> -          lib.optional (cfg.hostName != "" && cfg.domain != null) "${cfg.hostName}.${cfg.domain}"
> -          ++ lib.optional (cfg.hostName != "") cfg.hostName; # Then the hostname (without the domain)
> +          lib.optional (
> +            (cfg.hostName or "") != "" && (cfg.domain or null) != null
> +          ) "${cfg.hostName}.${cfg.domain}"
> +          ++ lib.optional ((cfg.hostName or "") != "") cfg.hostName; # Then the hostname (without the domain)

That guess is not accurate. There's a VM test included that demonstrates that you can in fact build a functional system without network-interfaces.nix.

It's here, in a PR you already commented on: https://github.com/NixOS/nixpkgs/pull/507740/changes/bac7ad8bff59a60f46d1efae5955583bd8d74041

I do appreciate the time and effort for reviews *a lot*. At least when they are based on honest curiosity, technical arguments and measurable results.
