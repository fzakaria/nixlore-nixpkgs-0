From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frigate: validate config at build time
Date: Fri, 01 Aug 2025 08:48:58 +0000
Message-ID: <429986.rc2247357485@nixpkgs.nixlore.dev>
In-Reply-To: <429986.patch.a0f387ae3430@nixpkgs.nixlore.dev>
References: <429986@nixpkgs.nixlore.dev> <429986.patch.a0f387ae3430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429986#discussion_r2247357485
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -30,6 +30,18 @@ let
> [...]
> +      {
> +        preferLocalBuilds = true;
> +      }
> +      ''
> +        cp ${format.generate "frigate.yml" filteredConfig} $out
> +        export CONFIG_FILE=$out
> +        export PYTHONPATH=${cfg.package.pythonPath}
> +        ${cfg.package.python.interpreter} -m frigate --validate-config

If we [cannot](https://github.com/NixOS/nixpkgs/issues/429985#issuecomment-3141727276) use a "buildtime" frigate[1], maybe this check should be conditional on non-cross setups?

[1] `cfg.package` is "runtime" frigate, I think "buildtime" would be `pkgs.buildPackages.frigate`
