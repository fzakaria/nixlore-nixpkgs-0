From: "skowalak" <skowalak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Thu, 25 Jun 2026 17:15:05 +0000
Message-ID: <535319.rc3476273268@nixpkgs.nixlore.dev>
In-Reply-To: <535319.patch.54382a56eac8@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev> <535319.patch.54382a56eac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#discussion_r3476273268
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -63,18 +94,285 @@ in
> [...]
> +                    type = lib.types.path;
> +                    default = "/var/lib/crowdsec/data";
> +                    description = "This is where crowdsec is going to store data, such as files downloaded by scenarios, geolocalisation database, metabase configuration database, or even SQLite database.";
> +                  };
> +
> +                  simulation_path = lib.mkOption {
> +                    type = lib.types.path;
> +                    default = lib.literalExpression "\${config_paths.config_dir}/simulation.yaml";

Did you maybe mean to use the literal expression as `defaultText`, not `default?
