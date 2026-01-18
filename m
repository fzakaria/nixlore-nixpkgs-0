From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 18 Jan 2026 21:35:52 +0000
Message-ID: <446307.rc2702743267@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2701248488@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2701248488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2702743267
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

Hm... I'm thinking about removing the `configuration` option.
Because:
1. I can't put it to `/etc/crowdsec/console.yaml` since it's getting mutated the binary (if I remember correctly why this needed to be moved to the StateDirectory and not to the ConfigDirectory).
2. If I do move it to `/var/lib/crowdsec/console.yaml` I'm not able (unless someone suggests a fix) to create the file without any permission issue
