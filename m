From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Sun, 11 Jan 2026 04:43:02 +0000
Message-ID: <475836.rc2679226342@nixpkgs.nixlore.dev>
In-Reply-To: <475836.r3647406711@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev> <475836.r3647406711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#discussion_r2679226342
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-types.nix b/nixos/lib/systemd-types.nix
> @@ -253,4 +256,61 @@ in
> [...]
> +          (throw "Credential option must be given")
> +          (throw "Credential option must be singular")
> +          (attrsets.mapAttrsToList attrsets.nameValuePair credential);
> +        {
> +          id = builtins.head (builtins.split ":" "${value}");
> +          serviceConfig.${name} = "${value}";
> +        }
> +      else if strings.hasInfix ":" "${credential}" then

I'm responsible for having introduced this `:` trick as an expedient, but it was a hack, better to not support it and just have a breaking change. Having a proper `name` option [like I did in NGIpkgs](https://github.com/ju1m/ngipkgs/blob/a74af06f5ef2d71e2c8b4141202f498a3f999b8f/lib/nixos/systemd.nix) is much clearer, and give access to it to any init script.
