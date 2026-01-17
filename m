From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sat, 17 Jan 2026 19:19:36 +0000
Message-ID: <446307.rc2701365812@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2701248488@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2701248488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2701365812
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -489,474 +445,432 @@ in
> [...]
> +              "${config_dir}/config.yaml".source = yaml.generate "config.yaml" cfg.settings.general;
> +              "${config_dir}/acquis.d/00-nixos-generated.yaml".source = pkgs.writeText "aquisitions.yaml" ''
> +                ---
> +                ${lib.strings.concatMapStringsSep "\n---\n" builtins.toJSON cfg.settings.acquisitions}
> +                ---
> +              '';
> +              "${config_dir}/console.yaml".source =
> +                yaml.generate "console.yaml" cfg.settings.console.configuration;

Oh damn, yeah, the path changed. Good that you found that one.
