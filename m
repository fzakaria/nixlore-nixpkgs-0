From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Fri, 26 Jun 2026 10:17:14 +0000
Message-ID: <535319.rc3480702947@nixpkgs.nixlore.dev>
In-Reply-To: <535319.rc3476385084@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev> <535319.rc3476385084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#discussion_r3480702947
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -496,489 +655,320 @@ in
> [...]
> +              ))
> +              (createFile config_paths.simulation_path (toYaml cfg.settings.simulation))
> +              (createFile "${cfg.settings.config.crowdsec_service.acquisition_dir}/0-nixos-generated.yaml" (
> +                lib.strings.concatMapStringsSep "\n---\n" toYaml cfg.settings.acquisitions
> +              ))
> +              (createFile "${cfg.settings.config.api.server.console_path}" (
> +                toYaml cfg.settings.console.configuration
> +              ))

Lol, good catch. My bad
