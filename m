From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvrs: init at 0.1.9
Date: Sun, 21 Dec 2025 14:37:26 +0000
Message-ID: <452082.rc2637864895@nixpkgs.nixlore.dev>
In-Reply-To: <452082.patch.9352b6337501@nixpkgs.nixlore.dev>
References: <452082@nixpkgs.nixlore.dev> <452082.patch.9352b6337501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452082#discussion_r2637864895
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nvrs.nix b/nixos/modules/programs/nvrs.nix
> @@ -0,0 +1,43 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +
> +    environment.etc = {

Is this correct? Above, it says configuration is written to `$XDG_CONFIG_HOME/nvrs/config.toml`, not `/etc/nvrs/nvrs.toml`. And I see no mention of reading configuration from `/etc` in https://nvrs.adamperkowski.dev/configuration.html...
