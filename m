From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/resolved: RFC42 style settings
Date: Fri, 24 Oct 2025 22:49:58 +0000
Message-ID: <445089.rc2462174608@nixpkgs.nixlore.dev>
In-Reply-To: <445089.patch.3caa04962917@nixpkgs.nixlore.dev>
References: <445089@nixpkgs.nixlore.dev> <445089.patch.3caa04962917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445089#discussion_r2462174608
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -39,128 +53,149 @@ in
> [...]
> +          };
> +
> +          Resolve.Domains = mkOption {
> +            default = config.networking.search;
> +            defaultText = literalExpression "config.networking.search";
> +            example = [ "example.com" ];
> +            type = types.listOf types.str;
> +            apply = xs: if xs == [ ] then null else concatStringsSep " " xs;

Does this work if apply sets this to null if type does not allow it?
